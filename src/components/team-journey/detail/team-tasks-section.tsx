"use client";

/* eslint-disable @typescript-eslint/no-explicit-any */
import Link from "next/link";
import { useEffect, useMemo, useRef, useState } from "react";
import { Compass, Lock } from "lucide-react";
import { Alert, AlertDescription, AlertTitle } from "@/components/ui/alert";
import { Button } from "@/components/ui/button";
import { Skeleton } from "@/components/ui/skeleton";
import { AchievementsGrid } from "@/components/journey/achievements-grid";
import { TasksTable } from "@/components/team-journey/tasks-table";
import { TeamTaskFilters } from "@/components/team-journey/detail/team-task-filters";
import { MEETINGS_TO_UNLOCK } from "@/hooks/use-team-detail";
import type { TeamDetailMember } from "@/hooks/use-team-detail";
import {
  taskFilterCategory,
  toTaskTableItem,
  type TaskFilterStatus,
  type TeamDetailTask,
} from "@/lib/team-journey/detail-transforms";
import { stageLocks } from "@/lib/team-journey/stage-lock";

const PAGE_SIZE = 20;

function TableSkeleton() {
  return (
    <div className="space-y-1">
      {Array.from({ length: 5 }).map((_, i) => (
        <div key={i} className="flex items-center gap-4 border-b px-4 py-4">
          <Skeleton className="h-8 w-8 rounded-md" />
          <Skeleton className="h-4 w-40" />
          <Skeleton className="ml-auto h-6 w-16 rounded-full" />
          <Skeleton className="h-5 w-12" />
          <Skeleton className="h-6 w-20 rounded-full" />
          <Skeleton className="h-8 w-20 rounded-md" />
        </div>
      ))}
    </div>
  );
}

/**
 * The Tasks section of the team page in My Journey's shape: achievement
 * cards that filter the table and scroll it into view (Sasha SMP-21), a
 * small status/assignee toolbar, the shared TasksTable. One "How it works"
 * link replaces the four dead "Read About" buttons (SMP-12).
 */
