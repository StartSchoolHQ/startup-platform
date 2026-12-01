-- Team Journey lockdown v1 (2026-11-26)
--
-- Closes the direct-write holes found in the pre-launch audit and fixes the
-- pieces that would misbehave once Team Journey is switched back on.
--
-- 1. Verbatim backups (`<fn>_backup_vN`, no EXECUTE for anon/authenticated)
--    of every function edited below.
-- 2. Direct-write guards (invoker trigger functions keyed on current_user, so
--    SECURITY DEFINER RPCs and the service role pass untouched):
--      task_progress   - no self-assigned reviewer, no direct approve/reject,
--                        approved rows cannot be reopened or deleted
--      teams           - a founder may only edit name/description/website/logo
--      client_meetings - a completed meeting cannot be un-completed (the
--                        reward trigger pays on every transition to completed)
-- 3. Policies: students lose direct INSERT/UPDATE/DELETE on team_members and
--    team_invitations, direct INSERT on teams and the ALL policy on
--    team_strikes. A meeting's responsible person must be on the team.
-- 4. New RPCs: send_team_invitation_v1 (founder only),
--    respond_team_invitation_v1, leave_team_v1, explain_strike_v1.
-- 5. Edited in place (same names, signatures, grants):
--      remove_team_member_v2            founder only
--      create_team_atomic               Team Points check, batch stamp,
--                                       refused while Team Journey is off
--      assign_user_to_task_simple       caller must be on the team
--      accept_external_task_for_review  team rows of active teams only
--      submit_external_peer_review      reviewer cannot be on the team
--      check_missed_weekly_reports_team_context, send_weekly_report_reminders,
--      send_weekly_report_reminders_sunday,
--      get_weekly_report_email_recipients_v1
--                                       only SUBMITTED reports count; the
--                                       strike check reads the previous week
--                                       from get_riga_week_boundaries (week 53)
--      get_available_users_for_invitation   active students only
--      get_teams_with_stats_v2          approved tasks, members' Team Points
--      get_live_team_leaderboard_data, generate_weekly_team_leaderboard_snapshots
--                                       only [TEST]-prefixed teams are hidden
--      award_team_achievement, check_achievement_completion_on_task_approval
--                                       inactive / recurring tasks never block
--                                       an achievement
-- 6. Unique index: one missed-report strike per member per week.
-- 7. Data: active teams without a batch get the single open batch.
--
-- Long functions with a one-line change are patched from their live body with
-- an asserted text replace (the patch raises if its anchor is missing); the
-- verbatim pre-change body is in the matching _backup function.
--
-- ROLLBACK
--   drop trigger trg_task_progress_guard_direct on public.task_progress;
--   drop trigger trg_teams_guard_columns on public.teams;
--   drop trigger trg_client_meetings_guard on public.client_meetings;
--   drop function public.task_progress_guard_direct_writes_v1(),
--     public.teams_guard_columns_v1(), public.client_meetings_guard_v1();
--   drop function public.send_team_invitation_v1(uuid, uuid),
--     public.respond_team_invitation_v1(uuid, boolean), public.leave_team_v1(),
--     public.explain_strike_v1(uuid, text);
--   drop index public.uq_team_strikes_missed_report_week;
--   alter function public.update_team_strikes_count() security invoker;
--   grant execute on function public.update_team_strikes_count() to anon, authenticated;
--   -- policies: re-create from the block at the bottom of this file
--   -- functions: pg_get_functiondef of each _backup, rename, re-apply, drop
--   -- data: update public.teams set batch_id = null
--   --         where id = 'f54b8eb6-9e3d-4ebd-80a8-15b7b66ffcf6';

-- ---------------------------------------------------------------------------
-- 1. Verbatim backups
-- ---------------------------------------------------------------------------
do $do$
declare
  r record;
  v_def text;
  v_new text;
  v_args text;
