import { describe, it, expect } from "vitest";
import type { SupabaseClient } from "@supabase/supabase-js";
import {
  getFounderCardState,
  isProfileComplete,
  isSetupComplete,
} from "@/lib/profile-utils";

const base = { id: "u1", email: "a@startschool.org" };

describe("isProfileComplete", () => {
  it("is true with both name and avatar", () => {
    expect(
      isProfileComplete({ ...base, name: "Ann", avatar_url: "https://x/a.png" })
    ).toBe(true);
  });
  it("is false without avatar", () => {
    expect(isProfileComplete({ ...base, name: "Ann", avatar_url: null })).toBe(
      false
    );
  });
  it("is false without name", () => {
    expect(
      isProfileComplete({ ...base, name: null, avatar_url: "https://x/a.png" })
    ).toBe(false);
  });
  it("is false for whitespace-only values", () => {
    expect(isProfileComplete({ ...base, name: "  ", avatar_url: " " })).toBe(
      false
    );
  });
  it("is false for null profile", () => {
    expect(isProfileComplete(null)).toBe(false);
  });
});

/**
 * A stand-in Supabase client: `founder_profiles` answers with the given card
 * row, `platform_settings` with the given matchmaking value.
 */
function fakeSupabase(
  card: { card_version: number } | null,
  matchmaking: unknown
): SupabaseClient {
  const answer = (table: string) =>
    table === "founder_profiles"
      ? { data: card, error: null }
      : { data: { value: matchmaking }, error: null };
  return {
    from: (table: string) => {
      const chain = {
        select: () => chain,
        eq: () => chain,
        maybeSingle: async () => answer(table),
      };
      return chain;
    },
  } as unknown as SupabaseClient;
}

const complete = { name: "Ann", avatar_url: "https://x/a.png" };

describe("founder card gate", () => {
  it("accepts a version 1 card while the update is not required", async () => {
    const db = fakeSupabase(
      { card_version: 1 },
      { card_update_required: false }
    );
    expect(await getFounderCardState(db, "u1")).toBe("current");
    expect(await isSetupComplete(db, "u1", complete)).toBe(true);
  });

  it("sends a version 1 card back once the update is required", async () => {
    const db = fakeSupabase(
      { card_version: 1 },
      { card_update_required: true }
    );
    expect(await getFounderCardState(db, "u1")).toBe("outdated");
    expect(await isSetupComplete(db, "u1", complete)).toBe(false);
  });

  it("accepts a version 2 card while the update is required", async () => {
    const db = fakeSupabase(
      { card_version: 2 },
      { card_update_required: true }
    );
    expect(await getFounderCardState(db, "u1")).toBe("current");
    expect(await isSetupComplete(db, "u1", complete)).toBe(true);
  });

  it("is never complete without a card", async () => {
    for (const required of [true, false]) {
      const db = fakeSupabase(null, { card_update_required: required });
      expect(await getFounderCardState(db, "u1")).toBe("none");
      expect(await isSetupComplete(db, "u1", complete)).toBe(false);
    }
  });

  it("is not complete without name and avatar whatever the card says", async () => {
    const db = fakeSupabase({ card_version: 2 }, {});
    expect(
      await isSetupComplete(db, "u1", { name: "", avatar_url: null })
    ).toBe(false);
  });
});
