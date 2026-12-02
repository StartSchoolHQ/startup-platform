import { randomUUID } from "crypto";
import type OpenAI from "openai";
import type { SupabaseClient } from "@supabase/supabase-js";
import { getOpenAI } from "@/lib/ai-review/openai-client";
import { newPromptNonce } from "@/lib/ai-review/prompt";
import { estimateCostUsd } from "@/lib/ai/pricing";
import {
  captureAiGeneration,
  type AiTelemetryContext,
} from "@/lib/ai/telemetry";
import { MATCH_OUTPUT_JSON_SCHEMA, sanitizeMatches } from "./output";
import {
  MATCH_PROMPT_VERSION,
  buildMatchInput,
  buildMatchSystemPrompt,
} from "./prompt";
import { getMatchmakingSettings } from "./settings";
import type { MatchCard, MatchResult, PoolEntry } from "./types";

const REASONING_EFFORT = "low" as const;

/**
 * The refresh route may run for 60 s. One attempt capped at 40 s leaves time
 * to record a failure; the shared client's 90 s + retry would be killed
 * mid-call and leave the run looking busy.
 */
const CALL_OPTIONS = { timeout: 40_000, maxRetries: 0 } as const;

/** `capped`: the daily run limit stopped a recompute that was due. */
export type RefreshOutcome =
  "done" | "in_progress" | "fresh" | "capped" | "closed" | "card_not_ready";

interface BeginPayload {
  status: RefreshOutcome | "started";
  signature?: string;
  me?: MatchCard;
  candidates?: ({ id: string } & MatchCard)[];
}

export interface RankResult {
  matches: MatchResult[];
  model: string;
  usage: { input: number; cached: number; output: number };
  costUsd: number;
}

/**
 * What goes to PostHog as the generation's input: the rules, and a note in
 * place of the cards. One call carries every available student's card, so
 * the texts themselves stay out of analytics.
 */
export function telemetryInput(
  systemPrompt: string,
  poolSize: number
): { role: string; content: string }[] {
  return [
    { role: "system", content: systemPrompt },
    {
      role: "user",
      content: `[reader card and ${poolSize} candidate cards not logged]`,
    },
  ];
}

/**
 * One model call: the reader's card against the whole pool. Throws on an
 * API error and on an answer that is not the expected shape, so a broken
 * reply is never stored as "nobody fits".
 */
export async function rankPool(args: {
  openai: OpenAI;
  model: string;
  topN: number;
  me: MatchCard;
  pool: PoolEntry[];
  telemetry: AiTelemetryContext;
}): Promise<RankResult> {
  const nonce = newPromptNonce();
  const { message, idMap } = buildMatchInput(args.me, args.pool, nonce);
  const messages = [
    { role: "system" as const, content: buildMatchSystemPrompt(args.topN) },
    { role: "user" as const, content: message },
  ];
  const generation = {
    ...args.telemetry,
    spanName: "find_teammates_rank",
    feature: "matchmaking" as const,
    input: telemetryInput(messages[0].content, args.pool.length),
    stream: false,
  };

  const startedAt = Date.now();
  const latency = () => (Date.now() - startedAt) / 1000;
  let response: Awaited<ReturnType<typeof args.openai.responses.create>>;
  try {
    response = await args.openai.responses.create(
      {
        model: args.model,
        reasoning: { effort: REASONING_EFFORT },
        input: messages,
        text: {
          format: {
            type: "json_schema",
            name: "teammate_matches",
            strict: true,
            schema: MATCH_OUTPUT_JSON_SCHEMA,
          },
        },
      },
      CALL_OPTIONS
    );
  } catch (e) {
    captureAiGeneration({
      ...generation,
      model: args.model,
      output: null,
      usage: { input: 0, cached: 0, output: 0 },
      latencySeconds: latency(),
      error: e,
    });
    throw e;
  }

  const usage = {
    input: response.usage?.input_tokens ?? 0,
    cached: response.usage?.input_tokens_details?.cached_tokens ?? 0,
    output: response.usage?.output_tokens ?? 0,
  };
  const model = response.model ?? args.model;
  let parsed: unknown = null;
  try {
    parsed = JSON.parse(response.output_text || "");
  } catch {
    parsed = null;
  }
  const matches = sanitizeMatches(parsed, idMap, args.topN);
  captureAiGeneration({
    ...generation,
    model,
    output: response.output_text || null,
    usage,
    latencySeconds: latency(),
    ...(matches === null ? { error: "unusable model answer" } : {}),
  });
  if (matches === null) {
    throw new Error("The model returned an answer we could not read");
  }
  return { matches, model, usage, costUsd: estimateCostUsd(model, usage) };
}

/**
 * Recomputes one student's matches if they are due. `admin` must be the
 * service-role client: the match tables and writers are closed to students.
 * A failure after the run was taken marks it failed (stored matches stay)
 * and rethrows.
 */
export async function refreshMatches(
  admin: SupabaseClient,
  userId: string,
  deps: { openai?: OpenAI } = {}
): Promise<RefreshOutcome> {
  const { data, error } = await admin.rpc("teammate_match_begin_v1", {
    p_user_id: userId,
  });
  if (error) throw new Error(`match run could not start: ${error.message}`);
  const begin = data as BeginPayload;
  if (begin.status !== "started") return begin.status;

  try {
    const pool: PoolEntry[] = (begin.candidates ?? []).map(
      ({ id, ...card }) => ({ id, card })
    );
    const settings = await getMatchmakingSettings(admin);
    const ranked: RankResult =
      pool.length === 0 || !begin.me
        ? {
            matches: [],
            model: settings.model,
            usage: { input: 0, cached: 0, output: 0 },
            costUsd: 0,
          }
        : await rankPool({
            openai: deps.openai ?? getOpenAI(),
            model: settings.model,
            topN: settings.topN,
            me: begin.me,
            pool,
            telemetry: {
              distinctId: userId,
              traceId: randomUUID(),
              sessionId: null,
              properties: {
                prompt_version: MATCH_PROMPT_VERSION,
                pool_size: pool.length,
              },
            },
          });

    const { error: finishError } = await admin.rpc("teammate_match_finish_v1", {
      p_user_id: userId,
      p_signature: begin.signature ?? "",
      p_matches: ranked.matches.map((m) => ({
        candidate_id: m.candidateId,
        rank: m.rank,
        strength: m.strength,
        reason: m.reason,
      })),
      p_meta: {
        model: ranked.model,
        prompt_version: MATCH_PROMPT_VERSION,
        input_tokens: ranked.usage.input,
        cached_tokens: ranked.usage.cached,
        output_tokens: ranked.usage.output,
        cost_usd: ranked.costUsd,
      },
    });
    if (finishError) throw new Error(finishError.message);
    return "done";
  } catch (e) {
    const message = e instanceof Error ? e.message : String(e);
    await admin.rpc("teammate_match_fail_v1", {
      p_user_id: userId,
      p_error: message,
    });
    throw e;
  }
}