begin
  for r in
    select * from (values
      ('create_team_atomic', '_backup_v1'),
      ('remove_team_member_v2', '_backup_v1'),
      ('assign_user_to_task_simple', '_backup_v1'),
      ('accept_external_task_for_review', '_backup_v1'),
      ('submit_external_peer_review', '_backup_v5'),
      ('check_missed_weekly_reports_team_context', '_backup_v3'),
      ('send_weekly_report_reminders', '_backup_v3'),
      ('send_weekly_report_reminders_sunday', '_backup_v3'),
      ('get_weekly_report_email_recipients_v1', '_backup_v2'),
      ('get_available_users_for_invitation', '_backup_v1'),
      ('get_teams_with_stats_v2', '_backup_v1'),
      ('get_live_team_leaderboard_data', '_backup_v1'),
      ('generate_weekly_team_leaderboard_snapshots', '_backup_v1'),
      ('award_team_achievement', '_backup_v2'),
      ('check_achievement_completion_on_task_approval', '_backup_v3')
    ) as x(fn, suffix)
  loop
    select pg_get_functiondef(p.oid), pg_get_function_identity_arguments(p.oid)
      into strict v_def, v_args
    from pg_proc p
    where p.pronamespace = 'public'::regnamespace and p.proname = r.fn;

    v_new := replace(
      v_def,
      'FUNCTION public.' || r.fn || '(',
      'FUNCTION public.' || r.fn || r.suffix || '('
    );
    if v_new = v_def then
      raise exception 'backup rename failed for %', r.fn;
    end if;
    execute v_new;
    execute format(
      'revoke all on function public.%I(%s) from public, anon, authenticated',
      r.fn || r.suffix, v_args
    );
  end loop;
end
$do$;

-- ---------------------------------------------------------------------------
-- 2. Direct-write guards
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
  end if;

  return new;
end
$function$;

revoke all on function public.task_progress_guard_direct_writes_v1() from public, anon, authenticated;

drop trigger if exists trg_task_progress_guard_direct on public.task_progress;
create trigger trg_task_progress_guard_direct
  before insert or update or delete on public.task_progress
  for each row execute function public.task_progress_guard_direct_writes_v1();

create or replace function public.teams_guard_columns_v1()
returns trigger
language plpgsql
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_editable text[] := array['name', 'description', 'website', 'logo_url'];
begin
  if current_user not in ('authenticated', 'anon') then
    return new;
  end if;
  if (to_jsonb(new) - v_editable) is distinct from (to_jsonb(old) - v_editable) then
    raise exception 'teams_locked: only the name, description, website and logo can be edited'
      using errcode = '42501';
  end if;
  return new;
end
$function$;

revoke all on function public.teams_guard_columns_v1() from public, anon, authenticated;

drop trigger if exists trg_teams_guard_columns on public.teams;
create trigger trg_teams_guard_columns
  before update on public.teams
  for each row execute function public.teams_guard_columns_v1();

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
  return new;
end
$function$;

revoke all on function public.client_meetings_guard_v1() from public, anon, authenticated;

drop trigger if exists trg_client_meetings_guard on public.client_meetings;
create trigger trg_client_meetings_guard
  before update on public.client_meetings
  for each row execute function public.client_meetings_guard_v1();

-- The strikes-count sync trigger writes teams.strikes_count. As an invoker it
-- ran under the caller's RLS (a no-op unless the caller founded the team) and
-- would now trip the teams guard for an admin who is also that team's founder.
-- As a definer it always keeps the count right.
alter function public.update_team_strikes_count() security definer;
revoke all on function public.update_team_strikes_count() from public, anon, authenticated;

-- ---------------------------------------------------------------------------
-- 3. Policies
-- ---------------------------------------------------------------------------
drop policy if exists team_members_insert_restricted on public.team_members;
drop policy if exists team_members_update_restricted on public.team_members;
drop policy if exists team_members_delete_restricted on public.team_members;

drop policy if exists "Team members can create invitations" on public.team_invitations;
drop policy if exists "Invited users can update their invitations" on public.team_invitations;

drop policy if exists p_teams_insert_authenticated on public.teams;

drop policy if exists "Team leaders can manage strikes" on public.team_strikes;

alter policy "Team members can create meetings for their team"
  on public.client_meetings
  with check (
    exists (
      select 1 from public.team_members
      where team_members.team_id = client_meetings.team_id
        and team_members.user_id = (select auth.uid())
        and team_members.left_at is null
    )
    and exists (
      select 1 from public.team_members tm2
      where tm2.team_id = client_meetings.team_id
        and tm2.user_id = client_meetings.responsible_user_id
        and tm2.left_at is null
    )
  );

-- ---------------------------------------------------------------------------
-- 4. New RPCs
-- ---------------------------------------------------------------------------
create or replace function public.send_team_invitation_v1(
  p_team_id uuid,
  p_invited_user_id uuid
)
returns jsonb
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_uid uuid := auth.uid();
  v_team record;
  v_invitee record;
  v_id uuid;
