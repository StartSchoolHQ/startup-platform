-- Team Journey: missing notifications, assignment rule, review lock,
-- founder rights on meetings (2026-12-29, after the full click-through).
--
-- New (additive):
--   team_task_assign_allowed_v1(uuid, uuid)        who may (re)assign a team task
--   team_members_notify_v1()        + trg_team_members_notify        removed / left / disbanded / role changed
--   task_progress_notify_reviewer_v1() + trg_task_progress_notify_reviewer   reviewer picked up / released
--   task_progress_notify_stage_unlock_v1() + trg_task_progress_notify_stage_unlock   next stage opened
--   team_strikes_notify_v1()        + trg_team_strikes_notify        explained -> admins, resolved / rejected -> member
--
-- Edited in place (verbatim pre-change bodies in the _backup functions, no
-- EXECUTE for anon / authenticated):
--   notify_submitter_on_review_completion   -> _backup_v2   (whole team is told, not only the assignee)
--   reassign_task                           -> _backup_v2   (assignment rule + new assignee must be on the team)
--   assign_user_to_task_simple              -> _backup_v2   (assignment rule)
--   task_progress_guard_direct_writes_v1    -> _backup_v1   (a team task under review is locked; assignment rule on direct writes)
--   disband_all_team_members                -> _backup_v1   (marks the transaction so members hear "disbanded", not "removed")
--   get_teams_with_stats_v2                 -> _backup_v2   (soft-deleted meetings are not counted)
--
-- Policy: client_meetings UPDATE is open to the responsible person AND the
-- team founder (was: responsible person only).
--
-- Rollback:
--   drop trigger trg_team_members_notify on public.team_members;
--   drop trigger trg_task_progress_notify_reviewer on public.task_progress;
--   drop trigger trg_task_progress_notify_stage_unlock on public.task_progress;
--   drop trigger trg_team_strikes_notify on public.team_strikes;
--   drop function public.team_members_notify_v1(), public.task_progress_notify_reviewer_v1(),
--     public.task_progress_notify_stage_unlock_v1(), public.team_strikes_notify_v1();
--   per edited function: pg_get_functiondef of its _backup, rename back, re-apply, drop the backup;
--   then drop function public.team_task_assign_allowed_v1(uuid, uuid);
--   drop policy "Responsible person or founder can update meetings" on public.client_meetings;
--   create policy "Responsible person can update meeting status" on public.client_meetings
--     for update to authenticated using (responsible_user_id = (select auth.uid()));

-- ---------------------------------------------------------------------------
-- 0. Backups of every function edited below
-- ---------------------------------------------------------------------------
do $backup$
declare
  r record;
  v_def text;
