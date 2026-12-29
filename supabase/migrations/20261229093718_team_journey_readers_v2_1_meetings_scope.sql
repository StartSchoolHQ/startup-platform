-- get_team_achievement_dashboard_v2 is SECURITY DEFINER and returned every
-- team's meeting rows to any signed-in caller. RLS on client_meetings limits
-- them to the team and admins; the function now does the same and gives
-- everyone else the count only (the page needs it for the 8-meeting lock).
-- The guard is mirrored into 20261229093000_team_journey_readers_v2.sql.
--
-- Rollback: re-create the function from that file without the guard block.
do $patch$
declare
  v_def text;
  v_anchor text := E'  from client_meetings cm\n  left join users u on u.id = cm.responsible_user_id\n  where cm.team_id = p_team_id;\n';
  v_guard text := E'\n  -- Meeting details are for the team and admins only, as RLS on\n  -- client_meetings has it; everyone else gets the count.\n  if auth.uid() is not null\n     and not public.is_admin_v1()\n     and not exists (\n       select 1 from team_members tm\n       where tm.team_id = p_team_id\n         and tm.user_id = auth.uid()\n         and tm.left_at is null\n     ) then\n    v_meetings := ''[]''::jsonb;\n  end if;\n';
begin
  select pg_get_functiondef(p.oid) into v_def
  from pg_proc p
  where p.pronamespace = 'public'::regnamespace
    and p.proname = 'get_team_achievement_dashboard_v2';
  v_def := replace(v_def, E'\r\n', E'\n');
  if (length(v_def) - length(replace(v_def, v_anchor, ''))) / length(v_anchor) <> 1 then
    raise exception 'anchor not found exactly once';
  end if;
  execute replace(v_def, v_anchor, v_anchor || v_guard);
end
$patch$;
