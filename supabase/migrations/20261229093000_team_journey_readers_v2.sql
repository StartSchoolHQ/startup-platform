-- Team Journey readers v2 (2026-12-29). Purely additive; the v1 readers stay.
--
-- get_team_tasks_visible_v2: v1 plus is_mandatory, stage_locked, stage_number,
-- template_code. The confidential check uses the signed-in caller when there
-- is one instead of the user id the client sends.
-- get_team_achievement_dashboard_v2: v1 with active achievements and active
-- team tasks only (v1 kept showing retired cards), counted per task instead
-- of per progress row, plus the stage fields the cards need.
--
-- Rollback (revert the app code first):
--   drop function public.get_team_achievement_dashboard_v2(uuid, uuid);
--   drop function public.get_team_tasks_visible_v2(uuid, uuid);

create function public.get_team_tasks_visible_v2(
  p_team_id uuid,
  p_user_id uuid default null
)
returns table (
  progress_id uuid,
  task_id uuid,
  task_title text,
  task_description text,
  detailed_instructions text,
  category text,
  priority text,
  difficulty_level integer,
  estimated_hours numeric,
  base_xp_reward integer,
  base_points_reward integer,
  tips_content text,
  peer_review_criteria text,
  learning_objectives text,
  deliverables text,
  resources text,
  progress_status task_status_type,
  assigned_to_user_id uuid,
  assignee_name text,
  assignee_avatar_url text,
  assigned_at timestamptz,
  started_at timestamptz,
  completed_at timestamptz,
  is_available boolean,
  sort_order integer,
  achievement_id uuid,
  achievement_name text,
  reviewer_notes text,
  is_confidential boolean,
  is_mandatory boolean,
  stage_locked boolean,
  stage_number integer,
  template_code text
)
language plpgsql
stable
set search_path = public, pg_temp
as $function$
declare
  v_viewer uuid := coalesce(auth.uid(), p_user_id);
  v_can_see_confidential boolean := false;
begin
  if v_viewer is not null then
    select user_can_see_confidential_tasks(v_viewer, p_team_id)
      into v_can_see_confidential;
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
    coalesce(tp.review_feedback, ''),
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
      or v_can_see_confidential = true
    )
  order by t.sort_order, t.created_at;
end;
$function$;

revoke all on function public.get_team_tasks_visible_v2(uuid, uuid) from public, anon;
grant execute on function public.get_team_tasks_visible_v2(uuid, uuid) to authenticated, service_role;

create function public.get_team_achievement_dashboard_v2(
  p_team_id uuid,
  p_user_id uuid
)
returns table (
  client_meetings_count integer,
  achievements_unlocked boolean,
  client_meetings jsonb,
  achievements jsonb,
  tasks jsonb,
  stage_unlock_percent numeric
)
language plpgsql
stable
security definer
set search_path = public, pg_temp
as $function$
declare
  v_meetings_count integer;
  v_meetings jsonb;
  v_achievements jsonb;
  v_tasks jsonb;
  v_percent numeric;
begin
  select
    count(*) filter (where cm.status = 'completed'),
    coalesce(jsonb_agg(
      jsonb_build_object(
        'id', cm.id,
        'client_name', cm.client_name,
        'status', cm.status,
        'created_at', cm.created_at,
        'completed_at', cm.completed_at,
        'cancelled_at', cm.cancelled_at,
        'responsible_user_id', cm.responsible_user_id,
        'client_type', cm.client_type,
        'call_type', cm.call_type,
        'how_it_went', cm.how_it_went,
        'new_things_learned', cm.new_things_learned,
        'meeting_data', cm.meeting_data,
        'user_id', u.id,
        'user_name', u.name,
        'user_avatar_url', u.avatar_url
      )
    ), '[]'::jsonb)
  into v_meetings_count, v_meetings
  from client_meetings cm
  left join users u on u.id = cm.responsible_user_id
  where cm.team_id = p_team_id;

  -- Meeting details are for the team and admins only, as RLS on
  -- client_meetings has it; everyone else gets the count.
  if auth.uid() is not null
     and not public.is_admin_v1()
     and not exists (
       select 1 from team_members tm
       where tm.team_id = p_team_id
         and tm.user_id = auth.uid()
         and tm.left_at is null
     ) then
    v_meetings := '[]'::jsonb;
  end if;

  select least(100, greatest(0, coalesce((
    select case when ps.value->>'unlock_percent' ~ '^\d+(\.\d+)?$'
                then (ps.value->>'unlock_percent')::numeric end
    from platform_settings ps
    where ps.key = 'team_journey_stages'
  ), 75)))
  into v_percent;

  with task_counts as (
    select
      t.achievement_id as ach_id,
      count(*) as total_tasks,
      count(*) filter (where s.approved) as completed_tasks,
      count(*) filter (where s.touched) as active_tasks,
      count(*) filter (where t.is_mandatory) as mandatory_total,
      count(*) filter (where t.is_mandatory and s.approved) as mandatory_completed
    from tasks t
    cross join lateral (
      select
        exists (
          select 1 from task_progress tp
          where tp.task_id = t.id and tp.team_id = p_team_id
            and tp.context = 'team' and tp.status = 'approved'
        ) as approved,
        exists (
          select 1 from task_progress tp
          where tp.task_id = t.id and tp.team_id = p_team_id
            and tp.context = 'team'
            and tp.status in ('in_progress', 'pending_review', 'revision_required', 'approved')
        ) as touched
    ) s
    where t.is_active = true
      and t.activity_type = 'team'
      and t.achievement_id is not null
    group by t.achievement_id
  )
  select coalesce(jsonb_agg(
    jsonb_build_object(
      'achievement_id', a.id,
      'achievement_name', a.name,
      'achievement_description', a.description,
      'achievement_icon', a.icon,
      'color_theme', a.color_theme,
      'xp_reward', a.xp_reward,
      'points_reward', a.points_reward,
      'status', case
        when ta.achievement_id is not null then 'completed'
        when coalesce(tc.active_tasks, 0) > 0 then 'in-progress'
        else 'not-started'
      end,
      'completed_tasks', coalesce(tc.completed_tasks, 0),
      'total_tasks', coalesce(tc.total_tasks, 0),
      'mandatory_total', coalesce(tc.mandatory_total, 0),
      'mandatory_completed', coalesce(tc.mandatory_completed, 0),
      'sort_order', a.sort_order,
      'stage_number', a.stage_number,
      'always_unlocked', a.always_unlocked,
      'is_unlocked', public.team_stage_unlocked_v1(p_team_id, a.id)
    ) order by a.sort_order
  ), '[]'::jsonb)
  into v_achievements
  from achievements a
  left join team_achievements ta
    on ta.achievement_id = a.id and ta.team_id = p_team_id
  left join task_counts tc on tc.ach_id = a.id
  where a.context = 'team' and a.active = true;

  select coalesce(jsonb_agg(to_jsonb(task_row)), '[]'::jsonb)
  into v_tasks
  from public.get_team_tasks_visible_v2(p_team_id, p_user_id) as task_row;

  return query select
    v_meetings_count,
    v_meetings_count >= 8,
    v_meetings,
    v_achievements,
    v_tasks,
    v_percent;
end;
$function$;

revoke all on function public.get_team_achievement_dashboard_v2(uuid, uuid) from public, anon;
grant execute on function public.get_team_achievement_dashboard_v2(uuid, uuid) to authenticated, service_role;