begin
  for r in
    select * from (values
      ('notify_submitter_on_review_completion', 'notify_submitter_on_review_completion_backup_v2'),
      ('reassign_task', 'reassign_task_backup_v2'),
      ('assign_user_to_task_simple', 'assign_user_to_task_simple_backup_v2'),
      ('task_progress_guard_direct_writes_v1', 'task_progress_guard_direct_writes_v1_backup_v1'),
      ('disband_all_team_members', 'disband_all_team_members_backup_v1'),
      ('get_teams_with_stats_v2', 'get_teams_with_stats_v2_backup_v2')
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
-- 1. Assignment rule
-- ---------------------------------------------------------------------------
-- The founder, a co-founder and leaders hand team tasks to anyone on the
-- team. A plain member may take an unassigned task for themselves, or hand
-- over a task that is assigned to them. Admins and callers without
-- auth.uid() (service role, cron, SQL editor) pass. Solo rows are not this
-- function's business and pass.
create or replace function public.team_task_assign_allowed_v1(
  p_progress_id uuid,
  p_new_user_id uuid
)
returns boolean
language plpgsql
stable
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_uid uuid := auth.uid();
  v_team uuid;
  v_assignee uuid;
  v_role text;
begin
  if v_uid is null or public.is_admin_v1() then
    return true;
  end if;

  select tp.team_id, tp.assigned_to_user_id
    into v_team, v_assignee
  from task_progress tp
  where tp.id = p_progress_id;

  if not found or v_team is null then
    return true;
  end if;

  select tm.team_role::text into v_role
  from team_members tm
  where tm.team_id = v_team
    and tm.user_id = v_uid
    and tm.left_at is null;

  if v_role is null then
    return false;
  end if;
  if v_role in ('founder', 'co_founder', 'leader') then
    return true;
  end if;
  if v_assignee = v_uid then
    return true;
  end if;
  return v_assignee is null and p_new_user_id = v_uid;
end
$function$;

revoke all on function public.team_task_assign_allowed_v1(uuid, uuid) from public, anon;
grant execute on function public.team_task_assign_allowed_v1(uuid, uuid) to authenticated, service_role;

create or replace function public.reassign_task(
  p_progress_id uuid,
  p_new_user_id uuid,
  p_reassigned_by_user_id uuid
)
returns table(success boolean, message text)
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
DECLARE
  v_team_id uuid;
  v_caller uuid := auth.uid();
BEGIN
  SELECT tp.team_id INTO v_team_id
  FROM task_progress tp
  WHERE tp.id = p_progress_id;

  IF NOT FOUND THEN
    RETURN QUERY SELECT false, 'Task not found';
    RETURN;
  END IF;

  IF v_caller IS NOT NULL AND NOT public.is_admin_v1() THEN
    IF v_team_id IS NULL OR NOT EXISTS (
      SELECT 1 FROM team_members tm
      WHERE tm.team_id = v_team_id
        AND tm.user_id = v_caller
        AND tm.left_at IS NULL
    ) THEN
      RAISE EXCEPTION 'reassign_task_denied' USING ERRCODE = '42501';
    END IF;
  END IF;

  -- The new owner has to be on the team.
  IF v_team_id IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM team_members tm
    WHERE tm.team_id = v_team_id
      AND tm.user_id = p_new_user_id
      AND tm.left_at IS NULL
  ) THEN
    RETURN QUERY SELECT false, 'User is not a member of this team';
    RETURN;
  END IF;

  IF NOT public.team_task_assign_allowed_v1(p_progress_id, p_new_user_id) THEN
    RAISE EXCEPTION 'reassign_task_denied: only the founder, a leader or the person the task is assigned to can reassign it'
      USING ERRCODE = '42501';
  END IF;

  UPDATE task_progress
  SET
    assigned_to_user_id = p_new_user_id,
    assigned_by_user_id = COALESCE(v_caller, p_reassigned_by_user_id),
    assigned_at = now(),
    updated_at = now()
  WHERE id = p_progress_id;

  RETURN QUERY SELECT true, 'Task reassigned successfully';
END;
$function$;

create or replace function public.assign_user_to_task_simple(
  p_progress_id uuid,
  p_user_id uuid,
  p_assigned_by_user_id uuid default null::uuid
)
returns table(success boolean, message text)
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  team_member_count integer;
begin
  -- A signed-in caller must be on the row's team (or an admin); the service
  -- role has no auth.uid() and passes.
  if auth.uid() is not null
     and not public.is_admin_v1()
     and not exists (
       select 1
       from task_progress tp
       join team_members tm on tm.team_id = tp.team_id
       where tp.id = p_progress_id
         and tm.user_id = auth.uid()
         and tm.left_at is null
     ) then
    return query select false, 'You are not a member of this team';
    return;
  end if;

  select count(*) into team_member_count
  from task_progress tp
  join team_members tm on tp.team_id = tm.team_id
  where tp.id = p_progress_id
    and tm.user_id = p_user_id
    and tm.left_at is null;

  if team_member_count = 0 then
    return query select false, 'User is not a member of this team';
    return;
  end if;

  if not public.team_task_assign_allowed_v1(p_progress_id, p_user_id) then
    return query select false, 'Only the founder or a leader can assign this task to someone else';
    return;
  end if;

  update task_progress
  set
    assigned_to_user_id = p_user_id,
    assigned_by_user_id = coalesce(auth.uid(), p_assigned_by_user_id),
    assigned_at = now(),
    updated_at = now()
  where id = p_progress_id;

  if found then
    return query select true, 'Task assigned successfully';
  else
    return query select false, 'Task not found';
  end if;
