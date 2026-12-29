-- weekly_reports: no direct writes from signed-in sessions (2026-12-29).
--
-- Both report forms now write through SECURITY DEFINER functions that pick
-- the week on the server (submit_individual_weekly_report_v1,
-- submit_team_weekly_report_v1, save_weekly_report_draft), so the two direct
-- write policies only served as a way to file or move a report into a past
-- week. Reading is unchanged.
--
-- Rollback:
--   create policy "Users can submit weekly reports" on public.weekly_reports
--     for insert to authenticated
--     with check (user_id = (select auth.uid()));
--   create policy "Users can update their own reports" on public.weekly_reports
--     for update to authenticated
--     using (user_id = (select auth.uid()));

drop policy "Users can submit weekly reports" on public.weekly_reports;
drop policy "Users can update their own reports" on public.weekly_reports;
