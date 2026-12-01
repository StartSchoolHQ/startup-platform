import { describe, expect, it } from "vitest";
import {
  MATCHMAKING_DEFAULTS,
  parseMatchmakingSettings,
  toMatchmakingSettingsRow,
} from "@/lib/matchmaking/settings";

describe("parseMatchmakingSettings", () => {
  it("falls back to the defaults on garbage", () => {
    expect(MATCHMAKING_DEFAULTS).toEqual({
      cardUpdateRequired: false,
      model: "gpt-5.4-mini",
      topN: 5,
    });
    for (const junk of [null, undefined, "x", 3, [], { model: "  " }]) {
      expect(parseMatchmakingSettings(junk)).toEqual(MATCHMAKING_DEFAULTS);
    }
  });

  it("rejects a top_n below 1", () => {
    expect(parseMatchmakingSettings({ top_n: 0 }).topN).toBe(5);
    expect(parseMatchmakingSettings({ top_n: 2.5 }).topN).toBe(5);
    expect(parseMatchmakingSettings({ top_n: 3 }).topN).toBe(3);
  });

  it("round-trips through the stored row shape", () => {
    const settings = { cardUpdateRequired: true, model: "gpt-5.4", topN: 4 };
    const row = toMatchmakingSettingsRow(settings);
    expect(row).toEqual({
      card_update_required: true,
      model: "gpt-5.4",
      top_n: 4,
    });
    expect(parseMatchmakingSettings(row)).toEqual(settings);
  });
});