end
$function$;

-- ---------------------------------------------------------------------------
-- 2. Direct-write guard: a team task under review is locked; assignment rule
-- ---------------------------------------------------------------------------
create or replace function public.task_progress_guard_direct_writes_v1()
returns trigger
language plpgsql
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_protected text[] := array[
    'id', 'context', 'task_id', 'team_id', 'user_id', 'activity_type',
    'reviewer_user_id', 'points_awarded', 'peer_review_history',
    'submission_history', 'last_completed_at', 'next_available_at'
  ];
  v_col text;
begin
  -- SECURITY DEFINER RPCs run as their owner and the service role as itself:
  -- only a statement sent straight from a signed-in session is checked.
  if current_user not in ('authenticated', 'anon') then
    return coalesce(new, old);
  end if;

  if tg_op = 'DELETE' then
    if old.status = 'approved' then
      raise exception 'task_progress_locked: an approved task cannot be removed'
        using errcode = '42501';
    end if;
    -- A reviewer may be reading it right now.
    if old.status = 'pending_review'
       and old.context::text = 'team'
       and not public.is_admin_v1() then
      raise exception 'task_progress_locked: a task under review cannot be removed'
        using errcode = '42501';
    end if;
    return old;
  end if;

  if tg_op = 'INSERT' then
    if new.status not in ('not_started', 'in_progress')
       or new.reviewer_user_id is not null
       or new.points_awarded is not null
       or new.last_completed_at is not null
       or new.next_available_at is not null
       or coalesce(new.peer_review_history, '[]'::jsonb) <> '[]'::jsonb
       or coalesce(new.submission_history, '[]'::jsonb) <> '[]'::jsonb then
      raise exception 'task_progress_locked: a task must be created not started'
        using errcode = '42501';
    end if;
    return new;
  end if;

  foreach v_col in array v_protected loop
    if (to_jsonb(new) -> v_col) is distinct from (to_jsonb(old) -> v_col) then
      raise exception 'task_progress_locked: % cannot be changed directly', v_col
        using errcode = '42501';
    end if;
  end loop;

  if new.status is distinct from old.status then
    if old.status = 'approved' then
      raise exception 'task_progress_locked: an approved task cannot be reopened'
        using errcode = '42501';
    end if;
    if new.status in ('approved', 'rejected', 'revision_required', 'completed') then
      raise exception 'task_progress_locked: a review decision goes through the review'
        using errcode = '42501';
    end if;
    -- A team task under review moves only through the review itself.
    if old.status = 'pending_review'
       and old.context::text = 'team'
       and not public.is_admin_v1() then
      raise exception 'task_progress_locked: a task under review cannot be pulled back'
        using errcode = '42501';
    end if;
  end if;

  -- Assignment rule (same as reassign_task / assign_user_to_task_simple).
  if old.context::text = 'team'
     and new.assigned_to_user_id is distinct from old.assigned_to_user_id
     and not public.team_task_assign_allowed_v1(old.id, new.assigned_to_user_id) then
    raise exception 'task_assign_denied: only the founder or a leader can assign this task to someone else'
      using errcode = '42501';
  end if;

  return new;
end
$function$;

-- ---------------------------------------------------------------------------
-- 3. Review result goes to the whole team
-- ---------------------------------------------------------------------------
create or replace function public.notify_submitter_on_review_completion()
returns trigger
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_owner uuid;
  v_owner_name text;
  v_type text;
  v_task_title text;
  v_decision text;
  v_feedback text;
  v_data jsonb;
  r record;