begin
  if v_uid is null then
    raise exception 'team_invite_denied: sign in first' using errcode = '42501';
  end if;

  select id, name, status, founder_id into v_team
  from teams where id = p_team_id;
  if not found or v_team.status <> 'active' then
    raise exception 'team_invite_denied: this team is not active'
      using errcode = '42501';
  end if;
  if v_team.founder_id is distinct from v_uid then
    raise exception 'team_invite_denied: only the team founder can invite'
      using errcode = '42501';
  end if;

  select id, name, email, status into v_invitee
  from users where id = p_invited_user_id;
  if not found or v_invitee.status <> 'active' then
    raise exception 'team_invite_unavailable: this person cannot be invited';
  end if;
  if p_invited_user_id = v_uid then
    raise exception 'team_invite_unavailable: you are already on this team';
  end if;
  if exists (
    select 1 from team_members
    where user_id = p_invited_user_id and left_at is null
  ) then
    raise exception 'team_invite_unavailable: this person is already in a team';
  end if;
  if exists (
    select 1 from team_invitations
    where team_id = p_team_id
      and invited_user_id = p_invited_user_id
      and status = 'pending'
  ) then
    raise exception 'team_invite_unavailable: this person already has a pending invitation to this team';
  end if;

  insert into team_invitations (team_id, invited_user_id, invited_by_user_id, role, status)
  values (p_team_id, p_invited_user_id, v_uid, 'member', 'pending')
  returning id into v_id;

  return jsonb_build_object(
    'success', true,
    'invitation_id', v_id,
    'invited_name', coalesce(nullif(v_invitee.name, ''), split_part(v_invitee.email, '@', 1))
  );
end
$function$;

create or replace function public.respond_team_invitation_v1(
  p_invitation_id uuid,
  p_accept boolean
)
returns jsonb
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_uid uuid := auth.uid();
  v_inv record;
  v_team record;
  v_current_team text;
begin
  if v_uid is null then
    raise exception 'team_invitation_denied: sign in first' using errcode = '42501';
  end if;

  select * into v_inv
  from team_invitations
  where id = p_invitation_id
    and invited_user_id = v_uid
    and status = 'pending'
  for update;
  if not found then
    raise exception 'team_invitation_not_found: invitation not found or already answered';
  end if;

  if not coalesce(p_accept, false) then
    update team_invitations
    set status = 'declined', responded_at = now()
    where id = p_invitation_id;
    return jsonb_build_object('success', true, 'status', 'declined');
  end if;

  select id, name, status into v_team from teams where id = v_inv.team_id;
  if not found or v_team.status <> 'active' then
    raise exception 'team_invitation_team_archived: this team no longer exists';
  end if;

  select t.name into v_current_team
  from team_members tm
  join teams t on t.id = tm.team_id
  where tm.user_id = v_uid and tm.left_at is null
  limit 1;
  if found then
    raise exception 'team_invitation_already_in_team: you are already a member of "%"', v_current_team;
  end if;

  -- The team_members insert trigger declines this user's other pending
  -- invitations; this one is marked accepted right after.
  insert into team_members (team_id, user_id, team_role)
  values (v_inv.team_id, v_uid, 'member');

  update team_invitations
  set status = 'accepted', responded_at = now()
  where id = p_invitation_id;

  update teams t
  set member_count = (
    select count(*) from team_members tm
    where tm.team_id = t.id and tm.left_at is null
  )
  where t.id = v_inv.team_id;

  return jsonb_build_object(
    'success', true,
    'status', 'accepted',
    'team_id', v_inv.team_id,
    'team_name', v_team.name
  );
end
$function$;

create or replace function public.leave_team_v1()
returns jsonb
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_uid uuid := auth.uid();
  v_member record;
begin
  if v_uid is null then
    raise exception 'team_leave_denied: sign in first' using errcode = '42501';
  end if;

  select id, team_id, team_role into v_member
  from team_members
  where user_id = v_uid and left_at is null
  for update;
  if not found then
    raise exception 'team_leave_denied: you are not in a team';
  end if;
  if v_member.team_role = 'founder' then
    raise exception 'team_leave_denied: a founder cannot leave; disband the team instead';
  end if;

  update team_members set left_at = now() where id = v_member.id;

  update teams t
  set member_count = (
    select count(*) from team_members tm
    where tm.team_id = t.id and tm.left_at is null
  )
  where t.id = v_member.team_id;

  return jsonb_build_object('success', true, 'team_id', v_member.team_id);
end
$function$;

create or replace function public.explain_strike_v1(
  p_strike_id uuid,
  p_explanation text
)
returns jsonb
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_uid uuid := auth.uid();
  v_strike record;
  v_text text := btrim(coalesce(p_explanation, ''));
