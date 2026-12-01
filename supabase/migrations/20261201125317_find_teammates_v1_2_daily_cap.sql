-- Find teammates v1.2 (2026-12-01): at most 20 match runs per student per
-- day, so editing a card in a loop cannot run up model spend. Touches only
-- objects created by find_teammates_v1.
--
-- Rollback: re-create teammate_match_begin_v1 from
-- 20261201123918_find_teammates_v1.sql, then
--   alter table public.teammate_match_runs
--     drop column runs_today, drop column runs_day;

alter table public.teammate_match_runs
  add column runs_today integer not null default 0,
  add column runs_day date;

create or replace function public.teammate_match_begin_v1(p_user_id uuid)
returns jsonb
language plpgsql security definer
set search_path = public, pg_temp
as $$
declare
  v_run public.teammate_match_runs;
  v_version integer;
  v_daily_cap constant integer := 20;
begin
  perform pg_advisory_xact_lock(hashtext('teammate_match:' || p_user_id));

  if not public._find_teammates_open_v1(p_user_id) then
    return jsonb_build_object('status', 'closed');
  end if;

  select card_version into v_version
  from public.founder_profiles where user_id = p_user_id;
  if coalesce(v_version, 0) < 2 then
    return jsonb_build_object('status', 'card_not_ready');
  end if;

  select * into v_run from public.teammate_match_runs where user_id = p_user_id;
  if v_run.status = 'running'
     and v_run.started_at > now() - interval '2 minutes' then
    return jsonb_build_object('status', 'in_progress');
  end if;
  if v_run.status = 'done'
     and not public._teammate_run_stale_v1(p_user_id) then
    return jsonb_build_object('status', 'fresh');
  end if;
  -- Daily cap: keep serving what is stored until tomorrow.
  if v_run.runs_day = current_date and v_run.runs_today >= v_daily_cap then
    return jsonb_build_object('status', 'fresh');
  end if;

  insert into public.teammate_match_runs
    (user_id, status, started_at, error, runs_today, runs_day)
  values (p_user_id, 'running', now(), null, 1, current_date)
  on conflict (user_id) do update
    set status = 'running',
        started_at = now(),
        error = null,
        runs_today = case
          when public.teammate_match_runs.runs_day = current_date
            then public.teammate_match_runs.runs_today + 1
          else 1
        end,
        runs_day = current_date;

  return jsonb_build_object(
    'status', 'started',
    'signature', public._teammate_pool_signature_v1(p_user_id),
    'me', public._teammate_card_v1(p_user_id),
    'candidates', coalesce(
      (
        select jsonb_agg(
          jsonb_build_object('id', c.id) || public._teammate_card_v1(c.id)
          order by c.id
        )
        from public._teammate_candidate_ids_v1(p_user_id) as c(id)
      ),
      '[]'::jsonb
    )
  );
end
$$;
