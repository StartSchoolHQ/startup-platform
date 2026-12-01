-- One weekly-report deadline for both journeys: Monday 12:00 Riga time.
--
-- The solo report moved to 12:00 on 2026-10-26; the team report stayed on
-- 10:00 through the shared get_riga_week_boundaries (read by 16 functions:
-- team reports, strikes, reminders, leaderboard week labels, action items).
-- This moves that shared cutoff to 12:00, so everything reading it moves
-- together. Applied on a Thursday with Team Journey switched off, so no
-- open week changes.
--
-- 1. get_riga_week_boundaries: Monday before 12:00 Riga (was 10:00) still
--    counts as the previous week. Same name, signature, grants.
-- 2. Copy "Monday 10:00" -> "Monday 12:00" in send_weekly_report_reminders,
--    send_weekly_report_reminders_sunday and the team branch of
--    get_weekly_report_email_recipients_v1.
-- 3. Cron: weekly-strikes-automation 09:00 -> 10:05 UTC Monday (12:05 Riga
--    in winter, 13:05 in summer: always after the cutoff; at 09:00 UTC it
--    would run an hour BEFORE the winter cutoff and check the wrong week).
--    weekly-leaderboard-snapshots-monday 08:05 -> 10:10 UTC for the same
--    reason.
--
-- All four functions are patched from their live body with an asserted
-- regex replace; verbatim pre-change bodies in
-- get_riga_week_boundaries_backup_v1, send_weekly_report_reminders_backup_v4,
-- send_weekly_report_reminders_sunday_backup_v4,
-- get_weekly_report_email_recipients_v1_backup_v3 (no EXECUTE for anon /
-- authenticated).
--
-- ROLLBACK
--   per function: pg_get_functiondef of the _backup, rename, re-apply, drop
--   the backup;
--   select cron.alter_job(2, schedule := '0 9 * * 1');
--   select cron.alter_job(6, schedule := '5 8 * * 1');
--   and revert the client copy (git).

do $do$
declare
  r record;
  v_def text;
  v_new text;
  v_args text;
begin
  for r in
    select * from (values
      ('get_riga_week_boundaries', '_backup_v1', '''10:00:00''', '''12:00:00'''),
      ('send_weekly_report_reminders', '_backup_v4', 'Monday 10:00', 'Monday 12:00'),
      ('send_weekly_report_reminders_sunday', '_backup_v4', 'Monday 10:00', 'Monday 12:00'),
      ('get_weekly_report_email_recipients_v1', '_backup_v3', 'Monday 10:00', 'Monday 12:00')
    ) as x(fn, suffix, old_text, new_text)
  loop
    if exists (
      select 1 from pg_proc p
      where p.pronamespace = 'public'::regnamespace
        and p.proname = r.fn || r.suffix
    ) then
      raise exception 'backup % already exists', r.fn || r.suffix;
    end if;

    select pg_get_functiondef(p.oid), pg_get_function_identity_arguments(p.oid)
      into strict v_def, v_args
    from pg_proc p
    where p.pronamespace = 'public'::regnamespace and p.proname = r.fn;

    -- verbatim backup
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

    -- patch
    v_new := replace(v_def, r.old_text, r.new_text);
    if v_new = v_def then
      raise exception '%: text "%" not found', r.fn, r.old_text;
    end if;
    if r.fn = 'get_riga_week_boundaries' then
      v_new := replace(v_new, 'Monday before 10:00 Riga', 'Monday before 12:00 Riga');
    end if;
    execute v_new;
  end loop;
end
$do$;

select cron.alter_job(2, schedule := '5 10 * * 1');
select cron.alter_job(6, schedule := '10 10 * * 1');
