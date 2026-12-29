-- Team Journey: retire the Batch 2 task list (2026-12-29). No rows deleted.
--
-- The 137 team tasks and the 6 category achievements of the previous list are
-- switched off so the new stage-based list can replace them. Their progress
-- rows, submissions, peer reviews and ledger rows stay as they are.
--
-- `tasks.retired_at` records when a task left the live list. Diplomas of a
-- closed batch must keep counting the tasks that were live when that batch
-- closed, so `get_diploma_data_v2` picks the task set by that moment instead
-- of by `is_active`. v1 is left untouched.
--
-- Rollback (point src/lib/diplomas/data.ts back at get_diploma_data first):
--   update public.tasks t set is_active = true, retired_at = null
--     from public.team_tasks_retire_backup_20261229 b
--     where b.tbl = 'tasks' and b.id = t.id;
--   update public.achievements a set active = true
--     from public.team_tasks_retire_backup_20261229 b
--     where b.tbl = 'achievements' and b.id = a.id;
--   drop function public.get_diploma_data_v2(uuid);
--   drop table public.team_tasks_retire_backup_20261229;
--   alter table public.tasks drop column retired_at;

alter table public.tasks add column retired_at timestamptz;

create table public.team_tasks_retire_backup_20261229 (
  tbl text not null,
  id uuid not null,
  primary key (tbl, id)
);
alter table public.team_tasks_retire_backup_20261229 enable row level security;
revoke all on public.team_tasks_retire_backup_20261229 from anon, authenticated;

insert into public.team_tasks_retire_backup_20261229 (tbl, id)
select 'tasks', t.id
from public.tasks t
where t.activity_type = 'team' and t.is_active;

-- "Recurring Tasks" stays: the new list reuses it.
insert into public.team_tasks_retire_backup_20261229 (tbl, id)
select 'achievements', a.id
from public.achievements a
where a.context = 'team' and a.active and a.name <> 'Recurring Tasks';

update public.tasks t
set is_active = false, retired_at = now()
from public.team_tasks_retire_backup_20261229 b
where b.tbl = 'tasks' and b.id = t.id;

update public.achievements a
set active = false
from public.team_tasks_retire_backup_20261229 b
where b.tbl = 'achievements' and b.id = a.id;

-- Same payload as get_diploma_data. Only the task set differs: the tasks that
-- were live at the student's batch close (or now, for an open batch or a
-- student without a batch).
create function public.get_diploma_data_v2(p_user_id uuid)
returns jsonb
language plpgsql
security definer
set search_path = public, pg_temp
as $function$
declare
  v_team_id uuid;
  v_closed_at timestamptz;
  v_result jsonb;
begin
  select tm.team_id into v_team_id
  from team_members tm
  where tm.user_id = p_user_id and tm.left_at is null
  order by tm.joined_at desc
  limit 1;

  select b.closed_at into v_closed_at
  from users u
  join diploma_batches b on b.id = u.batch_id
  where u.id = p_user_id;

  with completed as (
    select distinct tp.task_id
    from task_progress tp
    where tp.status in ('completed', 'approved')
      and (
        (v_team_id is not null and tp.team_id = v_team_id)
        or tp.user_id = p_user_id
      )
  ),
  per_category as (
    select
      t.category::text as category,
      coalesce(sum(t.estimated_hours) filter (
        where c.task_id is not null
          and coalesce(t.metadata->>'diploma_hours_excluded', '') <> 'true'
      ), 0) as hours,
      round(
        100.0 * count(*) filter (where c.task_id is not null)
        / nullif(count(*), 0)
      ) as percent
    from tasks t
    left join completed c on c.task_id = t.id
    where t.category is not null
      and t.category::text <> 'repeatable-tasks'
      and case
        when v_closed_at is null then t.is_active = true
        else t.created_at <= v_closed_at
          and (
            (t.retired_at is null and t.is_active = true)
            or t.retired_at > v_closed_at
          )
      end
    group by t.category::text
  )
  select jsonb_build_object(
    'student', jsonb_build_object(
      'name', u.name,
      'personal_code', u.personal_code,
      'qwasar_username', u.qwasar_username
    ),
    'startup_name', (select tm2.name from teams tm2 where tm2.id = v_team_id),
    'startup_modules', coalesce(
      (select jsonb_agg(jsonb_build_object(
         'category', pc.category,
         'hours', pc.hours,
         'percent', pc.percent
       ) order by pc.category)
       from per_category pc), '[]'::jsonb),
    'tech_modules', coalesce(
      (select jsonb_agg(jsonb_build_object(
         'track', qp.track,
         'display_name', coalesce(qt.display_name, qp.track),
         'weeks', qt.weeks,
         'description', qt.description,
         'percent', qp.percent
       ) order by coalesce(qt.sort_order, 999))
       from qwasar_progress qp
       left join qwasar_tracks qt on qt.csv_column = qp.track
       where u.qwasar_username is not null
         and qp.qwasar_login = u.qwasar_username), '[]'::jsonb)
  )
  into v_result
  from users u
  where u.id = p_user_id;

  if v_result is null then
    raise exception 'user % not found', p_user_id;
  end if;
  return v_result;
end;
$function$;

revoke all on function public.get_diploma_data_v2(uuid) from public, anon, authenticated;
grant execute on function public.get_diploma_data_v2(uuid) to service_role;