begin
  if not ((new.status = 'approved' or new.status = 'rejected')
          and old.status is distinct from new.status) then
    return new;
  end if;

  if new.context::text = 'individual' then
    v_owner := new.user_id;
  else
    v_owner := coalesce(new.assigned_to_user_id, new.assigned_by_user_id);
  end if;

  select title into v_task_title from tasks where id = new.task_id;
  v_type := case when new.status = 'approved'
                 then 'peer_review_approved' else 'peer_review_rejected' end;

  if new.peer_review_history is not null
     and jsonb_typeof(new.peer_review_history) = 'array'
     and jsonb_array_length(new.peer_review_history) > 0 then
    v_decision := new.peer_review_history->-1->>'decision';
    v_feedback := new.peer_review_history->-1->>'feedback';
  end if;

  v_data := jsonb_build_object(
    'task_id', new.task_id,
    'task_progress_id', new.id,
    'task_title', v_task_title,
    'decision', v_decision,
    'feedback', v_feedback,
    'reviewer_id', new.reviewer_user_id,
    'team_id', new.team_id,
    -- task_progress id for team tasks (the actual instance), task id for solo
    'target_route', case
        when new.context::text = 'team' then '/dashboard/team-journey/task/' || new.id
        else '/dashboard/team-journey/task/' || new.task_id
      end,
    'target_tab', 'peer-review'
  );

  select name into v_owner_name from users where id = v_owner;

  for r in
    select v_owner as uid, true as is_owner
    where v_owner is not null
    union
    select tm.user_id, false
    from team_members tm
    where new.context::text = 'team'
      and new.team_id is not null
      and tm.team_id = new.team_id
      and tm.left_at is null
      and tm.user_id is distinct from v_owner
  loop
    -- Duplicate prevention: the same decision on the same row within 5 seconds
    if exists (
      select 1 from notifications n
      where n.user_id = r.uid
        and n.type = v_type
        and (n.data->>'task_progress_id')::uuid = new.id
        and n.created_at > now() - interval '5 seconds'
    ) then
      continue;
    end if;

    insert into notifications (user_id, type, title, message, data)
    values (
      r.uid,
      v_type,
      case when new.status = 'approved' then 'Task Approved! ✅' else 'Task Rejected ❌' end,
      case
        when r.is_owner and new.status = 'approved' then
          'Your task "' || v_task_title || '" has been approved by the reviewer.'
        when r.is_owner then
          'Your task "' || v_task_title || '" was rejected. Please check the feedback and resubmit.'
        when new.status = 'approved' then
          'Your team''s task "' || v_task_title || '" was approved. Your share of the reward is in.'
        else
          'Your team''s task "' || v_task_title || '" was rejected. '
            || coalesce(v_owner_name, 'Whoever owns it') || ' can check the feedback and resubmit.'
      end,
      v_data
    );
  end loop;

  return new;
end
$function$;

revoke all on function public.notify_submitter_on_review_completion() from public, anon, authenticated;

-- ---------------------------------------------------------------------------
-- 4. Team membership: removed / left / disbanded / role changed
-- ---------------------------------------------------------------------------
create or replace function public.disband_all_team_members(team_id_param uuid)
returns void
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
DECLARE
    disbandment_time TIMESTAMPTZ;
BEGIN
    disbandment_time := NOW();

    -- Check if the current user is the founder of the team
    IF NOT EXISTS (
        SELECT 1 FROM teams
        WHERE id = team_id_param
        AND founder_id = auth.uid()
    ) THEN
        RAISE EXCEPTION 'Only team founders can disband teams';
    END IF;

    -- Tell trg_team_members_notify this is a disband, not a removal.
    PERFORM set_config('app.team_disband', 'on', true);

    -- Update all active team members to set left_at
    UPDATE team_members
    SET left_at = disbandment_time
    WHERE team_id = team_id_param
    AND left_at IS NULL;

    PERFORM set_config('app.team_disband', 'off', true);

    -- Archive the team
    UPDATE teams
    SET status = 'archived',
        archived_at = disbandment_time,
        member_count = 0
    WHERE id = team_id_param;

    -- Cancel any pending invitations
    UPDATE team_invitations
    SET status = 'cancelled',
        responded_at = disbandment_time
    WHERE team_id = team_id_param
    AND status = 'pending';
END;
$function$;

create or replace function public.team_members_notify_v1()
returns trigger
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_actor uuid := auth.uid();
  v_team_name text;
  v_founder uuid;
  v_member_name text;
