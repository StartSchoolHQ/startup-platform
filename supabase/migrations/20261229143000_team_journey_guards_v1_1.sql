-- Team Journey guards, delta to 20261229130000 (2026-12-29, after the
-- automated security review of that commit). Three gaps, all direct-API only:
--
--  1. The submission of a team task under review or approved could still be
--     overwritten by a team member (only the status was locked).
--  2. The meeting UPDATE policy lets the founder edit any meeting, and
--     nothing checked a changed responsible_user_id: a meeting could be
--     pointed at someone outside the team.
--  3. team_task_assign_allowed_v1 let a founder / leader put a non-member on
--     a task by direct write, and a directly inserted team row could carry
--     any assignee.
--
-- Edited in place: task_progress_guard_direct_writes_v1 and
-- team_task_assign_allowed_v1 (both written earlier today; the guard's
-- pre-today body is task_progress_guard_direct_writes_v1_backup_v1),
-- client_meetings_guard_v1 (verbatim old body in client_meetings_guard_v1_backup_v1).
--
-- Rollback: re-apply the two functions from
-- 20261229130000_team_journey_notifications_and_guards_v1.sql (create or
-- replace) and restore client_meetings_guard_v1 from its _backup_v1.

do $backup$
declare
  v_def text;
begin
  if exists (select 1 from pg_proc where proname = 'client_meetings_guard_v1_backup_v1'
             and pronamespace = 'public'::regnamespace) then
    raise exception 'backup client_meetings_guard_v1_backup_v1 already exists';
  end if;
  select pg_get_functiondef(p.oid) into strict v_def
  from pg_proc p
  where p.proname = 'client_meetings_guard_v1' and p.pronamespace = 'public'::regnamespace;
  v_def := replace(v_def, 'FUNCTION public.client_meetings_guard_v1(',
                          'FUNCTION public.client_meetings_guard_v1_backup_v1(');
  execute v_def;
  execute 'revoke all on function public.client_meetings_guard_v1_backup_v1() from public, anon, authenticated';
end
$backup$;

-- ---------------------------------------------------------------------------
-- 3. Assignment rule: the new owner has to be on the team
-- ---------------------------------------------------------------------------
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

  -- Whoever takes the task has to be an active member of its team, whatever
  -- the caller's role (unassigning, a null new owner, is not a hand-over).
  if p_new_user_id is not null and not exists (
    select 1 from team_members tm
    where tm.team_id = v_team
      and tm.user_id = p_new_user_id
      and tm.left_at is null
  ) then
    return false;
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

-- ---------------------------------------------------------------------------
-- 1 + 3. Direct-write guard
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
  -- What the reviewer reads and what was decided on.
  v_submission text[] := array[
    'submission_data', 'submission_notes', 'submission_url',
    'submitted_at', 'completed_at', 'review_feedback'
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
    -- Assignment rule on a row created directly: the owner is on the team,
    -- and only the founder or a leader names someone other than themselves.
    if new.context::text = 'team'
       and new.assigned_to_user_id is not null
       and not public.is_admin_v1() then
      if not exists (
        select 1 from team_members tm
        where tm.team_id = new.team_id
          and tm.user_id = new.assigned_to_user_id
          and tm.left_at is null
      ) or (
        new.assigned_to_user_id is distinct from auth.uid()
        and not exists (
          select 1 from team_members tm
          where tm.team_id = new.team_id
            and tm.user_id = auth.uid()
            and tm.left_at is null
            and tm.team_role::text in ('founder', 'co_founder', 'leader')
        )
      ) then
        raise exception 'task_assign_denied: only the founder or a leader can assign this task to someone else'
          using errcode = '42501';
      end if;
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

  -- What was handed in stays as it was while it is under review and once it
  -- is approved; a rejected task is open for rework again.
  if old.context::text = 'team'
     and old.status in ('pending_review', 'approved')
     and not public.is_admin_v1() then
    foreach v_col in array v_submission loop
      if (to_jsonb(new) -> v_col) is distinct from (to_jsonb(old) -> v_col) then
        raise exception 'task_progress_locked: the submission cannot be changed while the task is under review or approved'
          using errcode = '42501';
      end if;
    end loop;
  end if;

  -- Assignment rule (same as reassign_task / assign_user_to_task_simple).
  if old.context::text = 'team'
     and new.assigned_to_user_id is distinct from old.assigned_to_user_id
     and not public.team_task_assign_allowed_v1(old.id, new.assigned_to_user_id) then
    raise exception 'task_assign_denied: only the founder or a leader can assign this task, and only to a team member'
      using errcode = '42501';
  end if;

  return new;
end
$function$;

-- ---------------------------------------------------------------------------
-- 2. A meeting's responsible person stays inside the team
-- ---------------------------------------------------------------------------
create or replace function public.client_meetings_guard_v1()
returns trigger
language plpgsql
set search_path to 'public', 'pg_temp'
as $function$
begin
  if current_user not in ('authenticated', 'anon') then
    return new;
  end if;
  if new.team_id is distinct from old.team_id then
    raise exception 'client_meeting_locked: a meeting cannot move to another team'
      using errcode = '42501';
  end if;
  if old.status = 'completed'
     and (new.status is distinct from old.status
          or new.completed_at is distinct from old.completed_at) then
    raise exception 'client_meeting_locked: a completed meeting stays completed'
      using errcode = '42501';
  end if;
  -- Same rule as the INSERT policy: whoever is responsible is on the team.
  if new.responsible_user_id is distinct from old.responsible_user_id
     and not exists (
       select 1 from team_members tm
       where tm.team_id = new.team_id
         and tm.user_id = new.responsible_user_id
         and tm.left_at is null
     ) then
    raise exception 'client_meeting_locked: the responsible person has to be a member of the team'
      using errcode = '42501';
  end if;
  return new;
end
$function$;
