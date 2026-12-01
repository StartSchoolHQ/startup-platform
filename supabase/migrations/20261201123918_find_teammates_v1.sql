-- Find teammates v1 (2026-12-01). Purely additive.
--
-- Rollback (revert the app code first):
--   drop function public.get_find_teammates_v1();
--   drop function public.teammate_match_begin_v1(uuid);
--   drop function public.teammate_match_finish_v1(uuid, text, jsonb, jsonb);
--   drop function public.teammate_match_fail_v1(uuid, text);
--   drop function public._teammate_run_stale_v1(uuid);
--   drop function public._teammate_pool_signature_v1(uuid);
--   drop function public._teammate_person_v1(uuid);
--   drop function public._teammate_card_v1(uuid);
--   drop function public._teammate_candidate_ids_v1(uuid);
--   drop function public._find_teammates_open_v1(uuid);
--   drop table public.teammate_matches;
--   drop table public.teammate_match_runs;
--   delete from public.platform_settings where key = 'matchmaking';
--   -- founder_profiles.hours_per_week / work_place / card_version can stay.

alter table public.founder_profiles
  add column hours_per_week text
    check (hours_per_week in ('under_10', '10_20', '20_40', '40_plus')),
  add column work_place text
    check (work_place in ('on_site', 'remote', 'hybrid')),
  add column card_version integer not null default 1;

insert into public.platform_settings (key, value, updated_at)
values (
  'matchmaking',
  '{"card_update_required": false, "model": "gpt-5.4-mini", "top_n": 5}'::jsonb,
  now()
)
on conflict (key) do nothing;

create table public.teammate_match_runs (
  user_id uuid primary key references public.users (id) on delete cascade,
  status text not null check (status in ('running', 'done', 'failed')),
  started_at timestamptz not null default now(),
  finished_at timestamptz,
  pool_signature text,
  error text,
  model text,
  prompt_version text,
  input_tokens integer,
  cached_tokens integer,
  output_tokens integer,
  cost_usd numeric
);

create table public.teammate_matches (
  user_id uuid not null references public.users (id) on delete cascade,
  candidate_id uuid not null references public.users (id) on delete cascade,
  rank integer not null,
  strength text not null check (strength in ('strong', 'good')),
  reason text not null,
  created_at timestamptz not null default now(),
  primary key (user_id, candidate_id)
);
create index teammate_matches_candidate_idx
  on public.teammate_matches (candidate_id);

alter table public.teammate_match_runs enable row level security;
alter table public.teammate_matches enable row level security;
revoke all on public.teammate_match_runs from anon, authenticated;
revoke all on public.teammate_matches from anon, authenticated;
grant all on public.teammate_match_runs to service_role;
grant all on public.teammate_matches to service_role;

-- The page is a Team Journey feature; admins may open it while it is off.
create function public._find_teammates_open_v1(p_user_id uuid)
returns boolean
language sql stable security definer
set search_path = public, pg_temp
as $$
  select public.journey_enabled_v1('team_journey')
      or exists (
        select 1 from public.users u
        where u.id = p_user_id and u.primary_role = 'admin'
      );
$$;

-- Who can be suggested to p_user_id: active students with a current card
-- and no open membership on an active team. Test accounts are only ever
-- shown to other test accounts.
create function public._teammate_candidate_ids_v1(p_user_id uuid)
returns setof uuid
language sql stable security definer
set search_path = public, pg_temp
as $$
  select u.id
  from public.users u
  join public.founder_profiles fp on fp.user_id = u.id
  where u.status = 'active'
    and u.primary_role = 'user'
    and u.id <> p_user_id
    and fp.card_version >= 2
    and (
      u.email not like 'test\_%@test.local'
      or exists (
        select 1 from public.users me
        where me.id = p_user_id and me.email like 'test\_%@test.local'
      )
    )
    and not exists (
      select 1
      from public.team_members tm
      join public.teams t on t.id = tm.team_id
      where tm.user_id = u.id
        and tm.left_at is null
        and t.status = 'active'
    );
$$;

-- The card as the model sees it: no name, no email.
create function public._teammate_card_v1(p_user_id uuid)
returns jsonb
language sql stable security definer
set search_path = public, pg_temp
as $$
  select jsonb_build_object(
    'background_lean', fp.background_lean,
    'background_reason', fp.background_reason,
    'bio_energizes', fp.bio_energizes,
    'bio_skills', fp.bio_skills,
    'bio_gaps', fp.bio_gaps,
    'hours_per_week', fp.hours_per_week,
    'work_place', fp.work_place
  )
  from public.founder_profiles fp
  where fp.user_id = p_user_id;
$$;

-- The card as another student sees it on the page.
create function public._teammate_person_v1(p_user_id uuid)
returns jsonb
language sql stable security definer
set search_path = public, pg_temp
as $$
  select jsonb_build_object(
    'id', u.id,
    'name', coalesce(nullif(btrim(u.name), ''), split_part(u.email, '@', 1)),
    'email', u.email,
    'avatar_url', u.avatar_url
  ) || public._teammate_card_v1(u.id)
  from public.users u
  where u.id = p_user_id;
$$;

create function public._teammate_pool_signature_v1(p_user_id uuid)
returns text
language sql stable security definer
set search_path = public, pg_temp
as $$
  select coalesce(
    md5(string_agg(
      fp.user_id::text || ':' || fp.updated_at::text, ','
      order by fp.user_id
    )),
    ''
  )
  from public.founder_profiles fp
  where fp.user_id in (select public._teammate_candidate_ids_v1(p_user_id));