begin
  select t.name, t.founder_id into v_team_name, v_founder
  from teams t where t.id = new.team_id;

  if old.left_at is null and new.left_at is not null then
    if coalesce(current_setting('app.team_disband', true), '') = 'on' then
      -- The founder disbanded the team: everyone else hears about it.
      if new.user_id is distinct from v_actor then
        insert into notifications (user_id, type, title, message, data)
        values (
          new.user_id, 'team_update', 'Your team was disbanded',
          '"' || coalesce(v_team_name, 'Your team') || '" was disbanded by its founder. The Team XP and Team Points you earned stay with you.',
          jsonb_build_object('team_id', new.team_id, 'event', 'team_disbanded',
                             'target_route', '/dashboard/team-journey')
        );
      end if;
    elsif v_actor is not null and v_actor = new.user_id then
      -- The member left on their own: the founder hears about it.
      if v_founder is not null and v_founder is distinct from new.user_id then
        select name into v_member_name from users where id = new.user_id;
        insert into notifications (user_id, type, title, message, data)
        values (
          v_founder, 'team_update', 'A member left your team',
          coalesce(v_member_name, 'A member') || ' left "' || coalesce(v_team_name, 'your team') || '". Their tasks are unassigned again.',
          jsonb_build_object('team_id', new.team_id, 'event', 'member_left',
                             'member_id', new.user_id,
                             'target_route', '/dashboard/team-journey/' || new.team_id)
        );
      end if;
    else
      -- Removed by the founder or an admin.
      insert into notifications (user_id, type, title, message, data)
      values (
        new.user_id, 'team_update', 'You were removed from a team',
        'You are no longer a member of "' || coalesce(v_team_name, 'the team') || '". The Team XP and Team Points you earned stay with you.',
        jsonb_build_object('team_id', new.team_id, 'event', 'member_removed',
                           'target_route', '/dashboard/team-journey')
      );
    end if;
  elsif new.left_at is null
        and new.team_role is distinct from old.team_role
        and new.user_id is distinct from v_actor then
    insert into notifications (user_id, type, title, message, data)
    values (
      new.user_id, 'team_update', 'Your team role changed',
      'You are now ' || case new.team_role::text
          when 'founder' then 'the founder'
          when 'co_founder' then 'a co-founder'
          when 'leader' then 'a leader'
          else 'a member'
        end || ' of "' || coalesce(v_team_name, 'your team') || '".'
        || case when new.team_role::text = 'leader'
                then ' Leaders can assign and reassign the team''s tasks.' else '' end,
      jsonb_build_object('team_id', new.team_id, 'event', 'role_changed',
                         'role', new.team_role::text,
                         'target_route', '/dashboard/team-journey/' || new.team_id)
    );
  end if;

  return new;
end
$function$;

revoke all on function public.team_members_notify_v1() from public, anon, authenticated;

drop trigger if exists trg_team_members_notify on public.team_members;
create trigger trg_team_members_notify
  after update of left_at, team_role on public.team_members
  for each row execute function public.team_members_notify_v1();

-- ---------------------------------------------------------------------------
-- 5. Reviewer picked the task up / was taken off it
-- ---------------------------------------------------------------------------
create or replace function public.task_progress_notify_reviewer_v1()
returns trigger
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_owner uuid := coalesce(new.assigned_to_user_id, new.assigned_by_user_id);
  v_title text;
  v_route text := '/dashboard/team-journey/task/' || new.id;
