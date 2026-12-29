-- The stage gate only looked at moves to in_progress. A team member could
-- move an untouched row of a locked stage straight to pending_review with a
-- direct update (RLS and the direct-write guard both allow that status) and
-- get it peer-reviewed. The gate now covers every move out of the unstarted
-- state. A row that is already under way is never re-checked, so raising the
-- unlock percentage later cannot strand work in progress.
--
-- Rollback: re-create the function from 20261229092406_team_journey_stages_v1.sql.
create or replace function public.team_stage_gate_trigger_v1()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $function$
declare
  v_achievement uuid;
  v_stage text;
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

  select t.achievement_id, a.name
    into v_achievement, v_stage
  from tasks t
  left join achievements a on a.id = t.achievement_id
  where t.id = new.task_id;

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
