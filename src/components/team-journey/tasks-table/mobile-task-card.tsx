"use client";

import { CreditCard, Zap } from "lucide-react";
import { cn } from "@/lib/utils";
import { StatusBadge } from "@/components/ui/status-badge";
import type { TaskTableItem } from "@/types/team-journey";
import type { EconomyLabels } from "@/lib/economy-labels";
import { memberShare } from "@/lib/team-journey/reward-share";
import { TaskTitleCell } from "./title-cell";
import { TaskResponsibleCell, type TeamMemberOption } from "./responsible-cell";
import { TaskCooldownStatus } from "./cooldown-status";
import { TaskRowActions } from "./row-actions";
import { PhaseLockedBadge } from "./phase-locked-badge";
import { isCoolingDown, toBadgeStatus } from "./status";

interface MobileTaskCardProps {
  task: TaskTableItem;
  labels: EconomyLabels;
  isSolo: boolean;
  badgeVariant: "my_journey" | "journey";
  isTeamMember: boolean;
  teamMembers: TeamMemberOption[];
  /** Active members; above one, each reward also shows a member's share. */
  teamSize?: number;
  currentUserId?: string;
  /** Row whose start request is in flight; every Start is disabled meanwhile. */
  startingTaskId?: string | null;
  onAssignTask?: (taskId: string, userId: string) => void;
  onStartTask?: (taskId: string) => void;
  onPreview: (task: TaskTableItem) => void;
  onOpen: (taskId: string) => void;
}

/**
 * One task as a stacked card for phones (< sm). Same cells as the desktop
 * table row, laid out top to bottom: title, owner, rewards, status + actions.
 */
export function MobileTaskCard({
  task,
  labels,
  isSolo,
  badgeVariant,
  isTeamMember,
  teamMembers,
  teamSize = 1,
  currentUserId,
  startingTaskId,
  onAssignTask,
  onStartTask,
  onPreview,
  onOpen,
}: MobileTaskCardProps) {
  const coolingDown = isCoolingDown(task);
  const showShare = !isSolo && teamSize > 1;

  return (
    <div
      className={cn(
        "space-y-3 p-4",
        task.is_confidential && "bg-red-500/[0.04]"
      )}
    >
      <TaskTitleCell task={task} />

      {!isSolo && (
        <TaskResponsibleCell
          task={task}
          isTeamMember={isTeamMember}
          teamMembers={teamMembers}
          onAssignTask={onAssignTask}
        />
      )}

      <div className="flex flex-wrap items-center gap-x-4 gap-y-2 text-sm">
        <span className="flex items-center gap-1.5">
          <Zap className="text-primary h-3.5 w-3.5" />
          <span className="font-medium tabular-nums">{task.xp ?? 0}</span>
          <span className="text-muted-foreground text-xs">
            {labels.xp}
            {showShare && ` · ${memberShare(task.xp, teamSize)} each`}
          </span>
        </span>
        {labels.hasPoints && (
          <span className="flex items-center gap-1.5">
            <CreditCard className="text-primary h-3.5 w-3.5" />
            <span className="font-medium tabular-nums">{task.points ?? 0}</span>
            <span className="text-muted-foreground text-xs">
              {labels.points}
              {showShare && ` · ${memberShare(task.points, teamSize)} each`}
            </span>
          </span>
        )}
      </div>

      {/* Status left, actions right, as in the desktop row: a recurring task
          keeps Start again / Open while it shows its cooldown. */}
      <div className="flex flex-wrap items-center justify-between gap-3">
        {task.phaseLocked ? (
          <PhaseLockedBadge />
        ) : coolingDown ? (
          <TaskCooldownStatus task={task} />
        ) : (
          <StatusBadge
            status={toBadgeStatus(task.status)}
            variant={badgeVariant}
          />
        )}
        <div className="flex items-center gap-2 [&>button]:h-9 [&>button:last-child]:min-w-24">
          <TaskRowActions
            task={task}
            isTeamMember={isTeamMember}
            currentUserId={currentUserId}
            startingTaskId={startingTaskId}
            onStartTask={onStartTask}
            onPreview={onPreview}
            onOpen={onOpen}
          />
        </div>
      </div>
    </div>
  );
}