begin
  if new.context::text <> 'team'
     or new.status <> 'pending_review'
     or old.status <> 'pending_review'
     or new.reviewer_user_id is not distinct from old.reviewer_user_id then
    return new;
  end if;

  select title into v_title from tasks where id = new.task_id;

  if old.reviewer_user_id is null and new.reviewer_user_id is not null then
    if v_owner is not null then
      insert into notifications (user_id, type, title, message, data)
      values (
        v_owner, 'peer_review', 'A reviewer picked up your task',
        '"' || coalesce(v_title, 'Your task') || '" is being reviewed now. You will hear back when the decision is in.',
        jsonb_build_object('task_id', new.task_id, 'task_progress_id', new.id,
                           'team_id', new.team_id, 'event', 'reviewer_accepted',
                           'target_route', v_route, 'target_tab', 'peer-review')
      );
    end if;
  elsif old.reviewer_user_id is not null and new.reviewer_user_id is null then
    if v_owner is not null then
      insert into notifications (user_id, type, title, message, data)
      values (
        v_owner, 'peer_review', 'Your task is back in the review queue',
        'The reviewer of "' || coalesce(v_title, 'your task') || '" did not finish, so another team can pick it up.',
        jsonb_build_object('task_id', new.task_id, 'task_progress_id', new.id,
                           'team_id', new.team_id, 'event', 'reviewer_released',
                           'target_route', v_route, 'target_tab', 'peer-review')
      );
    end if;
    if old.reviewer_user_id is distinct from auth.uid() then
      insert into notifications (user_id, type, title, message, data)
      values (
        old.reviewer_user_id, 'peer_review', 'A review was taken off your list',
        'Your review of "' || coalesce(v_title, 'a task') || '" was not finished in time and went back to the queue.',
        jsonb_build_object('task_id', new.task_id, 'task_progress_id', new.id,
                           'event', 'reviewer_released',
                           'target_route', '/dashboard/peer-review')
      );
    end if;
  end if;

  return new;
end
$function$;

revoke all on function public.task_progress_notify_reviewer_v1() from public, anon, authenticated;

drop trigger if exists trg_task_progress_notify_reviewer on public.task_progress;
create trigger trg_task_progress_notify_reviewer
  after update of reviewer_user_id on public.task_progress
  for each row execute function public.task_progress_notify_reviewer_v1();

-- ---------------------------------------------------------------------------
-- 6. Next stage opened
-- ---------------------------------------------------------------------------
create or replace function public.task_progress_notify_stage_unlock_v1()
returns trigger
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_stage integer;
  v_next record;
begin
  if new.context::text <> 'team'
     or new.team_id is null
     or new.status <> 'approved'
     or old.status = 'approved' then
    return new;
  end if;

  select a.stage_number into v_stage
  from tasks t
  join achievements a on a.id = t.achievement_id
  where t.id = new.task_id;

  if v_stage is null then
    return new;
  end if;

  select a.id, a.name into v_next
  from achievements a
  where a.active and a.context = 'team' and a.stage_number = v_stage + 1;

  if not found
     or not public.team_stage_unlocked_v1(new.team_id, v_next.id)
     or exists (
       select 1 from notifications n
       where n.type = 'team_update'
         and n.data->>'event' = 'stage_unlocked'
         and n.data->>'team_id' = new.team_id::text
         and n.data->>'achievement_id' = v_next.id::text
     ) then
    return new;
  end if;

  insert into notifications (user_id, type, title, message, data)
  select
    tm.user_id, 'team_update', 'New stage unlocked',
    '"' || v_next.name || '" is open: your team finished enough of the previous stage. Its tasks can be started now.',
    jsonb_build_object('team_id', new.team_id, 'event', 'stage_unlocked',
                       'achievement_id', v_next.id,
                       'target_route', '/dashboard/team-journey/' || new.team_id)
  from team_members tm
  where tm.team_id = new.team_id and tm.left_at is null;

  return new;
end
$function$;

revoke all on function public.task_progress_notify_stage_unlock_v1() from public, anon, authenticated;

drop trigger if exists trg_task_progress_notify_stage_unlock on public.task_progress;
create trigger trg_task_progress_notify_stage_unlock
  after update of status on public.task_progress
  for each row execute function public.task_progress_notify_stage_unlock_v1();

-- ---------------------------------------------------------------------------
-- 7. Strikes: explained -> admins, resolved / rejected -> the member
-- ---------------------------------------------------------------------------
create or replace function public.team_strikes_notify_v1()
returns trigger
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_team_name text;
  v_member_name text;
