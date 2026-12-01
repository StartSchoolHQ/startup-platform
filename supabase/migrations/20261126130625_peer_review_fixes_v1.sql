-- Peer review fixes before the Team Journey relaunch.
--
-- 1. notify_submitter_on_review_completion: on a team task the "approved /
--    rejected" notification went to assigned_by_user_id (whoever handed the
--    task out), so a member who was given a task by the founder never heard
--    about the result. Now it goes to the person doing the task
--    (assigned_to_user_id), falling back to the assigner.
-- 2. resubmit_task_for_review: the reviewer's notice read "A team member has
--    resubmitted" because it looked up task_progress.user_id, which is NULL
--    on team rows. Now it names the caller (else the assignee).
-- 3. submit_external_peer_review: the 10% reviewer fee is paid on every
--    approval, but on at most TWO rejections per task (per cycle for
--    recurring tasks). A third and later rejection is still recorded and
--    still sends the task back; it just pays nothing. Closes the
--    reject -> resubmit -> reject fee loop between two colluding students.
--
-- All three are patched from their live body with an asserted regex replace
-- (the patch raises if an anchor is missing); the verbatim pre-change bodies
-- are in notify_submitter_on_review_completion_backup_v1,
-- resubmit_task_for_review_backup_v2, submit_external_peer_review_backup_v6
-- (no EXECUTE for anon / authenticated). Names, signatures, grants unchanged.
--
-- ROLLBACK
--   per function: pg_get_functiondef of the _backup, rename, re-apply, drop
--   the backup.

do $do$
declare
  r record;
  v_def text;
  v_new text;
  v_step text;
  v_args text;
begin
  -- Verbatim backups ------------------------------------------------------
  for r in
    select * from (values
      ('notify_submitter_on_review_completion', '_backup_v1'),
      ('resubmit_task_for_review', '_backup_v2'),
      ('submit_external_peer_review', '_backup_v6')
    ) as x(fn, suffix)
  loop
    if exists (
      select 1 from pg_proc p
      where p.pronamespace = 'public'::regnamespace
        and p.proname = r.fn || r.suffix
    ) then
      raise exception 'backup % already exists', r.fn || r.suffix;
    end if;

    select pg_get_functiondef(p.oid), pg_get_function_identity_arguments(p.oid)
      into strict v_def, v_args
    from pg_proc p
    where p.pronamespace = 'public'::regnamespace and p.proname = r.fn;

    v_new := replace(
      v_def,
      'FUNCTION public.' || r.fn || '(',
      'FUNCTION public.' || r.fn || r.suffix || '('
    );
    if v_new = v_def then
      raise exception 'backup rename failed for %', r.fn;
    end if;
    execute v_new;
    execute format(
      'revoke all on function public.%I(%s) from public, anon, authenticated',
      r.fn || r.suffix, v_args
    );
  end loop;

  -- 1. Result notification goes to the person doing the task ---------------
  select pg_get_functiondef(p.oid) into strict v_def
  from pg_proc p
  where p.pronamespace = 'public'::regnamespace
    and p.proname = 'notify_submitter_on_review_completion';
  v_new := regexp_replace(
    v_def,
    'submitter_id\s*:=\s*NEW\.assigned_by_user_id\s*;',
    'submitter_id := COALESCE(NEW.assigned_to_user_id, NEW.assigned_by_user_id);'
  );
  if v_new = v_def then
    raise exception 'notify_submitter_on_review_completion: anchor not found';
  end if;
  execute v_new;

  -- 2. Resubmission notice names the person who resubmitted ----------------
  select pg_get_functiondef(p.oid) into strict v_def
  from pg_proc p
  where p.pronamespace = 'public'::regnamespace
    and p.proname = 'resubmit_task_for_review';
  v_new := regexp_replace(
    v_def,
    'SELECT\s+name\s+INTO\s+v_submitter_name\s+FROM\s+users\s+WHERE\s+id\s*=\s*v_task\.user_id\s*;',
    'SELECT name INTO v_submitter_name FROM users WHERE id = COALESCE(auth.uid(), v_task.assigned_to_user_id, v_task.user_id);'
  );
  if v_new = v_def then
    raise exception 'resubmit_task_for_review: anchor not found';
  end if;
  execute v_new;

  -- 3. Reviewer fee: at most two paid rejections per task -------------------
  select pg_get_functiondef(p.oid) into strict v_def
  from pg_proc p
  where p.pronamespace = 'public'::regnamespace
    and p.proname = 'submit_external_peer_review';

  v_step := regexp_replace(
    v_def,
    'existing_review_count\s+INTEGER\s*;',
    'existing_review_count INTEGER; paid_rejections INTEGER;'
  );
  if v_step = v_def then
    raise exception 'submit_external_peer_review: declare anchor not found';
  end if;

  v_new := regexp_replace(
    v_step,
    'reviewer_points\s*:=\s*GREATEST\(1,\s*ROUND\(task_points\s*\*\s*0\.1\)\)\s*;',
    $r$reviewer_points := GREATEST(1, ROUND(task_points * 0.1));

    -- Fee cap (peer_review_fixes_v1): an approval always pays; a rejection
    -- pays only while fewer than two rejections of this task were paid
    -- (counted since the last completed cycle on recurring tasks).
    IF p_decision IS DISTINCT FROM 'accepted' THEN
        SELECT COUNT(*) INTO paid_rejections
        FROM transactions
        WHERE metadata->>'progress_id' = p_progress_id::text
          AND type = 'validation'
          AND metadata->>'decision' IS DISTINCT FROM 'accepted'
          AND (xp_change > 0 OR points_change > 0)
          AND created_at > COALESCE(
              (SELECT tp.last_completed_at FROM task_progress tp
               WHERE tp.id = p_progress_id),
              '1970-01-01'::timestamptz
          );
        IF paid_rejections >= 2 THEN
            reviewer_xp := 0;
            reviewer_points := 0;
        END IF;
    END IF;$r$
  );
  if v_new = v_step then
    raise exception 'submit_external_peer_review: fee anchor not found';
  end if;
  v_step := v_new;

  v_new := regexp_replace(
    v_step,
    'UPDATE\s+users\s+SET\s+total_xp\s*=\s*total_xp\s*\+\s*reviewer_xp',
    'IF reviewer_xp > 0 OR reviewer_points > 0 THEN UPDATE users SET total_xp = total_xp + reviewer_xp'
  );
  if v_new = v_step then
    raise exception 'submit_external_peer_review: payout anchor not found';
  end if;
  v_step := v_new;

  v_new := regexp_replace(
    v_step,
    'IF\s+p_decision\s*=\s*''accepted''\s+THEN',
    'END IF; IF p_decision = ''accepted'' THEN'
  );
  if v_new = v_step then
    raise exception 'submit_external_peer_review: decision anchor not found';
  end if;
  execute v_new;
end
$do$;
