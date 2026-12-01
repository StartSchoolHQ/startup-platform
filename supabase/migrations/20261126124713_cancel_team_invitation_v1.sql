-- Cancel a sent team invitation (Team Journey relaunch, phase 3).
--
-- Purely additive: one new SECURITY DEFINER RPC. Students have no direct
-- write access to team_invitations since team_journey_lockdown_v1, so a
-- founder who invited the wrong person had no way to take it back.
--
-- cancel_team_invitation_v1(p_invitation_id uuid) returns jsonb
--   - caller must be the founder of the invitation's team
--   - the invitation must still be pending
--   - sets status 'cancelled' (already allowed by the status check) and
--     removes the invitee's "you were invited" notification, so they are
--     not sent to an invitation that no longer exists
--   - notify_invitation_response() only fires for accepted / declined, so
--     nobody is notified about a cancellation
--
-- ROLLBACK
--   drop function public.cancel_team_invitation_v1(uuid);
--   (revert the app code first, it calls the function)

create or replace function public.cancel_team_invitation_v1(
  p_invitation_id uuid
)
returns jsonb
language plpgsql
security definer
set search_path to 'public', 'pg_temp'
as $function$
declare
  v_uid uuid := auth.uid();
  v_inv record;
begin
  if v_uid is null then
    raise exception 'team_invite_denied: sign in first' using errcode = '42501';
  end if;

  select i.id, i.status, i.team_id, t.founder_id
    into v_inv
  from team_invitations i
  join teams t on t.id = i.team_id
  where i.id = p_invitation_id
  for update of i;

  if not found then
    raise exception 'team_invite_unavailable: this invitation no longer exists';
  end if;
  if v_inv.founder_id is distinct from v_uid then
    raise exception 'team_invite_denied: only the team founder can cancel an invitation'
      using errcode = '42501';
  end if;
  if v_inv.status <> 'pending' then
    raise exception 'team_invite_unavailable: this invitation was already answered';
  end if;

  update team_invitations
     set status = 'cancelled', responded_at = now()
   where id = p_invitation_id;

  delete from notifications
   where type = 'invitation'
     and data->>'invitationId' = p_invitation_id::text;

  return jsonb_build_object('success', true, 'invitation_id', p_invitation_id);
end
$function$;

revoke all on function public.cancel_team_invitation_v1(uuid)
  from public, anon;
grant execute on function public.cancel_team_invitation_v1(uuid)
  to authenticated, service_role;
