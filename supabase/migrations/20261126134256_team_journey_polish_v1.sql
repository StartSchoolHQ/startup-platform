-- Team Journey polish before the relaunch. Purely additive: three new
-- functions, one new SELECT policy, one new cron job. No existing function,
-- policy or row is changed.
--
-- 1. get_teams_xp_earned_v1(uuid[])  Team XP a team earned (positive
--    xp_change of its transactions), the same number the team page shows
--    (get_team_stats_combined). The team list card summed the members'
--    personal Team XP instead, which also counts review fees and XP from
--    earlier teams (477 vs 450 on "Test test").
-- 2. admin_change_team_founder_v1(uuid, uuid)  Admin only. Hands a team to
--    another active member when the founder drops out: old founder becomes
--    a member, the new one founder, teams.founder_id follows. Students have
--    no founder transfer.
-- 3. release_stale_peer_reviews_v1(interval default '4 days')  A reviewer
--    who accepted a team task and did nothing for four days is taken off
--    it, so the task returns to the open list. Cron only (service_role),
--    job peer-review-release-stale, hourly. Confidential tasks (reviewed by
--    admins) and archived teams are left alone.
-- 4. Policy "Founders can view their team invitations": the founder sees
--    every invitation of the team, also ones sent by a previous founder
--    (needed after 2, and by the pending list in the Invite tab).
--
-- ROLLBACK
--   select cron.unschedule('peer-review-release-stale');
--   drop function public.release_stale_peer_reviews_v1(interval),
--     public.admin_change_team_founder_v1(uuid, uuid),
--     public.get_teams_xp_earned_v1(uuid[]);
--   drop policy "Founders can view their team invitations"
--     on public.team_invitations;
--   (revert the app code first, it calls the first two)

-- 1 ---------------------------------------------------------------------
create or replace function public.get_teams_xp_earned_v1(p_team_ids uuid[])
returns table (team_id uuid, xp_earned integer)
language sql
stable
security definer
set search_path to 'public', 'pg_temp'
as $function$
  select t.team_id,
         coalesce(sum(t.xp_change) filter (where t.xp_change > 0), 0)::integer
  from transactions t
  where t.team_id = any (p_team_ids)
  group by t.team_id;
$function$;

revoke all on function public.get_teams_xp_earned_v1(uuid[]) from public, anon;
grant execute on function public.get_teams_xp_earned_v1(uuid[])
  to authenticated, service_role;

-- 2 ---------------------------------------------------------------------
create or replace function public.admin_change_team_founder_v1(
  p_team_id uuid,
  p_new_founder_id uuid
)
returns jsonb
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_team record;
  v_new_name text;
begin
  perform public.assert_admin_or_service_v1();

  select id, name, status, founder_id into v_team
  from teams where id = p_team_id
  for update;
  if not found then
    raise exception 'team_founder_change: team not found';
  end if;
  if v_team.status <> 'active' then
    raise exception 'team_founder_change: this team is not active';
  end if;
  if v_team.founder_id is not distinct from p_new_founder_id then
    raise exception 'team_founder_change: this person is already the founder';
  end if;
  if not exists (
    select 1 from team_members
    where team_id = p_team_id and user_id = p_new_founder_id
      and left_at is null
  ) then
    raise exception 'team_founder_change: the new founder must be an active member of the team';
  end if;

  update team_members
     set team_role = 'member'
   where team_id = p_team_id and team_role = 'founder' and left_at is null
     and user_id <> p_new_founder_id;

  update team_members
     set team_role = 'founder'
   where team_id = p_team_id and user_id = p_new_founder_id
     and left_at is null;

  update teams set founder_id = p_new_founder_id where id = p_team_id;

  select coalesce(nullif(name, ''), split_part(email, '@', 1))
    into v_new_name
  from users where id = p_new_founder_id;

  return jsonb_build_object(
    'success', true,
    'team_id', p_team_id,
    'previous_founder_id', v_team.founder_id,
    'founder_id', p_new_founder_id,
    'founder_name', v_new_name
  );
end
$function$;

revoke all on function public.admin_change_team_founder_v1(uuid, uuid)
  from public, anon;
grant execute on function public.admin_change_team_founder_v1(uuid, uuid)
  to authenticated, service_role;

-- 3 ---------------------------------------------------------------------
create or replace function public.release_stale_peer_reviews_v1(
  p_max_age interval default interval '4 days'
)
returns integer
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  r record;
  v_released integer := 0;
  v_name text;
  v_avatar text;
begin
  for r in
    select tp.id, tp.reviewer_user_id
    from task_progress tp
    join tasks t on t.id = tp.task_id
    join teams tm on tm.id = tp.team_id
    where tp.status = 'pending_review'
      and tp.context = 'team'
      and tp.reviewer_user_id is not null
      and tp.updated_at < now() - p_max_age
      and coalesce(t.is_confidential, false) = false
      and tm.status = 'active'
    for update of tp skip locked
  loop
    select name, avatar_url into v_name, v_avatar
    from users where id = r.reviewer_user_id;

    -- Same keys as add_peer_review_history_entry writes, so the client's
    -- history schema keeps parsing the array.
    update task_progress
       set reviewer_user_id = null,
           peer_review_history = coalesce(peer_review_history, '[]'::jsonb)
             || jsonb_build_object(
                  'timestamp', now()::text,
                  'event_type', 'reviewer_released',
                  'reviewer_id', r.reviewer_user_id,
                  'reviewer_name', v_name,
                  'reviewer_avatar_url', v_avatar,
                  'decision', null,
                  'feedback', 'Released automatically: no review within the time limit.'
                ),
           updated_at = now()
     where id = r.id;

    v_released := v_released + 1;
  end loop;

  return v_released;
end
$function$;

revoke all on function public.release_stale_peer_reviews_v1(interval)
  from public, anon, authenticated;
grant execute on function public.release_stale_peer_reviews_v1(interval)
  to service_role;

select cron.schedule(
  'peer-review-release-stale',
  '15 * * * *',
  $cron$select public.release_stale_peer_reviews_v1();$cron$
);

-- 4 ---------------------------------------------------------------------
create policy "Founders can view their team invitations"
  on public.team_invitations
  for select
  to authenticated
  using (
    team_id in (
      select t.id from public.teams t
      where t.founder_id = (select auth.uid())
    )
  );
