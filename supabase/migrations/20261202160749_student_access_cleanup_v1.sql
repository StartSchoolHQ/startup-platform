-- Student access cleanup v1 (2026-12-02). Four holes found in the advisor /
-- cheat-surface review; none is on a path the app uses with a student
-- session. Dry-run verified as a student in a rolled-back transaction.
--
-- 1. Two old backup tables had RLS off and full privileges for signed-in
--    users (one held an old auth.users row). Dropped on Elias's instruction;
--    there is no rollback for the data.
-- 2. scholarship_attach_return_token / scholarship_record_signing_session_v2
--    were callable by any signed-in user; the app calls them with the
--    service role only (src/lib/scholarship/data.ts).
-- 3. support_rate_limits: students write their own cooldown row through the
--    ticket route. A trigger now forces the timestamp to now() for student
--    sessions, so the row can no longer be backdated to skip the cooldown.
--    The route is unchanged.
-- 4. assign_tasks_to_new_team was callable by any signed-in user. It is dead
--    code (its trigger is not attached and it reads a column that no longer
--    exists); only the grant is removed.
--
-- Rollback:
--   grant execute on function public.scholarship_attach_return_token(uuid, text) to authenticated;
--   grant execute on function public.scholarship_record_signing_session_v2(uuid, text, text, text, text) to authenticated;
--   grant execute on function public.assign_tasks_to_new_team(uuid) to authenticated;
--   drop trigger trg_support_rate_limits_stamp on public.support_rate_limits;
--   drop function public.support_rate_limits_stamp_v1();

drop table public.deleted_janis_reset_backup_20260925;
drop table public.reading_resources_backup_20260930;

revoke execute on function public.scholarship_attach_return_token(uuid, text)
  from authenticated;
revoke execute on function public.scholarship_record_signing_session_v2(uuid, text, text, text, text)
  from authenticated;
revoke execute on function public.assign_tasks_to_new_team(uuid)
  from authenticated;

create function public.support_rate_limits_stamp_v1()
returns trigger
language plpgsql
set search_path = public, pg_temp
as $$
begin
  -- Student sessions can only start their cooldown now, never move it.
  if current_user in ('authenticated', 'anon') then
    new.last_submission_at := now();
    new.updated_at := now();
  end if;
  return new;
end
$$;

revoke execute on function public.support_rate_limits_stamp_v1()
  from public, anon, authenticated;

create trigger trg_support_rate_limits_stamp
  before insert or update on public.support_rate_limits
  for each row execute function public.support_rate_limits_stamp_v1();