begin
  if v_uid is null then
    raise exception 'strike_explain_denied: sign in first' using errcode = '42501';
  end if;
  if v_text = '' or length(v_text) > 4000 then
    raise exception 'strike_explain_invalid: write an explanation of up to 4,000 characters';
  end if;

  select id, team_id, status into v_strike
  from team_strikes where id = p_strike_id
  for update;
  if not found then
    raise exception 'strike_explain_denied: strike not found' using errcode = '42501';
  end if;
  if not exists (
    select 1 from team_members
    where team_id = v_strike.team_id and user_id = v_uid and left_at is null
  ) then
    raise exception 'strike_explain_denied: only members of the team can explain its strikes'
      using errcode = '42501';
  end if;
  if v_strike.status not in ('active', 'explained') then
    raise exception 'strike_explain_closed: this strike is already %', v_strike.status;
  end if;

  update team_strikes
  set explanation = v_text,
      explained_by_user_id = v_uid,
      explained_at = now(),
      status = 'explained',
      updated_at = now()
  where id = p_strike_id;

  return jsonb_build_object('success', true, 'strike_id', p_strike_id);
end
$function$;

revoke all on function public.send_team_invitation_v1(uuid, uuid) from public, anon;
revoke all on function public.respond_team_invitation_v1(uuid, boolean) from public, anon;
revoke all on function public.leave_team_v1() from public, anon;
revoke all on function public.explain_strike_v1(uuid, text) from public, anon;
grant execute on function public.send_team_invitation_v1(uuid, uuid) to authenticated, service_role;
grant execute on function public.respond_team_invitation_v1(uuid, boolean) to authenticated, service_role;
grant execute on function public.leave_team_v1() to authenticated, service_role;
grant execute on function public.explain_strike_v1(uuid, text) to authenticated, service_role;

-- ---------------------------------------------------------------------------
-- 5. Edited in place
-- ---------------------------------------------------------------------------
create or replace function public.remove_team_member_v2(p_team_id uuid, p_user_id uuid)
returns void
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  caller_role team_role_type;
  removal_time timestamptz := now();
begin
  select team_role into caller_role
  from team_members
  where team_id = p_team_id
    and user_id = auth.uid()
    and left_at is null;

  if caller_role is null then
    raise exception 'You are not an active member of this team';
  end if;

  -- Only the founder manages people (2026-11-26; leaders and co-founders
  -- could remove members before).
  if caller_role <> 'founder' then
    raise exception 'team_remove_denied: only the team founder can remove members'
      using errcode = '42501';
  end if;

  if p_user_id = auth.uid() then
    raise exception 'You cannot remove yourself. Disband the team instead.';
  end if;

  if not exists (
    select 1 from team_members
    where team_id = p_team_id and user_id = p_user_id and left_at is null
  ) then
    raise exception 'Target user is not an active member of this team';
  end if;

  update team_members
  set left_at = removal_time
  where team_id = p_team_id
    and user_id = p_user_id
    and left_at is null;

  update team_invitations
  set status = 'cancelled',
      responded_at = removal_time
  where team_id = p_team_id
    and invited_user_id = p_user_id
    and status = 'pending';

  update teams t
  set member_count = (
    select count(*) from team_members tm
    where tm.team_id = t.id and tm.left_at is null
  )
  where t.id = p_team_id;
end
$function$;

create or replace function public.create_team_atomic(
  p_founder_id uuid,
  p_team_name text,
  p_description text
)
returns jsonb
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_team_id uuid;
  v_team_creation_cost integer := 100;
  v_user_points integer;
  v_batch_id uuid;
