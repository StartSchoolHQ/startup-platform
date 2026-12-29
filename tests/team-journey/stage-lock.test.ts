/**
 * Team Journey stage gate, client side: the copy on locked stage cards, the
 * rows the table shows as locked, and Next up skipping them. The rule itself
 * is team_stage_unlocked_v1 in the database.
 */
import { describe, expect, it } from "vitest";
import {
  toTaskTableItem,
  transformDashboardTasks,
} from "@/lib/team-journey/detail-transforms";
import { pickTeamNextUp } from "@/lib/team-journey/next-up";
import {
  isStageLockedError,
  requiredForStage,
  stageLocks,
} from "@/lib/team-journey/stage-lock";

const stages = [
  {
    achievement_id: "s1",
    achievement_name: "Idea Validation",
    stage_number: 1,
    sort_order: 21,
    completed_tasks: 10,
    total_tasks: 39,
    mandatory_completed: 3,
    mandatory_total: 5,
    is_unlocked: true,
  },
  {
    achievement_id: "s2",
    achievement_name: "Solution Validation",
    stage_number: 2,
    sort_order: 22,
    completed_tasks: 0,
    total_tasks: 11,
    mandatory_completed: 0,
    mandatory_total: 4,
    is_unlocked: false,
  },
  {
    achievement_id: "rec",
    achievement_name: "Recurring Tasks",
    stage_number: null,
    sort_order: 26,
    is_unlocked: true,
  },
];

describe("requiredForStage", () => {
  it("rounds up like the SQL comparison", () => {
    expect(requiredForStage(39, 75)).toBe(30);
    expect(requiredForStage(11, 75)).toBe(9);
    expect(requiredForStage(4, 50)).toBe(2);
    expect(requiredForStage(0, 75)).toBe(0);
  });
});

describe("stageLocks", () => {
  const locks = stageLocks(stages, 75);

  it("leaves open stages and the recurring card unlocked", () => {
    expect(locks.get("s1")).toEqual({ locked: false });
    expect(locks.get("rec")).toEqual({ locked: false });
  });

  it("says what is left in the previous stage", () => {
    const lock = locks.get("s2");
    expect(lock?.locked).toBe(true);
    expect(lock?.description).toContain("Idea Validation");
    expect(lock?.description).toContain("3 of 5 mandatory");
    expect(lock?.description).toContain("10 of the 30 tasks needed (75%)");
  });
});

describe("isStageLockedError", () => {
  it("recognises the trigger's error on Error and plain objects", () => {
    expect(isStageLockedError(new Error('team_stage_locked: "Growth"'))).toBe(
      true
    );
    expect(isStageLockedError({ message: "team_stage_locked: x" })).toBe(true);
    expect(isStageLockedError(new Error("my_journey_phase_locked"))).toBe(
      false
    );
    expect(isStageLockedError(null)).toBe(false);
  });
});

describe("locked and mandatory rows", () => {
  const tasks = transformDashboardTasks([
    {
      task_id: "t-locked",
      task_title: "Build a Clickable Prototype",
      achievement_id: "s2",
      achievement_name: "Solution Validation",
      is_available: true,
      is_mandatory: true,
      stage_locked: true,
    },
    {
      task_id: "t-open",
      task_title: "Define Your Customer Persona",
      achievement_id: "s1",
      achievement_name: "Idea Validation",
      is_available: true,
      is_mandatory: false,
      stage_locked: false,
    },
  ]);

  it("marks a locked task as not startable and keeps the mandatory flag", () => {
    const row = toTaskTableItem(tasks[0]);
    expect(row.phaseLocked).toBe(true);
    expect(row.isAvailable).toBe(false);
    expect(row.isMandatory).toBe(true);
    expect(row.lockReason).toContain("mandatory");
    expect(toTaskTableItem(tasks[1]).phaseLocked).toBe(false);
  });

  it("never offers a locked task as Next up", () => {
    const lockedFirst = [tasks[0], tasks[1]];
    expect(pickTeamNextUp(lockedFirst, stages, "u1").nextUp?.task_id).toBe(
      "t-open"
    );
    expect(pickTeamNextUp([tasks[0]], stages, "u1").nextUp).toBeNull();
  });
});
