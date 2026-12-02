/**
 * Invitation Management Functions
 *
 * Handles:
 * - Team invitations (send, respond, track)
 * - User availability for invitations
 * - Invitation statistics
 */

import { createClient } from "../supabase/client";
import type { TeamRelation } from "./core";

/**
 * Send team invitation by email
 */
export async function sendTeamInvitation(
  teamId: string,
  invitedUserEmail: string,
  inviterUserId: string,
  role: "member" | "leader" | "co_founder" = "member"
) {
  const supabase = createClient();

  // First, find the user by email
  const { data: invitedUser, error: userError } = await supabase
    .from("users")
    .select("id, email, name")
    .eq("email", invitedUserEmail)
    .single();

  if (userError || !invitedUser) {
    throw new Error("User with this email not found");
  }

  // Check if the invited user is already in an active team
  try {
    const { data: existingMembership, error: membershipError } = await supabase
      .from("team_members")
      .select(
        `
        team_id,
        teams!inner (
          name
        )
      `
      )
      .eq("user_id", invitedUser.id)
      .is("left_at", null)
      .limit(1);

    if (membershipError) {
      throw new Error(
        "Unable to verify user's team membership status. Please try again."
      );
    }

    if (existingMembership && existingMembership.length > 0) {
      const teamName =
        (existingMembership[0].teams as unknown as TeamRelation)?.name ||
        "Unknown Team";
      const userName = invitedUser.name || invitedUser.email;
      throw new Error(
        `Cannot send invitation: ${userName} is already a member of "${teamName}". Users can only be part of one team at a time.`
      );
    }
  } catch (error) {
    if (
      error instanceof Error &&
      error.message.startsWith("Cannot send invitation:")
    ) {
      throw error;
    }
    throw new Error(
      "Unable to verify user's team membership. Please try again."
    );
  }

  // Check if user is already a team member
  const { data: existingMember } = await supabase
    .from("team_members")
    .select("id")
    .eq("team_id", teamId)
    .eq("user_id", invitedUser.id)
    .is("left_at", null)
    .maybeSingle();

  if (existingMember) {
    throw new Error("User is already a member of this team");
  }

  // Check if invitation already exists
  const { data: existingInvitation, error: checkError } = await supabase
    .from("team_invitations")
    .select("id")
    .eq("team_id", teamId)
    .eq("invited_user_id", invitedUser.id)
    .eq("status", "pending")
    .maybeSingle();

  if (checkError) {
    console.warn("Warning checking existing invitation:", checkError);
  }

  if (existingInvitation) {
    throw new Error("Invitation already sent to this user");
  }

  // Create invitation
  const { data: invitation, error: inviteError } = await supabase
    .from("team_invitations")
    .insert({
      team_id: teamId,
      invited_user_id: invitedUser.id,
      invited_by_user_id: inviterUserId,
      role,
      status: "pending",
    })
    .select()
    .single();

  if (inviteError) throw inviteError;

  return invitation;
}

/**
 * Send team invitation by user ID
 */
export async function sendTeamInvitationById(
  teamId: string,
  invitedUserId: string
): Promise<{ success: boolean; message: string }> {
  const supabase = createClient();

  // One guarded RPC: founder only, invitee must be an active student who is
  // not in a team and has no pending invitation to this one. Students have
  // no direct write access to team_invitations.
  const { data, error } = await supabase.rpc("send_team_invitation_v1", {
    p_team_id: teamId,
    p_invited_user_id: invitedUserId,
  });

  if (error) throw new Error(teamRpcMessage(error, "Invitation not sent."));

  const invitedName = (data as { invited_name?: string } | null)?.invited_name;
  return {
    success: true,
    message: `Invitation sent to ${invitedName || "user"}`,
  };
}

/**
 * The team RPCs raise `some_code: readable sentence`. Show the sentence,
 * fall back when the error is not one of ours.
 */
function teamRpcMessage(error: { message?: string }, fallback: string) {
  const match = /^[a-z_]+: (.+)$/.exec(error.message ?? "");
  if (!match) return `${fallback} Try again.`;
  const sentence = match[1];
  return sentence.charAt(0).toUpperCase() + sentence.slice(1) + ".";
}

/**
 * Get pending invitations for a user
 */
export async function getPendingInvitations(userId: string) {
  const supabase = createClient();

  const { data: invitations, error } = await supabase
    .from("team_invitations")
    .select(
      `
      id,
      team_id,
      role,
      status,
      created_at,
      teams (
        id,
        name,
        description,
        status,
        member_count
      ),
      invited_by:users!team_invitations_invited_by_user_id_fkey1 (
        id,
        name,
        email,
        avatar_url
      )
    `
    )
    .eq("invited_user_id", userId)
    .eq("status", "pending")
    .order("created_at", { ascending: false });

  if (error) throw error;

  return invitations || [];
}

