-- Solo review criteria hidden from students (2026-12-02).
--
-- `tasks` is readable in full by every signed-in user, so the AI reviewer's
-- checklist (peer_review_criteria) and review_instructions of the solo tasks
-- could be read and written to. They now live in task_review_secrets (admins
-- read, nobody but definer code and the service role writes). Team tasks are
-- untouched: peer reviewers need those criteria.
--
-- 1. task_review_secrets: one row per individual task.
-- 2. submit_individual_task_v1 patched in place from its live body with an
--    asserted text insert: right after it loads the task it overlays the
--    criteria and instructions from task_review_secrets. Verbatim pre-change
--    body in submit_individual_task_v1_backup_v2 (no EXECUTE for
--    anon/authenticated).
-- 3. Trigger trg_tasks_divert_solo_review (definer fn
--    tasks_divert_solo_review_v1): whenever an individual task is saved with
--    non-empty criteria or instructions, they are moved to
--    task_review_secrets and blanked on the row, so admin edit / import keep
--    writing to `tasks` as before. An empty value never overwrites a stored
--    one (criteria cannot be cleared through `tasks`; update
--    task_review_secrets directly for that).
-- 4. The 61 existing individual tasks moved; previous values in
--    solo_review_criteria_backup_20261202 (RLS on, no anon/authenticated
--    grants).
--
-- Rollback (in this order):
--   drop trigger trg_tasks_divert_solo_review on public.tasks;
--   update public.tasks t set peer_review_criteria = s.peer_review_criteria,
--     review_instructions = s.review_instructions
--     from public.task_review_secrets s where s.task_id = t.id;
--   restore submit_individual_task_v1 from submit_individual_task_v1_backup_v2
--     (pg_get_functiondef, rename, re-apply), drop the backup;
--   drop function public.tasks_divert_solo_review_v1();
--   drop table public.task_review_secrets;
--   revert the app code (admin edit loader, replay / calibrate scripts).

create table public.task_review_secrets (
  task_id uuid primary key references public.tasks(id) on delete cascade,
  peer_review_criteria jsonb not null default '[]'::jsonb,
  review_instructions text,
  updated_at timestamptz not null default now()
);
alter table public.task_review_secrets enable row level security;
revoke all on public.task_review_secrets from anon, authenticated;
grant select on public.task_review_secrets to authenticated;
create policy task_review_secrets_admin_select on public.task_review_secrets
  for select to authenticated using (public.is_admin_v1());

do $do$
declare
  v_def text; v_new text; v_bak text;
  anchor constant text := E'  select * into t from tasks where id = tp.task_id;\n';
begin
  v_def := pg_get_functiondef('public.submit_individual_task_v1(uuid,jsonb)'::regprocedure);
  if (length(v_def) - length(replace(v_def, anchor, ''))) / length(anchor) <> 1 then
    raise exception 'submit_individual_task_v1: anchor not found exactly once';
  end if;
  if exists (select 1 from pg_proc where proname = 'submit_individual_task_v1_backup_v2') then
    raise exception 'submit_individual_task_v1_backup_v2 already exists';
  end if;
  v_bak := replace(v_def, 'FUNCTION public.submit_individual_task_v1(', 'FUNCTION public.submit_individual_task_v1_backup_v2(');
  execute v_bak;
  v_new := replace(v_def, anchor, anchor ||
    E'  -- Solo review criteria and instructions live in task_review_secrets, out of\n' ||
    E'  -- students'' reach; the tasks columns are blank for individual tasks.\n' ||
    E'  select coalesce(nullif(s.peer_review_criteria, ''[]''::jsonb), t.peer_review_criteria),\n' ||
    E'         coalesce(s.review_instructions, t.review_instructions)\n' ||
    E'    into t.peer_review_criteria, t.review_instructions\n' ||
    E'    from (select 1) one\n' ||
    E'    left join task_review_secrets s on s.task_id = tp.task_id;\n');
  execute v_new;
end
$do$;

revoke execute on function public.submit_individual_task_v1_backup_v2(uuid, jsonb)
  from public, anon, authenticated;

create function public.tasks_divert_solo_review_v1()
returns trigger
language plpgsql security definer
set search_path = public, pg_temp
as $$
declare
  v_has_criteria boolean := new.peer_review_criteria is not null
    and new.peer_review_criteria not in ('[]'::jsonb, 'null'::jsonb);
  v_instructions text := nullif(btrim(coalesce(new.review_instructions, '')), '');
begin
  if new.activity_type = 'individual' and (v_has_criteria or v_instructions is not null) then
    insert into public.task_review_secrets (task_id, peer_review_criteria, review_instructions)
    values (
      new.id,
      case when v_has_criteria then new.peer_review_criteria else '[]'::jsonb end,
      v_instructions
    )
    on conflict (task_id) do update set
      peer_review_criteria = case
        when v_has_criteria then excluded.peer_review_criteria
        else public.task_review_secrets.peer_review_criteria
      end,
      review_instructions = coalesce(
        excluded.review_instructions,
        public.task_review_secrets.review_instructions
      ),
      updated_at = now();
    update public.tasks
      set peer_review_criteria = '[]'::jsonb, review_instructions = null
      where id = new.id;
  end if;
  return null;
end
$$;

revoke execute on function public.tasks_divert_solo_review_v1()
  from public, anon, authenticated;

create trigger trg_tasks_divert_solo_review
  after insert or update of peer_review_criteria, review_instructions, activity_type
  on public.tasks
  for each row execute function public.tasks_divert_solo_review_v1();

create table public.solo_review_criteria_backup_20261202 as
  select id, template_code, peer_review_criteria, review_instructions, updated_at
  from public.tasks
  where activity_type = 'individual';
alter table public.solo_review_criteria_backup_20261202 enable row level security;
revoke all on public.solo_review_criteria_backup_20261202 from anon, authenticated;

insert into public.task_review_secrets (task_id, peer_review_criteria, review_instructions)
  select id,
         coalesce(peer_review_criteria, '[]'::jsonb),
         nullif(btrim(coalesce(review_instructions, '')), '')
  from public.tasks
  where activity_type = 'individual';

update public.tasks
  set peer_review_criteria = '[]'::jsonb, review_instructions = null
  where activity_type = 'individual';
