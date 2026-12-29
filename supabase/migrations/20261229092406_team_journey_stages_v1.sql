-- Team Journey stages v1 (2026-12-29). Additive, except one flag on the
-- existing "Recurring Tasks" team achievement.
--
-- A stage is a team achievement with a stage number. A team may start tasks of
-- stage N+1 once, in stage N, every mandatory task is approved AND the share
-- of approved tasks reaches `platform_settings.team_journey_stages
-- .unlock_percent` (75). Recurring tasks sit in the always-open "Recurring
-- Tasks" achievement and never count. The stage prize (xp_reward /
-- points_reward, 0 for now) is paid by the existing approval trigger when
-- every one-off task of the stage is approved.
--
-- Rollback:
--   drop trigger trg_team_stage_gate on public.task_progress;
--   drop function public.team_stage_gate_trigger_v1();
--   drop function public.team_stage_unlocked_v1(uuid, uuid);
--   remove the platform_settings row with key 'team_journey_stages';
--   update public.achievements set always_unlocked = false, sort_order = 4
--     where context = 'team' and name = 'Recurring Tasks';
--   remove the achievements rows with context 'team' and a stage_number
--     (only while no task points at them);
--   drop index public.uq_achievements_team_stage;
--   alter table public.achievements drop column stage_number;
--   alter table public.tasks drop column is_mandatory;

alter table public.tasks
  add column is_mandatory boolean not null default false;

alter table public.achievements
  add column stage_number integer check (stage_number between 1 and 20);

create unique index uq_achievements_team_stage
  on public.achievements (stage_number)
  where context = 'team' and active and stage_number is not null;

insert into public.achievements
  (name, description, icon, sort_order, active, xp_reward, points_reward,
   color_theme, context, always_unlocked, stage_number)
values
  ('Idea Validation',
   'Prove with outside evidence that the problem is real.',
   'lightbulb', 21, true, 0, 0, 'amber', 'team', false, 1),
  ('Solution Validation',
   'Prove real users tried your prototype and want your solution.',
   'flask-conical', 22, true, 0, 0, 'cyan', 'team', false, 2),
  ('MVP Development',
   'Prove the smallest version of your product is live and used by real people.',
   'blocks', 23, true, 0, 0, 'indigo', 'team', false, 3),
  ('Go-to-Market',
   'Prove you reached customers through chosen channels and have 20 real active users.',
   'megaphone', 24, true, 0, 0, 'emerald', 'team', false, 4),
  ('Growth',
   'Prove customers pay and you can improve growth with measured results.',
   'presentation', 25, true, 0, 0, 'rose', 'team', false, 5);

update public.achievements
set always_unlocked = true, sort_order = 26
where context = 'team' and name = 'Recurring Tasks' and active;

insert into public.platform_settings (key, value, updated_at)
values ('team_journey_stages', '{"unlock_percent": 75}'::jsonb, now())
on conflict (key) do nothing;

create function public.team_stage_unlocked_v1(p_team_id uuid, p_achievement_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $function$
  with a as (
    select id, stage_number, always_unlocked, context
    from achievements
    where id = p_achievement_id
  ),
  pct as (
    select least(100, greatest(0, coalesce((
      select case when value->>'unlock_percent' ~ '^\d+(\.\d+)?$'
                  then (value->>'unlock_percent')::numeric end
      from platform_settings
      where key = 'team_journey_stages'
    ), 75))) as p
  ),
  prev as (
    select p.id
    from achievements p, a
    where p.context = 'team'
      and p.active = true
      and p.stage_number = a.stage_number - 1
  ),
  stats as (
    select count(*) as total,
           count(*) filter (where s.approved) as approved,
           count(*) filter (where s.is_mandatory) as mandatory_total,
           count(*) filter (where s.is_mandatory and s.approved) as mandatory_approved
    from (
      select t.id, t.is_mandatory,
             exists (
               select 1 from task_progress tp
               where tp.task_id = t.id
                 and tp.team_id = p_team_id
                 and tp.context = 'team'
                 and tp.status = 'approved'
             ) as approved
      from prev
      join tasks t
        on t.achievement_id = prev.id
       and t.is_active = true
       and t.activity_type = 'team'
       and coalesce(t.is_recurring, false) = false
    ) s
  )
  select case
    when not exists (select 1 from a)               then true
    when (select context::text from a) <> 'team'    then true
    when (select always_unlocked from a)            then true
    when (select stage_number from a) is null       then true
    when not exists (select 1 from prev)            then true
    when (select total from stats) = 0              then true
    else (select s.mandatory_approved = s.mandatory_total
                 and s.approved * 100 >= s.total * (select p from pct)
          from stats s)
  end;
$function$;

revoke all on function public.team_stage_unlocked_v1(uuid, uuid) from public, anon;
grant execute on function public.team_stage_unlocked_v1(uuid, uuid) to authenticated, service_role;

create function public.team_stage_gate_trigger_v1()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $function$
declare
  v_achievement uuid;
  v_stage text;
begin
  if new.context::text <> 'team' or new.status::text <> 'in_progress'
     or new.team_id is null then
    return new;
  end if;
  if tg_op = 'UPDATE' and old.status::text = 'in_progress' then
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

create trigger trg_team_stage_gate
  before insert or update of status on public.task_progress
  for each row execute function public.team_stage_gate_trigger_v1();
