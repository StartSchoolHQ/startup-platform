-- Team Journey: a team's submissions are readable by the team, the assigned
-- reviewer and admins only (2026-12-29, Elias's rule). Before this every
-- signed-in user could read every team's task_progress rows, submissions and
-- review feedback included, through REST.
--
-- 1. RLS: "Users can view team tasks (respecting confidential)" is replaced
--    by "Team tasks visible to team, reviewer and admins".
-- 2. New readers for what used to rely on reading other teams' rows:
--      get_review_queue_v1()           unclaimed reviews, WITHOUT the submission
--      get_my_completed_reviews_v1()   the caller's own finished reviews, with the task's review history
-- 3. get_team_tasks_visible_v2 becomes SECURITY DEFINER (verbatim old body in
--    get_team_tasks_visible_v2_backup_v1) so another team's page still shows
--    which tasks are done and who owns them; review feedback is blank for
--    anyone who is not on the team or an admin.
-- 4. team_stage_gate_trigger_v1 (old body in _backup_v1) also refuses to
--    start or submit a team task while Team Journey is switched off
--    (admins, service role and cron pass).
--
-- Rollback:
--   drop policy "Team tasks visible to team, reviewer and admins" on public.task_progress;
--   create policy "Users can view team tasks (respecting confidential)" on public.task_progress
--     for select to public using (
--       (context = 'team'::task_context_type) and (
--         (not (exists (select 1 from tasks where tasks.id = task_progress.task_id
--                       and coalesce(tasks.is_confidential, false) = true)))
--         or user_can_see_confidential_tasks((select auth.uid()), team_id)));
--   restore get_team_tasks_visible_v2 and team_stage_gate_trigger_v1 from their
--   _backup_v1 (pg_get_functiondef, rename back, re-apply), drop the backups;
--   drop function public.get_review_queue_v1(), public.get_my_completed_reviews_v1();
--   (revert the app first: the Peer Review page calls the two readers)

-- ---------------------------------------------------------------------------
-- 0. Backups
-- ---------------------------------------------------------------------------
do $backup$
declare
  r record;
  v_def text;
begin
  for r in
    select * from (values
      ('get_team_tasks_visible_v2', 'get_team_tasks_visible_v2_backup_v1'),
      ('team_stage_gate_trigger_v1', 'team_stage_gate_trigger_v1_backup_v1')
    ) as t(src, dst)
  loop
    if exists (
      select 1 from pg_proc
      where proname = r.dst and pronamespace = 'public'::regnamespace
    ) then
      raise exception 'backup % already exists', r.dst;
    end if;
    select pg_get_functiondef(p.oid) into strict v_def
    from pg_proc p
    where p.proname = r.src and p.pronamespace = 'public'::regnamespace;
    if position('FUNCTION public.' || r.src || '(' in v_def) = 0 then
      raise exception 'unexpected definition header for %', r.src;
    end if;
    v_def := replace(
      v_def,
      'FUNCTION public.' || r.src || '(',
      'FUNCTION public.' || r.dst || '('
    );
    execute v_def;
    execute format(
      'revoke all on function public.%I(%s) from public, anon, authenticated',
      r.dst,
      (select pg_get_function_identity_arguments(p.oid) from pg_proc p
        where p.proname = r.dst and p.pronamespace = 'public'::regnamespace)
    );
  end loop;
end
$backup$;

-- ---------------------------------------------------------------------------
-- 1. Review queue: what can be picked up, without the submission
-- ---------------------------------------------------------------------------
create or replace function public.get_review_queue_v1()
returns jsonb
language plpgsql
stable
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_uid uuid := auth.uid();
  v_admin boolean;
begin
  if v_uid is null then
    raise exception 'review_queue_denied: sign in first' using errcode = '42501';
  end if;
  v_admin := public.is_admin_v1();

  return coalesce((
    select jsonb_agg(row_data order by submitted_at)
    from (
      select
        tp.completed_at as submitted_at,
        jsonb_build_object(
          'id', tp.id,
          'task_id', tp.task_id,
          'team_id', tp.team_id,
          'assigned_to_user_id', tp.assigned_to_user_id,
          'completed_at', tp.completed_at,
          'status', tp.status,
          'tasks', jsonb_build_object(
            'id', t.id,
            'title', t.title,
            'description', t.description,
            'difficulty_level', t.difficulty_level,
            'base_xp_reward', t.base_xp_reward,
            'base_points_reward', t.base_points_reward,
            'category', t.category,
            'peer_review_criteria', t.peer_review_criteria,
            'is_confidential', coalesce(t.is_confidential, false)
          ),
          'teams', jsonb_build_object(
            'id', tm.id, 'name', tm.name, 'status', tm.status
          )
        ) as row_data
      from task_progress tp
      join tasks t on t.id = tp.task_id
      join teams tm on tm.id = tp.team_id
      where tp.status = 'pending_review'
        and tp.context = 'team'
        and tm.status = 'active'
        and tp.reviewer_user_id is null
        and tp.assigned_to_user_id is distinct from v_uid
        and (v_admin or coalesce(t.is_confidential, false) = false)
        and not exists (
          select 1 from team_members me
          where me.team_id = tp.team_id
            and me.user_id = v_uid
            and me.left_at is null
        )
    ) q
  ), '[]'::jsonb);
end
$function$;

revoke all on function public.get_review_queue_v1() from public, anon;
grant execute on function public.get_review_queue_v1() to authenticated, service_role;

-- ---------------------------------------------------------------------------
-- 2. The caller's own finished reviews, newest first
-- ---------------------------------------------------------------------------
-- One row per decision the caller made. The task's whole review history
-- comes along: whoever took part in a review may read how it went on.
create or replace function public.get_my_completed_reviews_v1()
returns jsonb
language plpgsql
stable
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_uid uuid := auth.uid();
begin
  if v_uid is null then
    raise exception 'completed_reviews_denied: sign in first' using errcode = '42501';
  end if;

  return coalesce((
    select jsonb_agg(row_data order by reviewed_at desc)
    from (
      select
        (e.entry->>'timestamp')::timestamptz as reviewed_at,
        jsonb_build_object(
          'id', tp.id::text || '_' || (e.entry->>'timestamp'),
          'progress_id', tp.id,
          'task_id', tp.task_id,
          'team_id', tp.team_id,
          'assigned_to_user_id', tp.assigned_to_user_id,
          'completed_at', e.entry->>'timestamp',
          'updated_at', e.entry->>'timestamp',
          'status', e.entry->>'decision',
          'review_feedback', e.entry->>'feedback',
          'peer_review_history', tp.peer_review_history,
          'review_index', (row_number() over (
              partition by tp.id order by (e.entry->>'timestamp')::timestamptz
            ) - 1),
          'total_reviews', count(*) over (partition by tp.id),
          'reviewer_name', e.entry->>'reviewer_name',
          'reviewer_avatar_url', e.entry->>'reviewer_avatar_url',
          'tasks', jsonb_build_object(
            'id', t.id,
            'title', t.title,
            'description', t.description,
            'difficulty_level', t.difficulty_level,
            'base_xp_reward', t.base_xp_reward,
            'base_points_reward', t.base_points_reward,
            'category', t.category
          ),
          'teams', case when tm.id is null then null
                        else jsonb_build_object('id', tm.id, 'name', tm.name) end,
          'assigned_user', case when u.id is null then null
                                else jsonb_build_object('id', u.id, 'name', u.name,
                                                        'avatar_url', u.avatar_url) end
        ) as row_data
      from task_progress tp
      cross join lateral jsonb_array_elements(tp.peer_review_history) as e(entry)
      join tasks t on t.id = tp.task_id
      left join teams tm on tm.id = tp.team_id
      left join users u on u.id = tp.assigned_to_user_id
      where tp.context = 'team'
        and jsonb_typeof(tp.peer_review_history) = 'array'
        and tp.peer_review_history @> jsonb_build_array(
              jsonb_build_object('reviewer_id', v_uid::text,
                                 'event_type', 'review_completed'))
        and e.entry->>'event_type' = 'review_completed'
        and e.entry->>'reviewer_id' = v_uid::text
        and e.entry->>'decision' in ('approved', 'rejected')
    ) q
  ), '[]'::jsonb);
end
$function$;

revoke all on function public.get_my_completed_reviews_v1() from public, anon;
grant execute on function public.get_my_completed_reviews_v1() to authenticated, service_role;

-- ---------------------------------------------------------------------------
-- 3. Team task list: status for everyone, feedback for the team only
-- ---------------------------------------------------------------------------
create or replace function public.get_team_tasks_visible_v2(
  p_team_id uuid,
  p_user_id uuid default null::uuid
)
returns table(
  progress_id uuid, task_id uuid, task_title text, task_description text,
  detailed_instructions text, category text, priority text,
  difficulty_level integer, estimated_hours numeric, base_xp_reward integer,
  base_points_reward integer, tips_content text, peer_review_criteria text,
  learning_objectives text, deliverables text, resources text,
  progress_status task_status_type, assigned_to_user_id uuid,
  assignee_name text, assignee_avatar_url text,
  assigned_at timestamp with time zone, started_at timestamp with time zone,
  completed_at timestamp with time zone, is_available boolean,
  sort_order integer, achievement_id uuid, achievement_name text,
  reviewer_notes text, is_confidential boolean, is_mandatory boolean,
  stage_locked boolean, stage_number integer, template_code text
)
language plpgsql
stable
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_viewer uuid := coalesce(auth.uid(), p_user_id);
  -- Admins and the team's own members: the same test the confidential tasks use.
  v_insider boolean := false;
begin
  if v_viewer is not null then
    select user_can_see_confidential_tasks(v_viewer, p_team_id)
      into v_insider;
  end if;

  return query
  with locks as (
    select a.id as ach_id,
           a.stage_number as ach_stage,
           not public.team_stage_unlocked_v1(p_team_id, a.id) as locked
    from achievements a
    where a.context = 'team' and a.active = true
  )
  select
    tp.id,
    t.id,
    t.title,
    t.description,
    t.detailed_instructions,
    t.category::text,
    t.priority::text,
    t.difficulty_level,
    t.estimated_hours,
    t.base_xp_reward,
    t.base_points_reward,
    coalesce(t.tips_content::text, ''),
    coalesce(t.peer_review_criteria::text, ''),
    coalesce(array_to_string(t.learning_objectives, ', '), ''),
    coalesce(array_to_string(t.deliverables, ', '), ''),
    coalesce(t.resources::text, ''),
    coalesce(tp.status, 'not_started'::task_status_type),
    tp.assigned_to_user_id,
    u.name,
    u.avatar_url,
    tp.assigned_at,
    tp.started_at,
    tp.completed_at,
    (tp.id is null or tp.status = 'not_started'),
    t.sort_order,
    t.achievement_id,
    ach.name,
    -- What the reviewer wrote stays inside the team.
    case when v_insider then coalesce(tp.review_feedback, '') else '' end,
    coalesce(t.is_confidential, false),
    t.is_mandatory,
    coalesce(l.locked, false),
    l.ach_stage,
    t.template_code
  from tasks t
  left join task_progress tp
    on t.id = tp.task_id and tp.team_id = p_team_id and tp.context = 'team'
  left join users u on tp.assigned_to_user_id = u.id
  left join achievements ach on t.achievement_id = ach.id
  left join locks l on l.ach_id = t.achievement_id
  where t.is_active = true
    and t.activity_type = 'team'
    and (
      coalesce(t.is_confidential, false) = false
      or v_insider = true
    )
  order by t.sort_order, t.created_at;
end;
$function$;

revoke all on function public.get_team_tasks_visible_v2(uuid, uuid) from public, anon;
grant execute on function public.get_team_tasks_visible_v2(uuid, uuid) to authenticated, service_role;

-- ---------------------------------------------------------------------------
-- 4. The read rule itself
-- ---------------------------------------------------------------------------
drop policy if exists "Users can view team tasks (respecting confidential)" on public.task_progress;
drop policy if exists "Team tasks visible to team, reviewer and admins" on public.task_progress;
create policy "Team tasks visible to team, reviewer and admins"
  on public.task_progress
  for select
  to authenticated
  using (
    context = 'team'::task_context_type
    and (
      (select public.is_admin_v1())
      or reviewer_user_id = (select auth.uid())
      or team_id in (
        select tm.team_id
        from public.team_members tm
        where tm.user_id = (select auth.uid())
          and tm.left_at is null
      )
    )
  );

-- ---------------------------------------------------------------------------
-- 5. Stage gate: nothing starts while Team Journey is switched off
-- ---------------------------------------------------------------------------
create or replace function public.team_stage_gate_trigger_v1()
returns trigger
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_achievement uuid;
  v_stage text;
  v_active boolean;
  v_retired timestamptz;
begin
  if new.context::text <> 'team' or new.team_id is null
     or new.status::text not in ('in_progress', 'pending_review') then
    return new;
  end if;
  if tg_op = 'UPDATE'
     and old.status::text not in ('not_started', 'cancelled') then
    return new;
  end if;
  -- Service role, cron and admins are not gated.
  if auth.uid() is null or public.is_admin_v1() then
    return new;
  end if;

  if not public.journey_enabled_v1('team_journey') then
    raise exception 'team_journey_off: Team Journey is not open yet'
      using errcode = '42501';
  end if;

  select t.achievement_id, a.name, t.is_active, t.retired_at
    into v_achievement, v_stage, v_active, v_retired
  from tasks t
  left join achievements a on a.id = t.achievement_id
  where t.id = new.task_id;

  if coalesce(v_active, false) = false or v_retired is not null then
    raise exception 'team_task_retired: this task is no longer part of Team Journey'
      using errcode = '42501';
  end if;

  -- Same number as get_team_achievement_dashboard_v2 and the team page.
  if (select count(*) from client_meetings cm
      where cm.team_id = new.team_id and cm.status = 'completed'
        and cm.deleted_at is null) < 8 then
    raise exception 'team_meetings_locked: log 8 completed client meetings to unlock team tasks'
      using errcode = '42501';
  end if;

  if v_achievement is null then
    return new;
  end if;

  if not public.team_stage_unlocked_v1(new.team_id, v_achievement) then
    raise exception 'team_stage_locked: "%" is locked — finish the mandatory tasks and enough of the previous stage first', v_stage
      using errcode = '42501';
  end if;

  return new;
end;
$function$;
