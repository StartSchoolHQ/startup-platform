/**
 * The "each" figure next to a team task reward. Must match what the database
 * pays: distribute_team_rewards_v2 = round(reward / members * bonus), bonus
 * from get_v5_upmark_factor (1.0 / 1.3 / 1.5 / 1.7).
 */
import { describe, expect, it } from "vitest";
import { memberShare, teamSizeBonus } from "@/lib/team-journey/reward-share";

describe("teamSizeBonus", () => {
  it("follows the database table", () => {
    expect([0, 1, 2, 3, 4, 9].map(teamSizeBonus)).toEqual([
      1, 1, 1.3, 1.5, 1.7, 1.7,
    ]);
  });
});

describe("memberShare", () => {
  it("is the whole reward for a team of one", () => {
    expect(memberShare(300, 1)).toBe(300);
  });

  it("matches the amounts the reward RPC paid on a 2-person team", () => {
    // Verified against prod in a rolled-back run on 2026-11-26.
    expect(memberShare(300, 2)).toBe(195);
    expect(memberShare(240, 2)).toBe(156);
  });

  it("splits for three and for four or more", () => {
    expect(memberShare(300, 3)).toBe(150);
    expect(memberShare(300, 4)).toBe(128);
    expect(memberShare(300, 6)).toBe(85);
  });

  it("treats a missing reward as zero", () => {
    expect(memberShare(null, 3)).toBe(0);
    expect(memberShare(undefined, 1)).toBe(0);
  });
});
