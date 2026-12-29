-- Stage gate, second hardening pass (2026-12-29).
-- 1. A retired or inactive team task can no longer be started: its
--    achievement has no stage number, so the stage rule treated it as open,
--    and RLS lets a member insert a row for any task id.
-- 2. The 8 completed client meetings that open a team's task list were only
--    enforced by the page; the gate now checks them too.
-- Both apply to signed-in non-admin sessions moving a team row out of the
-- unstarted state; rows already under way are never re-checked.
-- 3. submit_team_weekly_report_v1: an upgraded draft takes the server's week
--    dates too (mirrored into 20261229100000_team_weekly_report_submit_v1.sql).
--
-- Rollback: re-create team_stage_gate_trigger_v1 from
-- 20261229094318_team_journey_stages_v1_1_gate_submit.sql.
create or replace function public.team_stage_gate_trigger_v1()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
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
      where cm.team_id = new.team_id and cm.status = 'completed') < 8 then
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

revoke all on function public.team_stage_gate_trigger_v1() from public, anon, authenticated;

do $patch$
declare
  v_def text;
  v_old text := E'         set submission_data = v_data,\n             status = ''submitted'',\n             submitted_at = now(),\n             updated_at = now()\n';
  v_new text := E'         set submission_data = v_data,\n             status = ''submitted'',\n             week_start_date = v_week.week_start,\n             week_end_date = v_week.week_end,\n             week_number = v_week.week_number,\n             week_year = v_week.week_year,\n             submitted_at = now(),\n             updated_at = now()\n';
begin
  select replace(pg_get_functiondef(p.oid), E'\r\n', E'\n') into v_def
  from pg_proc p
  where p.pronamespace = 'public'::regnamespace
    and p.proname = 'submit_team_weekly_report_v1';
  if (length(v_def) - length(replace(v_def, v_old, ''))) / length(v_old) <> 1 then
    raise exception 'anchor not found exactly once';
  end if;
  execute replace(v_def, v_old, v_new);
end
$patch$;
