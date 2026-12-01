-- Find teammates v1.3: admins may appear as candidates while a test flag is on.
--
-- For testing the page before students have new-format cards. Off unless the
-- settings row `matchmaking_test` holds {"include_admins": true}. Every other
-- candidate rule is unchanged (active, version 2 card, no open membership on
-- an active team, not the reader, test accounts only for test accounts).
--
-- Turn off:  update public.platform_settings
--              set value = '{"include_admins": false}'::jsonb
--            where key = 'matchmaking_test';
-- Rollback:  delete from public.platform_settings where key = 'matchmaking_test';
--            (the function then behaves exactly as v1; to restore the v1 text,
--             re-apply _teammate_candidate_ids_v1 from 20261201123918_find_teammates_v1.sql)

insert into public.platform_settings (key, value)
values ('matchmaking_test', '{"include_admins": true}'::jsonb)
on conflict (key) do update set value = excluded.value;

create or replace function public._teammate_candidate_ids_v1(p_user_id uuid)
 returns setof uuid
 language sql
 stable security definer
 set search_path to 'public', 'pg_temp'
as $function$
  select u.id
  from public.users u
  join public.founder_profiles fp on fp.user_id = u.id
  where u.status = 'active'
    and (
      u.primary_role = 'user'
      or (
        u.primary_role = 'admin'
        and coalesce(
          (
            select (ps.value ->> 'include_admins') = 'true'
            from public.platform_settings ps
            where ps.key = 'matchmaking_test'
          ),
          false
        )
      )
    )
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
$function$;