begin
  if auth.uid() is distinct from p_founder_id then
    raise exception 'Unauthorized';
  end if;

  -- Teams are a Team Journey feature; admins may still create one to test.
  if not public.journey_enabled_v1('team_journey') and not public.is_admin_v1() then
    raise exception 'Team Journey is not open yet';
  end if;

  if exists (
    select 1 from team_members
    where user_id = p_founder_id
      and left_at is null
  ) then
    raise exception 'You are already in a team';
  end if;

  -- The cost is paid in Team Points (the transaction below is
  -- activity_type = 'team', so the split-economy trigger debits team_points).
  select team_points, batch_id into v_user_points, v_batch_id
  from users
  where id = p_founder_id;

  if coalesce(v_user_points, 0) < v_team_creation_cost then
    raise exception 'Insufficient Team Points. You need % Team Points', v_team_creation_cost;
  end if;

  -- The founder's batch, else the single open batch (same rule as
  -- handle_new_auth_user), so batch-scoped admin pages see the team.
  if v_batch_id is null then
    select case when count(*) = 1 then (array_agg(id))[1] end
      into v_batch_id
    from diploma_batches
    where closed_at is null;
  end if;

  insert into teams (name, description, founder_id, member_count, formation_cost, batch_id)
  values (p_team_name, p_description, p_founder_id, 1, v_team_creation_cost, v_batch_id)
  returning id into v_team_id;

  insert into team_members (team_id, user_id, team_role)
  values (v_team_id, p_founder_id, 'founder');

  -- Legacy combined wallet, kept in step with the ledger.
  update users
  set total_points = greatest(total_points - v_team_creation_cost, 0)
  where id = p_founder_id;

  insert into transactions (
    user_id, team_id, activity_type, type,
    points_change, xp_change, points_type, description
  ) values (
    p_founder_id, v_team_id, 'team', 'team_cost',
    -v_team_creation_cost, 0, 'individual',
    'Created team: ' || p_team_name
  );

  return jsonb_build_object(
    'id', v_team_id,
    'name', p_team_name,
    'description', p_description,
    'founder_id', p_founder_id
  );
end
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

-- accept_external_task_for_review: only team rows of active teams.
do $do$
declare
  v_def text;
  v_new text;
begin
  select pg_get_functiondef(p.oid) into strict v_def
  from pg_proc p
  where p.pronamespace = 'public'::regnamespace
    and p.proname = 'accept_external_task_for_review';

  v_new := replace(
    v_def,
    '  -- CHANGE: Check if this is a continuation (reviewer has history with this task)',
    $patch$  -- Peer review is for team tasks of teams that are still running. A solo
  -- (My Journey) row, or a row left behind by an archived team, is refused.
  IF v_task_record.context IS DISTINCT FROM 'team'
     OR NOT EXISTS (
       SELECT 1 FROM teams t
       WHERE t.id = v_task_record.team_id AND t.status = 'active'
     ) THEN
    RETURN json_build_object(
      'success', false,
      'error', 'This task is not open for peer review'
    );
  END IF;

  -- CHANGE: Check if this is a continuation (reviewer has history with this task)$patch$
  );
  if v_new = v_def then
    raise exception 'patch anchor missing: accept_external_task_for_review';
  end if;
  execute v_new;
end
$do$;

-- submit_external_peer_review: the reviewer cannot be on the submitting team.
do $do$
declare
  v_def text;
  v_new text;
begin
  select pg_get_functiondef(p.oid) into strict v_def
  from pg_proc p
  where p.pronamespace = 'public'::regnamespace
    and p.proname = 'submit_external_peer_review';

  v_new := replace(
    v_def,
    '    task_xp := COALESCE(task_record.base_xp_reward, 0);',
    $patch$    -- AUTH GUARD: the reviewer must be outside the submitting team
    IF task_record.team_id IS NOT NULL AND EXISTS (
        SELECT 1 FROM team_members tm
        WHERE tm.team_id = task_record.team_id
          AND tm.user_id = current_user_id
          AND tm.left_at IS NULL
    ) THEN
        RETURN json_build_object(
            'success', false,
            'error', 'You cannot review a task of your own team.',
            'error_code', 'OWN_TEAM_TASK',
            'progress_id', p_progress_id
        );
    END IF;

    task_xp := COALESCE(task_record.base_xp_reward, 0);$patch$
  );
  if v_new = v_def then
    raise exception 'patch anchor missing: submit_external_peer_review';
  end if;
  execute v_new;
end
$do$;

create or replace function public.check_missed_weekly_reports_team_context()
returns table(
  team_id uuid, team_name text, user_id uuid, user_name text,
  week_number integer, week_year integer, week_start date, week_end date
)
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  prev record;
begin
  -- Weekly reports & strikes are a Team Journey feature: nothing is missed while it is off.
  if not public.journey_enabled_v1('team_journey') then return; end if;

  -- The week that just closed, straight from the shared boundary function
  -- (the old "week 1 -> 52" arithmetic was wrong in 53-week ISO years).
  select * into prev
  from get_riga_week_boundaries(current_timestamp - interval '7 days');

  return query
  select
    tm.team_id,
    t.name as team_name,
    tm.user_id,
    u.name as user_name,
    prev.week_number as week_number,
    prev.week_year as week_year,
    prev.week_start as week_start,
    prev.week_end as week_end
  from team_members tm
  join teams t on t.id = tm.team_id
  join users u on u.id = tm.user_id
  where t.status = 'active'
  and tm.left_at is null
  -- 8000 Team XP exemption: these members are no longer required to submit
  and u.team_xp < 8000
  and not exists (
    select 1 from weekly_reports wr
    where wr.user_id = tm.user_id
    and wr.team_id = tm.team_id
    and wr.context = 'team'
    -- a draft is not a report
    and coalesce(wr.status, 'submitted') = 'submitted'
    and wr.week_number = prev.week_number
    and wr.week_year = prev.week_year
  )
  order by t.name, u.name;