begin
  if new.status is not distinct from old.status then
    return new;
  end if;

  select name into v_team_name from teams where id = new.team_id;

  if new.status = 'explained' then
    -- Test teams stay out of the admins' way, as on the other admin screens.
    if coalesce(v_team_name, '') not like '[TEST]%' then
      select name into v_member_name
      from users where id = coalesce(new.explained_by_user_id, new.user_id);
      insert into notifications (user_id, type, title, message, data)
      select
        u.id, 'team_update', 'Strike explanation to review',
        coalesce(v_member_name, 'A student') || ' explained a strike of "'
          || coalesce(v_team_name, 'a team') || '".',
        jsonb_build_object('team_id', new.team_id, 'strike_id', new.id,
                           'event', 'strike_explained',
                           'target_route', '/dashboard/admin/teams',
                           'target_tab', 'strikes')
      from users u
      where u.primary_role = 'admin' and u.status = 'active';
    end if;
  elsif new.status in ('resolved', 'rejected') and new.user_id is not null then
    insert into notifications (user_id, type, title, message, data)
    values (
      new.user_id, 'team_update',
      case when new.status = 'resolved'
           then 'Strike explanation accepted' else 'Strike explanation not accepted' end,
      case when new.status = 'resolved'
           then 'Your strike in "' || coalesce(v_team_name, 'your team') || '" is resolved.'
           else 'The explanation for your strike in "' || coalesce(v_team_name, 'your team')
                || '" was not accepted'
                || coalesce(': ' || nullif(btrim(new.rejection_reason), ''), '')
                || '. The strike stays.'
      end,
      jsonb_build_object('team_id', new.team_id, 'strike_id', new.id,
                         'event', 'strike_' || new.status,
                         'target_route', '/dashboard/team-journey/' || new.team_id || '#strikes')
    );
  end if;

  return new;
end
$function$;

revoke all on function public.team_strikes_notify_v1() from public, anon, authenticated;

drop trigger if exists trg_team_strikes_notify on public.team_strikes;
create trigger trg_team_strikes_notify
  after update of status on public.team_strikes
  for each row execute function public.team_strikes_notify_v1();

-- ---------------------------------------------------------------------------
-- 8. Meetings: the founder may edit and delete any of the team's meetings
-- ---------------------------------------------------------------------------
drop policy if exists "Responsible person can update meeting status" on public.client_meetings;
drop policy if exists "Responsible person or founder can update meetings" on public.client_meetings;
create policy "Responsible person or founder can update meetings"
  on public.client_meetings
  for update
  to authenticated
  using (
    responsible_user_id = (select auth.uid())
    or exists (
      select 1 from public.teams t
      where t.id = client_meetings.team_id
        and t.founder_id = (select auth.uid())
        and t.status = 'active'
    )
  );

-- ---------------------------------------------------------------------------
-- 9. Admin team list: soft-deleted meetings are not meetings
-- ---------------------------------------------------------------------------
create or replace function public.get_teams_with_stats_v2()
returns table(
  id uuid, name text, status status_state, created_at timestamp with time zone,
  total_points integer, member_count bigint, meetings_count bigint,
  tasks_completed bigint, batch_id uuid, batch_name text,
  archived_at timestamp with time zone
)
language plpgsql
stable
security definer
set search_path to 'public'
as $function$
begin
  perform public.assert_admin_or_service_v1();
  return query
  select
    t.id, t.name, t.status, t.created_at,
    -- Team Points held by the current members (teams.team_points is a dead column)
    coalesce((
      select sum(u.team_points)
      from team_members tm
      join users u on u.id = tm.user_id
      where tm.team_id = t.id and tm.left_at is null
    ), 0)::integer,
    (select count(*) from team_members tm
      where tm.team_id = t.id and tm.left_at is null),
    (select count(*) from client_meetings cm
      where cm.team_id = t.id and cm.status = 'completed'
        and cm.deleted_at is null),
    -- a finished team task is 'approved'; 'completed' is never used
    (select count(*) from task_progress tp
      where tp.team_id = t.id and tp.status = 'approved'),
    t.batch_id, b.name, t.archived_at
  from teams t
  left join diploma_batches b on b.id = t.batch_id
  order by t.created_at desc;
end
$function$;
