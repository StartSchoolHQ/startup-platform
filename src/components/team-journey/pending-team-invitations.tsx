"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import posthog from "posthog-js";
import { toast } from "sonner";
import { Avatar, AvatarFallback, AvatarImage } from "@/components/ui/avatar";
import { Button } from "@/components/ui/button";
import { Card } from "@/components/ui/card";
import { invalidateInvitationLists } from "@/hooks/use-invitation-count";
import {
  cancelTeamInvitation,
  getPendingTeamInvitations,
} from "@/lib/database";

const initials = (name: string | null | undefined) =>
  name
    ? name
        .split(" ")
        .map((n) => n[0])
        .join("")
        .toUpperCase()
        .slice(0, 2)
    : "?";

/**
 * Invitations the team is still waiting on, with Cancel, shown above the
 * search in the founder's Invite tab. Renders nothing while there are none.
 * Cancelling puts the person back in the search results.
 */
export function PendingTeamInvitations({
  teamId,
  onCancelled,
}: {
  teamId: string;
  /** Lets the Invite tab reload its search so the person shows up again. */
  onCancelled?: () => void;
}) {
  const queryClient = useQueryClient();
  const queryKey = ["invitations", "teamPending", teamId];

  const { data: pending = [] } = useQuery({
    queryKey,
    queryFn: () => getPendingTeamInvitations(teamId),
    enabled: !!teamId,
  });

  const cancel = useMutation({
    mutationFn: (invitationId: string) => cancelTeamInvitation(invitationId),
    retry: 0,
    onSuccess: (_, invitationId) => {
      posthog.capture("invitation_cancelled", {
        invitation_id: invitationId,
        team_id: teamId,
      });
      toast.success("Invitation cancelled");
      queryClient.invalidateQueries({ queryKey });
      queryClient.invalidateQueries({ queryKey: ["invitations", "sent"] });
      invalidateInvitationLists(queryClient);
      onCancelled?.();
    },
    onError: (error) => {
      toast.error(
        error instanceof Error
          ? error.message
          : "Invitation not cancelled. Try again."
      );
    },
  });

  if (pending.length === 0) return null;

  return (
    <div className="space-y-2">
      <p className="text-muted-foreground text-xs font-medium">
        Waiting for an answer ({pending.length})
      </p>
      <Card className="gap-0 overflow-hidden py-0">
        <ul className="divide-y">
          {pending.map((invitation) => (
            <li key={invitation.id} className="flex items-center gap-3 p-3">
              <Avatar className="h-8 w-8 shrink-0">
                <AvatarImage
                  src={invitation.invited_user?.avatar_url || undefined}
                />
                <AvatarFallback className="bg-muted text-xs font-semibold">
                  {initials(invitation.invited_user?.name)}
                </AvatarFallback>
              </Avatar>
              <div className="min-w-0 flex-1">
                <p className="truncate text-sm font-medium">
                  {invitation.invited_user?.name || "Unknown user"}
                </p>
                <p className="text-muted-foreground truncate text-xs">
                  {invitation.invited_user?.email}
                </p>
              </div>
              <Button
                variant="outline"
                size="sm"
                onClick={() => cancel.mutate(invitation.id)}
                disabled={cancel.isPending}
              >
                Cancel
              </Button>
            </li>
          ))}
        </ul>
      </Card>
    </div>
  );
}
