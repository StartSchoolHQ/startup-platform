import { describe, expect, it } from "vitest";
import type OpenAI from "openai";
import type { SupabaseClient } from "@supabase/supabase-js";
import { refreshMatches, telemetryInput } from "@/lib/matchmaking/run";

const USER = "00000000-0000-4000-8000-00000000000a";
const B = "00000000-0000-4000-8000-00000000000b";
const C = "00000000-0000-4000-8000-00000000000c";

const card = {
  background_lean: "tech",
  background_reason: "Built two products.",
  bio_energizes: "Shipping.",
  bio_skills: "React, Node.js",
  bio_gaps: "Sales",
  hours_per_week: "20_40",
  work_place: "hybrid",
};

type Call = { fn: string; args: Record<string, unknown> };

/** Records every rpc call; `begin` is what teammate_match_begin_v1 answers. */
function fakeDb(begin: unknown) {
  const calls: Call[] = [];
  const db = {
    from: () => {
      const chain = {
        select: () => chain,
        eq: () => chain,
        maybeSingle: async () => ({
          data: { value: { model: "gpt-5.4-mini", top_n: 5 } },
          error: null,
        }),
      };
      return chain;
    },
    rpc: async (fn: string, args: Record<string, unknown>) => {
      calls.push({ fn, args });
      return {
        data: fn === "teammate_match_begin_v1" ? begin : null,
        error: null,
      };
    },
  } as unknown as SupabaseClient;
  return { db, calls };
}

/** An OpenAI stand-in that answers with `reply`, or throws it if an Error. */
function fakeOpenAI(reply: string | Error) {
  const requests: unknown[] = [];
  const callOptions: unknown[] = [];
  const openai = {
    responses: {
      create: async (request: unknown, options?: unknown) => {
        requests.push(request);
        callOptions.push(options);
        if (reply instanceof Error) throw reply;
        return {
          model: "gpt-5.4-mini",
          output_text: reply,
          usage: {
            input_tokens: 1000,
            output_tokens: 100,
            input_tokens_details: { cached_tokens: 0 },
          },
        };
      },
    },
  } as unknown as OpenAI;
  return { openai, requests, callOptions };
}

const started = (candidates: unknown[]) => ({
  status: "started",
  signature: "sig-1",
  me: card,
  candidates,
});

describe("refreshMatches", () => {
  it("finishes an empty pool with no matches and never calls the model", async () => {
    const { db, calls } = fakeDb(started([]));
    const { openai, requests } = fakeOpenAI("{}");
    expect(await refreshMatches(db, USER, { openai })).toBe("done");
    expect(requests).toHaveLength(0);
    const finish = calls.find((c) => c.fn === "teammate_match_finish_v1");
    expect(finish?.args).toMatchObject({
      p_user_id: USER,
      p_signature: "sig-1",
      p_matches: [],
    });
  });

  it("stores real user ids, ranks and the begin signature", async () => {
    const { db, calls } = fakeDb(
      started([
        { id: B, ...card },
        { id: C, ...card },
      ])
    );
    const { openai, requests } = fakeOpenAI(
      JSON.stringify({
        matches: [
          { id: "c02", strength: "strong", reason: "They sell, you build." },
          { id: "c01", strength: "good", reason: "Similar hours." },
          { id: "c09", strength: "good", reason: "Not in the pool." },
        ],
      })
    );
    expect(await refreshMatches(db, USER, { openai })).toBe("done");
    expect(requests).toHaveLength(1);
    expect(JSON.stringify(requests[0])).not.toContain(B);

    const finish = calls.find((c) => c.fn === "teammate_match_finish_v1");
    expect(finish?.args.p_signature).toBe("sig-1");
    expect(finish?.args.p_matches).toEqual([
      {
        candidate_id: C,
        rank: 1,
        strength: "strong",
        reason: "They sell, you build.",
      },
      { candidate_id: B, rank: 2, strength: "good", reason: "Similar hours." },
    ]);
    expect(finish?.args.p_meta).toMatchObject({
      model: "gpt-5.4-mini",
      input_tokens: 1000,
      output_tokens: 100,
    });
    expect(calls.some((c) => c.fn === "teammate_match_fail_v1")).toBe(false);
  });

  it.each([
    "in_progress",
    "fresh",
    "capped",
    "closed",
    "card_not_ready",
  ] as const)(
    "passes %s straight through without a model call",
    async (status) => {
      const { db, calls } = fakeDb({ status });
      const { openai, requests } = fakeOpenAI("{}");
      expect(await refreshMatches(db, USER, { openai })).toBe(status);
      expect(requests).toHaveLength(0);
      expect(calls.map((c) => c.fn)).toEqual(["teammate_match_begin_v1"]);
    }
  );

  it("marks the run failed and rethrows when the model call fails", async () => {
    const { db, calls } = fakeDb(started([{ id: B, ...card }]));
    const { openai } = fakeOpenAI(new Error("upstream timeout"));
    await expect(refreshMatches(db, USER, { openai })).rejects.toThrow(
      /upstream timeout/
    );
    const fail = calls.find((c) => c.fn === "teammate_match_fail_v1");
    expect(fail?.args).toMatchObject({ p_user_id: USER });
    expect(String(fail?.args.p_error)).toContain("upstream timeout");
    expect(calls.some((c) => c.fn === "teammate_match_finish_v1")).toBe(false);
  });

  it.each(["not json at all", '{"matches":"nope"}'])(
    "treats the unusable answer %s as a failure, not as no matches",
    async (reply) => {
      const { db, calls } = fakeDb(started([{ id: B, ...card }]));
      const { openai } = fakeOpenAI(reply);
      await expect(refreshMatches(db, USER, { openai })).rejects.toThrow();
      expect(calls.some((c) => c.fn === "teammate_match_fail_v1")).toBe(true);
      expect(calls.some((c) => c.fn === "teammate_match_finish_v1")).toBe(
        false
      );
    }
  );
});

describe("model call budget", () => {
  it("gives up before the 60 s function limit and never retries", async () => {
    const { db } = fakeDb(started([{ id: B, ...card }]));
    const { openai, callOptions } = fakeOpenAI(JSON.stringify({ matches: [] }));
    await refreshMatches(db, USER, { openai });
    expect(callOptions[0]).toEqual({ timeout: 40_000, maxRetries: 0 });
  });
});

describe("telemetryInput", () => {
  it("keeps the rules but never the students' card texts", () => {
    const input = telemetryInput("SYSTEM RULES", 62);
    expect(input).toEqual([
      { role: "system", content: "SYSTEM RULES" },
      {
        role: "user",
        content: "[reader card and 62 candidate cards not logged]",
      },
    ]);
  });
});