end
$function$;

create or replace function public.send_weekly_report_reminders()
returns integer
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
    current_boundaries record;
    reminder_count integer := 0;
begin
    -- Weekly reports are a Team Journey feature: no reminders while it is off.
    if not public.journey_enabled_v1('team_journey') then return 0; end if;

    select * into current_boundaries from get_riga_week_boundaries();

    insert into notifications (user_id, type, title, message, data)
    select
        tm.user_id,
        'weekly_report_reminder_2day',
        'Weekly report reminder',
        'Don''t forget to submit your weekly report for ' || t.name || ' before Monday 10:00!',
        jsonb_build_object(
            'team_id', tm.team_id,
            'teamName', t.name,
            'context', 'team',
            'week_number', current_boundaries.week_number,
            'week_year', current_boundaries.week_year
        )
    from team_members tm
    join teams t on t.id = tm.team_id
    join users u on u.id = tm.user_id
    where t.status = 'active'
    and tm.left_at is null
    -- 8000 Team XP exemption: no reminders for exempt members
    and u.team_xp < 8000
    and not exists (
        select 1 from weekly_reports wr
        where wr.user_id = tm.user_id
        and wr.team_id = tm.team_id
        and wr.context = 'team'
        -- a draft is not a report
        and coalesce(wr.status, 'submitted') = 'submitted'
        and wr.week_number = current_boundaries.week_number
        and wr.week_year = current_boundaries.week_year
    )
    and not exists (
        select 1 from notifications n
        where n.user_id = tm.user_id
        and n.type = 'weekly_report_reminder_2day'
        and n.created_at >= current_boundaries.week_start::timestamp
        and (n.data->>'team_id') = tm.team_id::text
    );

    get diagnostics reminder_count = row_count;
    return reminder_count;
end
$function$;

create or replace function public.send_weekly_report_reminders_sunday()
returns integer
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
    current_boundaries record;
    reminder_count integer := 0;
begin
    -- Weekly reports are a Team Journey feature: no reminders while it is off.
    if not public.journey_enabled_v1('team_journey') then return 0; end if;

    select * into current_boundaries from get_riga_week_boundaries();

    insert into notifications (user_id, type, title, message, data)
    select
        tm.user_id,
        'weekly_report_reminder_1day',
        'Last chance — weekly report due tomorrow!',
        'Submit your weekly report for ' || t.name || ' before Monday 10:00! Missing it will cost your team 100 points.',
        jsonb_build_object(
            'team_id', tm.team_id,
            'teamName', t.name,
            'context', 'team',
            'week_number', current_boundaries.week_number,
            'week_year', current_boundaries.week_year
        )
    from team_members tm
    join teams t on t.id = tm.team_id
    join users u on u.id = tm.user_id
    where t.status = 'active'
    and tm.left_at is null
    -- 8000 Team XP exemption: no reminders for exempt members
    and u.team_xp < 8000
    and not exists (
        select 1 from weekly_reports wr
        where wr.user_id = tm.user_id
        and wr.team_id = tm.team_id
        and wr.context = 'team'
        -- a draft is not a report
        and coalesce(wr.status, 'submitted') = 'submitted'
        and wr.week_number = current_boundaries.week_number
        and wr.week_year = current_boundaries.week_year
    )
    and not exists (
        select 1 from notifications n
        where n.user_id = tm.user_id
        and n.type = 'weekly_report_reminder_1day'
        and n.created_at >= current_boundaries.week_start::timestamp
        and (n.data->>'team_id') = tm.team_id::text
    );

    get diagnostics reminder_count = row_count;
    return reminder_count;
end
$function$;

-- get_weekly_report_email_recipients_v1: team branch counts submitted reports only.
do $do$
declare
  v_def text;
  v_new text;
