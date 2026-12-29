-- Team weekly report: submit through an RPC (2026-12-29). Additive.
--
-- The team form wrote weekly_reports directly, with the week sent by the
-- browser, so a member could file a "submitted" row for any past week and
-- dodge a strike. The solo report already goes through an RPC that picks the
-- week on the server; this is the same for teams. The week is the shared
-- Riga week (Monday 12:00 cutoff), the caller must be an active member of an
-- active team, and one submitted report per member, team and week is
-- enforced by a unique index. A draft of the same week is upgraded in place.
--
-- The direct write policies are dropped in the next migration, once the app
-- calls this function.
--
-- Rollback (revert the app code first):
--   drop function public.submit_team_weekly_report_v1(uuid, jsonb);
--   drop index public.uq_weekly_reports_team_submitted_week;

create unique index uq_weekly_reports_team_submitted_week
  on public.weekly_reports (user_id, team_id, week_year, week_number)
  where context = 'team' and status = 'submitted';

create function public.submit_team_weekly_report_v1(
  p_team_id uuid,
  p_submission_data jsonb
)
returns jsonb
language plpgsql
security definer
set search_path = public, pg_temp
as $function$
declare
  v_uid uuid := auth.uid();
  v_week record;
  v_data jsonb;
  v_existing_id uuid;
  v_existing_status text;
  v_id uuid;
begin
  if v_uid is null then
    raise exception 'Not authenticated' using errcode = '28000';
  end if;
  if not (public.journey_enabled_v1('team_journey') or public.is_admin_v1()) then
    raise exception 'TEAM_JOURNEY_DISABLED';
  end if;
  if not exists (
    select 1
    from team_members tm
    join teams t on t.id = tm.team_id
    where tm.team_id = p_team_id
      and tm.user_id = v_uid
      and tm.left_at is null
      and t.status = 'active'
  ) then
    raise exception 'NOT_TEAM_MEMBER' using errcode = '42501';
  end if;
  if p_submission_data is null
     or jsonb_typeof(p_submission_data) <> 'object' then
    raise exception 'Submission must be a JSON object';
  end if;
  if jsonb_typeof(p_submission_data->'commitments') is distinct from 'array'
     or not exists (
       select 1
       from jsonb_array_elements(p_submission_data->'commitments') c
       where length(btrim(coalesce(c->>'text', ''))) >= 5
     ) then
    raise exception 'At least one commitment is required';
  end if;

  -- The server picks the week: the shared Riga week, Monday 12:00 cutoff.
  select * into v_week from public.get_riga_week_boundaries(now());

  v_data := p_submission_data || jsonb_build_object('submittedAt', now());

  select id, status into v_existing_id, v_existing_status
  from public.weekly_reports
  where user_id = v_uid
    and team_id = p_team_id
    and context = 'team'
    and week_year = v_week.week_year
    and week_number = v_week.week_number
  order by (status = 'submitted') desc, created_at desc
  limit 1;

  if v_existing_status = 'submitted' then
    raise exception 'ALREADY_SUBMITTED';
  end if;

  begin
    if v_existing_id is not null then
      update public.weekly_reports
         set submission_data = v_data,
             status = 'submitted',
             week_start_date = v_week.week_start,
             week_end_date = v_week.week_end,
             week_number = v_week.week_number,
             week_year = v_week.week_year,
             submitted_at = now(),
             updated_at = now()
       where id = v_existing_id
       returning id into v_id;
    else
      insert into public.weekly_reports (
        user_id, team_id, context, week_start_date, week_end_date,
        week_number, week_year, submission_data, status, submitted_at
      ) values (
        v_uid, p_team_id, 'team', v_week.week_start, v_week.week_end,
        v_week.week_number, v_week.week_year, v_data, 'submitted', now()
      )
      returning id into v_id;
    end if;
  exception when unique_violation then
    raise exception 'ALREADY_SUBMITTED';
  end;

  return jsonb_build_object(
    'report_id', v_id,
    'status', 'submitted',
    'week_number', v_week.week_number,
    'week_year', v_week.week_year,
    'week_start', v_week.week_start,
    'week_end', v_week.week_end
  );
end;
$function$;

revoke all on function public.submit_team_weekly_report_v1(uuid, jsonb) from public, anon;
grant execute on function public.submit_team_weekly_report_v1(uuid, jsonb) to authenticated, service_role;
