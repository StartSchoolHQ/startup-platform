-- A client meeting removed from the team page is soft-deleted (deleted_at)
-- and keeps status 'completed', so it still counted towards the 8 meetings
-- that open a team's tasks, both in the gate trigger and in the page's count.
-- Patched in place from the live bodies with asserted text replaces.
--
-- Rollback: re-create team_stage_gate_trigger_v1 from
-- 20261229100513_team_journey_gate_v1_2_retired_and_meetings.sql and
-- get_team_achievement_dashboard_v2 from 20261229093000_team_journey_readers_v2.sql.
do $patch$
declare
  v_def text;
  v_old text;
  v_new text;
begin
  -- gate trigger
  select replace(pg_get_functiondef(p.oid), E'\r\n', E'\n') into v_def
  from pg_proc p where p.pronamespace = 'public'::regnamespace and p.proname = 'team_stage_gate_trigger_v1';
  v_old := E'      where cm.team_id = new.team_id and cm.status = ''completed'') < 8 then';
  v_new := E'      where cm.team_id = new.team_id and cm.status = ''completed''\n        and cm.deleted_at is null) < 8 then';
  if (length(v_def) - length(replace(v_def, v_old, ''))) / length(v_old) <> 1 then
    raise exception 'gate anchor not found exactly once';
  end if;
  execute replace(v_def, v_old, v_new);

  -- dashboard reader: count and list
  select replace(pg_get_functiondef(p.oid), E'\r\n', E'\n') into v_def
  from pg_proc p where p.pronamespace = 'public'::regnamespace and p.proname = 'get_team_achievement_dashboard_v2';
  v_old := E'  where cm.team_id = p_team_id;\n';
  v_new := E'  where cm.team_id = p_team_id\n    and cm.deleted_at is null;\n';
  if (length(v_def) - length(replace(v_def, v_old, ''))) / length(v_old) <> 1 then
    raise exception 'dashboard anchor not found exactly once';
  end if;
  execute replace(v_def, v_old, v_new);
end
$patch$;
