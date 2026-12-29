-- Team Journey: a member who leaves or is removed gives their open team
-- tasks back (2026-12-29). Before this the tasks stayed assigned to someone
-- no longer on the team; with the assignment rule of
-- 20261229130000 only the founder or a leader could then pick them up.
--
-- New (additive): team_members_release_tasks_v1() + trg_team_members_release_tasks
--   not_started / in_progress / cancelled rows -> unassigned, back to not_started
--   rejected / revision_required rows          -> unassigned, status kept (the feedback stays readable)
--   pending_review / approved rows             -> untouched
-- One data statement applies the same rule to rows already stranded on
-- active teams.
--
-- Rollback:
--   drop trigger trg_team_members_release_tasks on public.team_members;
--   drop function public.team_members_release_tasks_v1();

create or replace function public.team_members_release_tasks_v1()
returns trigger
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
begin
  if old.left_at is null and new.left_at is not null then
    update task_progress
       set assigned_to_user_id = null,
           assigned_at = null,
           status = case
             when status in ('in_progress', 'cancelled') then 'not_started'::task_status_type
             else status
           end,
           started_at = case
             when status in ('in_progress', 'cancelled') then null
             else started_at
           end,
           updated_at = now()
     where team_id = new.team_id
       and context = 'team'
       and assigned_to_user_id = new.user_id
       and status in ('not_started', 'in_progress', 'cancelled',
                      'rejected', 'revision_required');
  end if;
  return new;
end
$function$;

revoke all on function public.team_members_release_tasks_v1() from public, anon, authenticated;

drop trigger if exists trg_team_members_release_tasks on public.team_members;
create trigger trg_team_members_release_tasks
  after update of left_at on public.team_members
  for each row execute function public.team_members_release_tasks_v1();

-- Rows already stranded on active teams.
update task_progress tp
   set assigned_to_user_id = null,
       assigned_at = null,
       status = case
         when tp.status in ('in_progress', 'cancelled') then 'not_started'::task_status_type
         else tp.status
       end,
       started_at = case
         when tp.status in ('in_progress', 'cancelled') then null
         else tp.started_at
       end,
       updated_at = now()
  from teams t
 where t.id = tp.team_id
   and t.status = 'active'
   and tp.context = 'team'
   and tp.assigned_to_user_id is not null
   and tp.status in ('not_started', 'in_progress', 'cancelled',
                     'rejected', 'revision_required')
   and not exists (
     select 1 from team_members tm
     where tm.team_id = tp.team_id
       and tm.user_id = tp.assigned_to_user_id
       and tm.left_at is null
   );
