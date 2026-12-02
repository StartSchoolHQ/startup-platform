-- Find teammates v1.4 (2026-12-02): two run-state fixes. Touches only
-- functions created by find_teammates_v1 / v1_2; signatures, grants and
-- return shapes are unchanged.
--
-- 1. teammate_match_begin_v1 answers 'capped' (was 'fresh') when the daily
--    cap stops a run, so the page can say so instead of a retry that does
--    nothing after a failed run.
-- 2. teammate_match_finish_v1 and teammate_match_fail_v1 only act on a run
--    that is still 'running'; a late answer no longer overwrites a run that
--    already finished or failed.
--
-- Rollback: re-create teammate_match_begin_v1 from
-- 20261201125317_find_teammates_v1_2_daily_cap.sql and
-- teammate_match_finish_v1 / teammate_match_fail_v1 from
-- 20261201123918_find_teammates_v1.sql (all three are create or replace),
-- after reverting the app code.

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
    return jsonb_build_object('status', 'capped');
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

create or replace function public.teammate_match_finish_v1(
  p_user_id uuid, p_signature text, p_matches jsonb, p_meta jsonb
)
returns void
language plpgsql security definer
set search_path = public, pg_temp
as $$
begin
  -- Only the run that is still open may store an answer.
  perform 1 from public.teammate_match_runs
  where user_id = p_user_id and status = 'running'
  for update;
  if not found then
    return;
  end if;

  delete from public.teammate_matches where user_id = p_user_id;

  insert into public.teammate_matches
    (user_id, candidate_id, rank, strength, reason)
  select p_user_id, m.candidate_id, m.rank, m.strength, m.reason
  from jsonb_to_recordset(coalesce(p_matches, '[]'::jsonb)) as m(
    candidate_id uuid, rank integer, strength text, reason text
  )
  where m.candidate_id <> p_user_id
    and exists (select 1 from public.users u where u.id = m.candidate_id);

  update public.teammate_match_runs
  set status = 'done',
      finished_at = now(),
      pool_signature = p_signature,
      error = null,
      model = p_meta ->> 'model',
      prompt_version = p_meta ->> 'prompt_version',
      input_tokens = (p_meta ->> 'input_tokens')::integer,
      cached_tokens = (p_meta ->> 'cached_tokens')::integer,
      output_tokens = (p_meta ->> 'output_tokens')::integer,
      cost_usd = (p_meta ->> 'cost_usd')::numeric
  where user_id = p_user_id;
end
$$;

create or replace function public.teammate_match_fail_v1(
  p_user_id uuid, p_error text
)
returns void
language sql security definer
set search_path = public, pg_temp
as $$
  update public.teammate_match_runs
  set status = 'failed', finished_at = now(), error = left(p_error, 500)
  where user_id = p_user_id and status = 'running';
$$;
