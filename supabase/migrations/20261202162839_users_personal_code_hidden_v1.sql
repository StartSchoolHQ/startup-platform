-- users.personal_code hidden from signed-in sessions (2026-12-02).
--
-- The users SELECT policy shows every active user's row to every signed-in
-- user, and the table grant covered every column, so personal_code (entered
-- per student before a diploma is issued) was readable by classmates. The
-- table-level SELECT is replaced by a column list without personal_code.
-- Everything that needs the code (diplomas) uses the service role, which is
-- untouched. INSERT / UPDATE / DELETE privileges are unchanged.
--
-- GOTCHA: a column added to public.users later is NOT readable by signed-in
-- sessions until it is granted:
--   grant select (<column>) on public.users to authenticated;
-- and `select *` on users fails for authenticated (students and admins).
--
-- Rollback: grant select on public.users to authenticated;

revoke select on public.users from authenticated;

grant select (
  id, name, email, avatar_url, primary_role, status, batch_id, invited_by,
  graduation_level, daily_validation_xp, total_xp, total_points,
  my_journey_xp, my_journey_credits, team_xp, team_points, qwasar_username,
  startup_module_completed, created_at, updated_at
) on public.users to authenticated;
