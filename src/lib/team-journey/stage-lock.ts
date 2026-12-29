/**
 * Team Journey stage gate — client-side copy only. The rule lives in the
 * database (`team_stage_unlocked_v1` + the task_progress trigger): a stage
 * opens when, in the stage before it, every mandatory task is approved and
 * the share of approved tasks reaches the unlock percentage.
 */

export interface StageProgressRow {
  achievement_id: string;
  achievement_name: string;
  stage_number?: number | null;
  completed_tasks?: number | null;
  total_tasks?: number | null;
  mandatory_completed?: number | null;
  mandatory_total?: number | null;
  is_unlocked?: boolean | null;
}

export interface StageLock {
  locked: boolean;
  /** Sentence for a locked card; undefined when the stage is open. */
  description?: string;
}

export const STAGE_LOCKED_HINT =
  "Locked. Finish the mandatory tasks and enough of the previous stage to open this one.";

/** Approved tasks needed to reach `percent` of `total` (matches the SQL). */
export function requiredForStage(total: number, percent: number): number {
  return Math.ceil((total * percent) / 100);
}

/** What still has to happen in the previous stage, per locked stage card. */
export function stageLocks(
  rows: StageProgressRow[],
  percent: number
): Map<string, StageLock> {
  const byStage = new Map(
    rows
      .filter((r) => r.stage_number != null)
      .map((r) => [r.stage_number as number, r])
  );
  const locks = new Map<string, StageLock>();

  for (const row of rows) {
    if (row.is_unlocked !== false || row.stage_number == null) {
      locks.set(row.achievement_id, { locked: false });
      continue;
    }
    const prev = byStage.get(row.stage_number - 1);
    if (!prev) {
      locks.set(row.achievement_id, { locked: true, description: "Locked" });
      continue;
    }
    const total = prev.total_tasks ?? 0;
    const done = prev.completed_tasks ?? 0;
    const mandatoryTotal = prev.mandatory_total ?? 0;
    const mandatoryDone = prev.mandatory_completed ?? 0;
    const needed = requiredForStage(total, percent);
    locks.set(row.achievement_id, {
      locked: true,
      description: `Locked. In ${prev.achievement_name}: ${mandatoryDone} of ${mandatoryTotal} mandatory tasks done, ${done} of the ${needed} tasks needed (${percent}%).`,
    });
  }

  return locks;
}

/** True when a start-task error came from the stage gate trigger. */
export function isStageLockedError(error: unknown): boolean {
  const message =
    error && typeof error === "object" && "message" in error
      ? String((error as { message: unknown }).message)
      : "";
  return message.includes("team_stage_locked");
}