begin
  select pg_get_functiondef(p.oid) into strict v_def
  from pg_proc p
  where p.pronamespace = 'public'::regnamespace
    and p.proname = 'get_weekly_report_email_recipients_v1';

  v_new := replace(
    v_def,
    E'          and wr.context = ''team''\n          and wr.week_number = v_team.week_number',
    E'          and wr.context = ''team''\n          and coalesce(wr.status, ''submitted'') = ''submitted''\n          and wr.week_number = v_team.week_number'
  );
  if v_new = v_def then
    raise exception 'patch anchor missing: get_weekly_report_email_recipients_v1';
  end if;
  execute v_new;
end
$do$;

create or replace function public.get_available_users_for_invitation(
  p_team_id uuid,
  p_search_term text default ''::text
)
returns table(id uuid, name text, email text, avatar_url text, graduation_level integer)
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
begin
  return query
  select
    u.id,
    u.name,
    u.email,
    u.avatar_url,
    u.graduation_level
  from users u
  where u.status = 'active'
  -- students only; an admin testing a team may also pick admins
  and (u.primary_role = 'user' or public.is_admin_v1())
  and u.id not in (
    -- anyone already in a team (this one included)
    select tm.user_id from team_members tm
    where tm.left_at is null

    union

    -- anyone with a pending invitation to this team
    select ti.invited_user_id from team_invitations ti
    where ti.team_id = p_team_id and ti.status = 'pending'
  )
  and u.id in (
    select au.id from auth.users au where au.email_confirmed_at is not null
  )
  and (
    p_search_term = '' or
    u.name ilike '%' || p_search_term || '%' or
    u.email ilike '%' || p_search_term || '%'
  )
  order by u.name asc
  limit 20;
end
$function$;

create or replace function public.get_teams_with_stats_v2()
returns table(
  id uuid, name text, status status_state, created_at timestamp with time zone,
  total_points integer, member_count bigint, meetings_count bigint,
  tasks_completed bigint, batch_id uuid, batch_name text,
  archived_at timestamp with time zone
)
language plpgsql
stable security definer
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
      where cm.team_id = t.id and cm.status = 'completed'),
    -- a finished team task is 'approved'; 'completed' is never used
    (select count(*) from task_progress tp
      where tp.team_id = t.id and tp.status = 'approved'),
    t.batch_id, b.name, t.archived_at
  from teams t
  left join diploma_batches b on b.id = t.batch_id
  order by t.created_at desc;
end
$function$;

-- Team leaderboard (live + weekly snapshot): hide only [TEST]-prefixed teams.
do $do$
declare
  v_fn text;
  v_def text;
  v_new text;
begin
  foreach v_fn in array array[
    'get_live_team_leaderboard_data',
    'generate_weekly_team_leaderboard_snapshots'
  ] loop
    select pg_get_functiondef(p.oid) into strict v_def
    from pg_proc p
    where p.pronamespace = 'public'::regnamespace and p.proname = v_fn;

    v_new := replace(v_def, E'\n      AND LOWER(t.name) NOT LIKE ''%test%''', '');
    v_new := replace(v_new, ' AND LOWER(name) NOT LIKE ''%test%''', '');
    if v_new = v_def or position('%test%' in v_new) > 0 then
      raise exception 'patch failed: %', v_fn;
    end if;
    execute v_new;
  end loop;
end
$do$;

-- award_team_achievement: inactive and recurring tasks never block the award
-- (the trigger below already ignored recurring ones).
do $do$
declare
  v_def text;
  v_new text;
begin
  select pg_get_functiondef(p.oid) into strict v_def
  from pg_proc p
  where p.pronamespace = 'public'::regnamespace
    and p.proname = 'award_team_achievement';

  v_new := replace(
    v_def,
    E'    WHERE t.achievement_id = p_achievement_id\n    AND NOT EXISTS (',
    E'    WHERE t.achievement_id = p_achievement_id\n    AND t.is_active = true\n    AND COALESCE(t.is_recurring, false) = false\n    AND NOT EXISTS ('
  );
  if v_new = v_def then
    raise exception 'patch anchor missing: award_team_achievement';
  end if;
  execute v_new;
end
$do$;

create or replace function public.check_achievement_completion_on_task_approval()
returns trigger
language plpgsql
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_task record;
  v_achievement_id uuid;
  v_all_tasks_complete boolean;