/**
 * Get sent invitations for a user
 */
export async function getSentInvitations(userId: string) {
  const supabase = createClient();

  const { data: invitations, error } = await supabase
    .from("team_invitations")
    .select(
      `
      id,
      team_id,
      role,
      status,
      created_at,
      responded_at,
      teams (
        id,
        name,
        description,
        status,
        member_count
      ),
      invited_user:users!team_invitations_invited_user_id_fkey1 (
        id,
        name,
        email,
        avatar_url
      )
    `
    )
    .eq("invited_by_user_id", userId)
    .order("created_at", { ascending: false });

  if (error) throw error;

  return invitations || [];
}

/**
 * Respond to a team invitation (accept/decline)
 */
export async function respondToInvitation(
  invitationId: string,
  userId: string,
  response: "accepted" | "declined"
) {
  const supabase = createClient();

  // One atomic RPC: it checks the invitation is the caller's and still
  // pending, that the team is active and the caller is in no team, adds the
  // membership, marks the invitation and refreshes the member count. The
  // caller comes from the session; `userId` is kept for the call sites.
  void userId;
  const { error } = await supabase.rpc("respond_team_invitation_v1", {
    p_invitation_id: invitationId,
    p_accept: response === "accepted",
  });

  if (error) {
    throw new Error(teamRpcMessage(error, "Your answer was not saved."));
  }

  return { success: true };
}

/**
 * Pending invitations of one team, for the founder's Invite tab. Readable by
 * the founder (and by whoever sent each one) under RLS.
 */
export async function getPendingTeamInvitations(teamId: string) {
  const supabase = createClient();

  const { data, error } = await supabase
    .from("team_invitations")
    .select(
      `
      id,
      created_at,
      invited_user:users!team_invitations_invited_user_id_fkey1 (
        id,
        name,
        email,
        avatar_url
      )
    `
    )
    .eq("team_id", teamId)
    .eq("status", "pending")
    .order("created_at", { ascending: false });

  if (error) throw error;

  return data || [];
}

/**
 * Cancel an invitation that is still pending. Founder of the team only
 * (enforced in the RPC); the invitee's notification goes with it.
 */
export async function cancelTeamInvitation(invitationId: string) {
  const supabase = createClient();

  const { error } = await supabase.rpc("cancel_team_invitation_v1", {
    p_invitation_id: invitationId,
  });

  if (error) {
    throw new Error(teamRpcMessage(error, "Invitation not cancelled."));
  }

  return { success: true };
}

/**
 * Get count of pending invitations for a user
 */
export async function getInvitationCount(userId: string): Promise<number> {
  const supabase = createClient();

  const { count, error } = await supabase
    .from("team_invitations")
    .select("*", { count: "exact", head: true })
    .eq("invited_user_id", userId)
    .eq("status", "pending");

  if (error) throw error;

  return count || 0;
}

/**
 * Get users available for team invitation
 * Excludes users already in teams, current team members, and those with pending invitations
 */
export async function getAvailableUsersForInvitation(
  teamId: string,
  searchTerm: string = ""
): Promise<
  {
    id: string;
    name: string | null;
    email: string;
    avatar_url: string | null;
    graduation_level: number | null;
  }[]
> {
  const supabase = createClient();

  // Use RPC function to get available users
  // This bypasses PostgREST limitation with auth.users access
  const { data, error } = await supabase.rpc(
    "get_available_users_for_invitation",
    {
      p_team_id: teamId,
      p_search_term: searchTerm || "",
    }
  );

  if (error) throw error;

  return data || [];
}

/**
 * Get invitation availability statistics
 */
export async function getInvitationAvailabilityStats() {
  const supabase = createClient();

  // Total users
  const { count: totalUsers, error: totalError } = await supabase
    .from("users")
    .select("id", { count: "exact", head: true });

  if (totalError) throw totalError;

  // Users in active teams
  const { count: usersInTeams, error: teamsError } = await supabase
    .from("team_members")
    .select("user_id", { count: "exact", head: true })
    .is("left_at", null);

  if (teamsError) throw teamsError;

  // Users with pending invitations
  const { count: usersWithPendingInvites, error: invitesError } = await supabase
    .from("team_invitations")
    .select("invited_user_id", { count: "exact", head: true })
    .eq("status", "pending");

  if (invitesError) throw invitesError;

  return {
    totalUsers: totalUsers || 0,
    usersInTeams: usersInTeams || 0,
    usersWithPendingInvites: usersWithPendingInvites || 0,
    availableUsers:
      (totalUsers || 0) - (usersInTeams || 0) - (usersWithPendingInvites || 0),
  };
}
