-- Own-data reader guards v1 (2026-12-02). Found by probing prod as a student:
-- four SECURITY DEFINER readers took any user id, so a student could read a
-- classmate's solo task answers (get_user_individual_tasks returns
-- submission_data), team task list with review feedback, balances and rank.
--
-- Each function is patched in place from its live body with an asserted text
-- insert: a guard right after the top-level BEGIN. Signatures, return shapes
-- and grants are unchanged. A signed-in caller may ask for their own id;
-- admins (is_admin_v1) and the service role (no auth.uid()) may ask for
-- anyone. The app only ever passes the signed-in user's id.
--
-- Verbatim pre-change bodies (no EXECUTE for anon/authenticated):
--   get_user_individual_tasks_backup_v1, get_user_tasks_with_feedback_backup_v1,
--   get_dashboard_overview_v2_backup_v1, get_dashboard_action_items_backup_v2
--
-- Rollback, per function: pg_get_functiondef of the backup, rename it back to
-- the original name, re-apply, then drop the backup.

do $do$
declare
  fn record; v_def text; v_new text; v_bak text;
  guard constant text := E'\nBEGIN\n  -- Own data only: a signed-in caller may ask for their own id; admins and\n  -- the service role (no auth.uid()) may ask for anyone.\n  IF auth.uid() IS NOT NULL AND p_user_id IS DISTINCT FROM auth.uid()\n     AND NOT public.is_admin_v1() THEN\n    RAISE EXCEPTION ''own_data_only: you can only read your own data''\n      USING ERRCODE = ''42501'';\n  END IF;\n';
begin
  for fn in
    select p.oid, p.proname, b.bak
    from (values ('get_user_individual_tasks','get_user_individual_tasks_backup_v1'),
                 ('get_user_tasks_with_feedback','get_user_tasks_with_feedback_backup_v1'),
                 ('get_dashboard_overview_v2','get_dashboard_overview_v2_backup_v1'),
                 ('get_dashboard_action_items','get_dashboard_action_items_backup_v2')) b(name, bak)
    join pg_proc p on p.proname = b.name and p.pronamespace = 'public'::regnamespace
  loop
    if exists (select 1 from pg_proc where proname = fn.bak and pronamespace = 'public'::regnamespace) then
      raise exception 'backup % already exists', fn.bak;
    end if;
    v_def := pg_get_functiondef(fn.oid);
    if position('own_data_only' in v_def) > 0 then
      raise exception '% already guarded', fn.proname;
    end if;
    if (length(v_def) - length(replace(v_def, E'\nBEGIN\n', ''))) / length(E'\nBEGIN\n') <> 1 then
      raise exception '% does not have exactly one top-level BEGIN', fn.proname;
    end if;
    v_bak := replace(v_def, 'FUNCTION public.' || fn.proname || '(', 'FUNCTION public.' || fn.bak || '(');
    if v_bak = v_def then
      raise exception 'rename failed for %', fn.proname;
    end if;
    execute v_bak;
    execute format('revoke execute on function public.%I(uuid) from public, anon, authenticated', fn.bak);
    v_new := replace(v_def, E'\nBEGIN\n', guard);
    execute v_new;
  end loop;
end
$do$;
