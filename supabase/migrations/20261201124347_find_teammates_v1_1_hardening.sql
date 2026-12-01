-- Find teammates v1.1 (2026-12-01): two hardening changes from the security
-- review of v1. Touches only objects v1 created today.
--
-- Rollback:
--   alter table public.founder_profiles
--     drop constraint founder_profiles_v2_complete;
--   re-create _find_teammates_open_v1 from 20261201123918_find_teammates_v1.sql

-- card_version is written by the browser (owner-write RLS), so it must not
-- be able to claim the new format without the two new answers.
alter table public.founder_profiles
  add constraint founder_profiles_v2_complete
  check (
    card_version < 2
    or (hours_per_week is not null and work_place is not null)
  );

-- Only an active account can open the page or start a match run.
create or replace function public._find_teammates_open_v1(p_user_id uuid)
returns boolean
language sql stable security definer
set search_path = public, pg_temp
as $$
  select exists (
    select 1 from public.users u
    where u.id = p_user_id
      and u.status = 'active'
      and (
        u.primary_role = 'admin'
        or public.journey_enabled_v1('team_journey')
      )
  );
$$;