$$;

-- True when stored matches should be recomputed: no run yet, the reader's
-- card changed after the run, or the pool changed and the run is over an
-- hour old. A running or failed run is never stale.
create function public._teammate_run_stale_v1(p_user_id uuid)
returns boolean
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  v_card public.founder_profiles;
  v_run public.teammate_match_runs;
begin
  select * into v_card from public.founder_profiles where user_id = p_user_id;
  if v_card.user_id is null or v_card.card_version < 2 then
    return false;
  end if;
  select * into v_run from public.teammate_match_runs where user_id = p_user_id;
  if v_run.user_id is null then
    return true;
  end if;
  if v_run.status <> 'done' then
    return false;
  end if;
  return v_card.updated_at > v_run.started_at
      or (
        v_run.pool_signature is distinct from
          public._teammate_pool_signature_v1(p_user_id)
        and v_run.finished_at < now() - interval '1 hour'
      );
end
$$;

create function public.get_find_teammates_v1()
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  v_uid uuid := auth.uid();
  v_run public.teammate_match_runs;
  v_status text;
  v_ready boolean;
  v_on_team boolean;
  v_matches jsonb;
  v_people jsonb;
begin
  if v_uid is null or not public._find_teammates_open_v1(v_uid) then
    raise exception 'find_teammates_closed: Find teammates is not open yet'
      using errcode = '42501';
  end if;

  select coalesce(fp.card_version >= 2, false) into v_ready
  from public.founder_profiles fp where fp.user_id = v_uid;
  v_ready := coalesce(v_ready, false);

  v_on_team := exists (
    select 1
    from public.team_members tm
    join public.teams t on t.id = tm.team_id
    where tm.user_id = v_uid and tm.left_at is null and t.status = 'active'
  );

  select * into v_run from public.teammate_match_runs where user_id = v_uid;
  v_status := coalesce(v_run.status, 'none');
  -- A run that never reported back (the function was killed) reads as failed.
  if v_status = 'running'
     and v_run.started_at < now() - interval '2 minutes' then
    v_status := 'failed';
  end if;

  select coalesce(
    jsonb_agg(
      jsonb_build_object(
        'rank', m.rank,
        'strength', m.strength,
        'reason', m.reason,
        'person', public._teammate_person_v1(m.candidate_id)
      )
      order by m.rank
    ),
    '[]'::jsonb
  ) into v_matches
  from public.teammate_matches m
  where m.user_id = v_uid
    and m.candidate_id in (select public._teammate_candidate_ids_v1(v_uid));

  select coalesce(
    jsonb_agg(p.person order by lower(p.person ->> 'name')),
    '[]'::jsonb
  ) into v_people
  from (
    select public._teammate_person_v1(c.id) as person
    from public._teammate_candidate_ids_v1(v_uid) as c(id)
    where not exists (
      select 1 from public.teammate_matches m
      where m.user_id = v_uid and m.candidate_id = c.id
    )
  ) p;

  return jsonb_build_object(
    'me', jsonb_build_object('card_ready', v_ready, 'on_team', v_on_team),
    'run', jsonb_build_object(
      'status', v_status,
      'finished_at', v_run.finished_at,
      'stale', public._teammate_run_stale_v1(v_uid)
    ),
    'matches', v_matches,
    'people', v_people
  );
end
$$;

create function public.teammate_match_begin_v1(p_user_id uuid)
returns jsonb
language plpgsql security definer
set search_path = public, pg_temp
as $$
declare
  v_run public.teammate_match_runs;
  v_version integer;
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

  insert into public.teammate_match_runs (user_id, status, started_at, error)
  values (p_user_id, 'running', now(), null)
  on conflict (user_id) do update
    set status = 'running', started_at = now(), error = null;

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

create function public.teammate_match_finish_v1(
  p_user_id uuid,
  p_signature text,
  p_matches jsonb,
  p_meta jsonb
)
returns void
language plpgsql security definer
set search_path = public, pg_temp
as $$
begin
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

create function public.teammate_match_fail_v1(p_user_id uuid, p_error text)
returns void
language sql security definer
set search_path = public, pg_temp
as $$
  update public.teammate_match_runs
  set status = 'failed', finished_at = now(), error = left(p_error, 500)
  where user_id = p_user_id;
$$;

revoke all on function
  public._find_teammates_open_v1(uuid),
  public._teammate_candidate_ids_v1(uuid),
  public._teammate_card_v1(uuid),
  public._teammate_person_v1(uuid),
  public._teammate_pool_signature_v1(uuid),
  public._teammate_run_stale_v1(uuid),
  public.get_find_teammates_v1(),
  public.teammate_match_begin_v1(uuid),
  public.teammate_match_finish_v1(uuid, text, jsonb, jsonb),
  public.teammate_match_fail_v1(uuid, text)
from public, anon, authenticated;

grant execute on function
  public._find_teammates_open_v1(uuid),
  public._teammate_candidate_ids_v1(uuid),
  public._teammate_card_v1(uuid),
  public._teammate_person_v1(uuid),
  public._teammate_pool_signature_v1(uuid),
  public._teammate_run_stale_v1(uuid),
  public.get_find_teammates_v1(),
  public.teammate_match_begin_v1(uuid),
  public.teammate_match_finish_v1(uuid, text, jsonb, jsonb),
  public.teammate_match_fail_v1(uuid, text)
to service_role;

grant execute on function public.get_find_teammates_v1() to authenticated;