export function TeamTasksSection({
  id,
  achievements,
  tasks,
  loading,
  unlocked,
  stageUnlockPercent,
  meetingsCount,
  isTeamMember,
  members,
  currentUserId,
  onAssign,
  onStart,
}: {
  id: string;
  achievements: any[];
  tasks: TeamDetailTask[];
  loading: boolean;
  unlocked: boolean;
  /** Share of a stage that must be approved before the next one opens. */
  stageUnlockPercent: number;
  meetingsCount: number;
  isTeamMember: boolean;
  members: TeamDetailMember[];
  currentUserId: string | undefined;
  onAssign: (taskId: string, userId: string) => void;
  onStart: (taskId: string) => void;
}) {
  const [achievementId, setAchievementId] = useState<string | null>(null);
  const [status, setStatus] = useState<TaskFilterStatus>("all");
  const [assignee, setAssignee] = useState("all");
  const tableRef = useRef<HTMLDivElement>(null);
  const [scrollRequest, setScrollRequest] = useState(0);

  const selectAchievement = (next: string | null) => {
    if (!unlocked) return;
    setAchievementId(next);
    if (next) setScrollRequest((n) => n + 1);
  };
  useEffect(() => {
    if (scrollRequest === 0) return;
    tableRef.current?.scrollIntoView({ behavior: "smooth", block: "start" });
  }, [scrollRequest]);

  const filtered = useMemo(
    () =>
      tasks
        .filter(
          (t) =>
            (!achievementId || t.achievement_id === achievementId) &&
            (status === "all" || taskFilterCategory(t) === status) &&
            (assignee === "all" || t.assigned_to_user_id === assignee)
        )
        // Stage tasks in stage order first, recurring tasks after them.
        .sort((a, b) => Number(a.is_recurring) - Number(b.is_recurring)),
    [tasks, achievementId, status, assignee]
  );

  // The list runs to well over a hundred tasks; show a page at a time so
  // the meetings, strikes and reports below stay within reach. Any filter
  // change starts again from the first page.
  const filterKey = `${achievementId}|${status}|${assignee}`;
  const [pagedFor, setPagedFor] = useState(filterKey);
  const [pageLimit, setLimit] = useState(PAGE_SIZE);
  if (pagedFor !== filterKey) {
    setPagedFor(filterKey);
    setLimit(PAGE_SIZE);
  }
  const total = unlocked ? filtered.length : tasks.length;
  // A handful left over is not worth a button: show them with the page.
  const limit = total - pageLimit <= 5 ? total : pageLimit;
  const shownOf = total;

  // Stage cards a team has not unlocked: dimmed, padlock, still browsable.
  const locks = useMemo(
    () => stageLocks(achievements, stageUnlockPercent),
    [achievements, stageUnlockPercent]
  );

  // Recurring Tasks is a card, not a stage: it can never be finished.
  const stageCards = achievements.filter((a) => a.stage_number != null);
  const completed = stageCards.filter((a) => a.status === "completed").length;
  const missing = Math.max(MEETINGS_TO_UNLOCK - meetingsCount, 0);
  const lockedText = isTeamMember
    ? `Log ${missing} more client ${missing === 1 ? "meeting" : "meetings"} to unlock tasks (${meetingsCount} of ${MEETINGS_TO_UNLOCK} so far).`
    : "This team has not logged enough client meetings to unlock tasks yet.";

  return (
    <section id={id} className="scroll-mt-6 space-y-6">
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div>
          <h2 className="text-xl font-semibold">Tasks</h2>
          <p className="text-muted-foreground text-sm">
            {stageCards.length > 0
              ? `${completed} of ${stageCards.length} stages finished`
              : "Team tasks grouped by stage"}
          </p>
        </div>
        <Button variant="ghost" size="sm" asChild>
          <Link href="/dashboard/how-it-works">
            <Compass className="h-4 w-4" />
            How it works
          </Link>
        </Button>
      </div>

      {!loading && !unlocked && (
        <Alert>
          <Lock className="h-4 w-4" />
          <AlertTitle>Tasks are locked</AlertTitle>
          <AlertDescription>{lockedText}</AlertDescription>
        </Alert>
      )}

      <AchievementsGrid
        economy="team"
        achievements={achievements.map((a) => ({
          ...a,
          points_reward: a.credits_reward ?? a.points_reward ?? 0,
          icon: a.icon ?? a.achievement_icon ?? null,
        }))}
        loading={loading}
        selectedId={achievementId}
        onSelect={selectAchievement}
        emptyText="No stages available for this team"
        locked={!unlocked}
        lockedDescription={
          isTeamMember
            ? `${missing} more client ${missing === 1 ? "meeting" : "meetings"} to go`
            : "Locked until more client meetings"
        }
        lockedTooltip={lockedText}
        cardOverride={(a) => {
          if (a.achievement_name === "Recurring Tasks") {
            return {
              description: "Recurring team tasks, open in every stage",
              status: "in-progress",
            };
          }
          const lock = locks.get(a.achievement_id);
          return lock?.locked
            ? { locked: true, description: lock.description }
            : undefined;
        }}
        showFilterBanner={false}
      />

      <div ref={tableRef} className="scroll-mt-6 space-y-4">
        {unlocked && !loading && (
          <TeamTaskFilters
            status={status}
            onStatus={setStatus}
            assignee={assignee}
            onAssignee={setAssignee}
            members={members.map((m) => ({
              user_id: m.user_id,
              name: m.users?.name || "Unknown",
            }))}
            onClear={() => {
              setAchievementId(null);
              setStatus("all");
              setAssignee("all");
            }}
          />
        )}

        {loading ? (
          <TableSkeleton />
        ) : !unlocked ? (
          // Locked behind the client meetings: the list is still there to
          // read (preview only), as locked phases are on My Journey.
          tasks.length > 0 && (
            <TasksTable
              economy="team"
              isTeamMember={false}
              currentUserId={currentUserId}
              tasks={tasks.slice(0, limit).map(toTaskTableItem)}
              teamMembers={[]}
              teamSize={members.length}
            />
          )
        ) : filtered.length === 0 ? (
          <div className="text-muted-foreground py-8 text-center">
            {achievementId || status !== "all" || assignee !== "all"
              ? "No tasks match these filters"
              : "No tasks available for this team yet."}
          </div>
        ) : (
          <TasksTable
            economy="team"
            isTeamMember={isTeamMember}
            currentUserId={currentUserId}
            tasks={filtered.slice(0, limit).map(toTaskTableItem)}
            teamSize={members.length}
            // The founder and leaders hand tasks to anyone; a plain member
            // can only take an unassigned task (the database enforces it).
            teamMembers={members
              .filter(
                (m) =>
                  m.user_id === currentUserId ||
                  ["founder", "co_founder", "leader"].includes(
                    members.find((me) => me.user_id === currentUserId)
                      ?.team_role ?? ""
                  )
              )
              .map((m) => ({
                id: m.user_id,
                name: m.users?.name || "Unknown",
                avatar: m.users?.avatar_url || "/avatars/john-doe.jpg",
              }))}
            onAssignTask={onAssign}
            onStartTask={onStart}
          />
        )}

        {!loading && shownOf > limit && (
          <div className="flex flex-wrap items-center justify-center gap-2">
            <span className="text-muted-foreground text-sm">
              Showing {limit} of {shownOf} tasks
            </span>
            <Button
              variant="outline"
              size="sm"
              onClick={() => setLimit((n) => n + PAGE_SIZE)}
            >
              Show {Math.min(PAGE_SIZE, shownOf - limit)} more
            </Button>
            <Button variant="ghost" size="sm" onClick={() => setLimit(shownOf)}>
              Show all
            </Button>
          </div>
        )}
      </div>
    </section>
  );
}
