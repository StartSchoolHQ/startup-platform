import { describe, expect, it } from "vitest";
import {
  FounderCardSchema,
  HOURS_PER_WEEK,
  WORK_PLACES,
} from "@/lib/validation-schemas";

const base = {
  background_lean: "both",
  background_reason: "Ran sales for a small startup for two years.",
  bio_energizes: "Talking to customers and shaping a clear plan.",
  bio_skills: "B2B sales, pitching, project management",
  bio_gaps: "Full-stack development, UI/UX design",
};

describe("FounderCardSchema", () => {
  it("rejects a card without hours or work place", () => {
    const result = FounderCardSchema.safeParse(base);
    expect(result.success).toBe(false);
    const paths = result.error!.issues.map((i) => i.path[0]);
    expect(paths).toEqual(
      expect.arrayContaining(["hours_per_week", "work_place"])
    );
  });

  it("accepts each of the four hours values and three places", () => {
    expect(HOURS_PER_WEEK).toEqual(["under_10", "10_20", "20_40", "40_plus"]);
    expect(WORK_PLACES).toEqual(["on_site", "remote", "hybrid"]);
    for (const hours_per_week of HOURS_PER_WEEK) {
      for (const work_place of WORK_PLACES) {
        expect(
          FounderCardSchema.safeParse({ ...base, hours_per_week, work_place })
            .success
        ).toBe(true);
      }
    }
  });

  it('rejects "40" as hours', () => {
    expect(
      FounderCardSchema.safeParse({
        ...base,
        hours_per_week: "40",
        work_place: "remote",
      }).success
    ).toBe(false);
  });
});