begin
  if new.status = 'approved' and (old.status is null or old.status != 'approved') then

    select t.id, t.achievement_id, t.is_recurring
    into v_task
    from tasks t
    where t.id = new.task_id;

    if v_task.is_recurring = true then
      return new;
    end if;

    if v_task.achievement_id is not null then
      v_achievement_id := v_task.achievement_id;

      if new.context = 'team' and new.team_id is not null then
        select not exists (
          select 1
          from tasks t
          where t.achievement_id = v_achievement_id
            and t.is_active = true
            and (t.is_recurring = false or t.is_recurring is null)
            and not exists (
              select 1 from task_progress tp
              where tp.task_id = t.id
                and tp.team_id = new.team_id
                and tp.context = 'team'
                and tp.status = 'approved'
            )
        ) into v_all_tasks_complete;

        if v_all_tasks_complete then
          begin
            perform award_team_achievement(new.team_id, v_achievement_id);
          exception when others then
            raise warning 'Could not award team achievement: %', sqlerrm;
          end;
        end if;
      end if;

      if new.context = 'individual' and new.user_id is not null then
        select not exists (
          select 1
          from tasks t
          where t.achievement_id = v_achievement_id
            and t.is_active = true
            and coalesce(t.is_recurring, false) = false
            and not exists (
              select 1 from task_progress tp
              where tp.task_id = t.id
                and tp.user_id = new.user_id
                and tp.context = 'individual'
                and tp.status = 'approved'
            )
        ) into v_all_tasks_complete;

        if v_all_tasks_complete then
          begin
            perform check_and_award_achievement_v2(new.user_id, v_achievement_id);
          exception when others then
            raise warning 'Could not award individual achievement: %', sqlerrm;
          end;
        end if;
      end if;
    end if;
  end if;

  return new;
end
$function$;

-- ---------------------------------------------------------------------------
-- 6. One missed-report strike per member per week
-- ---------------------------------------------------------------------------
create unique index if not exists uq_team_strikes_missed_report_week
  on public.team_strikes (team_id, user_id, week_year, week_number)
  where strike_type = 'missed_weekly_report';

-- ---------------------------------------------------------------------------
-- 7. Data: active teams created before the batch stamp
-- ---------------------------------------------------------------------------
update public.teams t
set batch_id = ob.id
from (
  select case when count(*) = 1 then (array_agg(id))[1] end as id
  from public.diploma_batches
  where closed_at is null
) ob
where t.status = 'active'
  and t.batch_id is null
  and ob.id is not null;

-- ---------------------------------------------------------------------------
-- Dropped policies, for rollback
-- ---------------------------------------------------------------------------
-- create policy team_members_insert_restricted on public.team_members
--   for insert to authenticated
--   with check ((user_id = (select auth.uid())) or exists (select 1 from teams
--     where teams.id = team_members.team_id and teams.founder_id = (select auth.uid())));
-- create policy team_members_update_restricted on public.team_members
--   for update to authenticated
--   using ((user_id = (select auth.uid())) or exists (select 1 from teams
--     where teams.id = team_members.team_id and teams.founder_id = (select auth.uid())))
--   with check ((user_id = (select auth.uid())) or exists (select 1 from teams
--     where teams.id = team_members.team_id and teams.founder_id = (select auth.uid())));
-- create policy team_members_delete_restricted on public.team_members
--   for delete to authenticated
--   using ((user_id = (select auth.uid())) or exists (select 1 from teams
--     where teams.id = team_members.team_id and teams.founder_id = (select auth.uid())));
-- create policy "Team members can create invitations" on public.team_invitations
--   for insert to authenticated
--   with check (exists (select 1 from team_members
--     where team_members.team_id = team_invitations.team_id
--       and team_members.user_id = (select auth.uid()) and team_members.left_at is null));
-- create policy "Invited users can update their invitations" on public.team_invitations
--   for update to authenticated using (invited_user_id = (select auth.uid()));
-- create policy p_teams_insert_authenticated on public.teams
--   for insert to authenticated with check (founder_id = (select auth.uid()));
-- create policy "Team leaders can manage strikes" on public.team_strikes
--   for all to authenticated
--   using (exists (select 1 from team_members
--     where team_members.team_id = team_strikes.team_id
--       and team_members.user_id = (select auth.uid())
--       and team_members.team_role = any (array['founder'::team_role_type,
--         'co_founder'::team_role_type, 'leader'::team_role_type])
--       and team_members.left_at is null));
-- alter policy "Team members can create meetings for their team" on public.client_meetings
--   with check (exists (select 1 from team_members
--     where team_members.team_id = client_meetings.team_id
--       and team_members.user_id = (select auth.uid()) and team_members.left_at is null));
