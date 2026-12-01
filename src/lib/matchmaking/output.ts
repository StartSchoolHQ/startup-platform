import { z } from "zod";
import type { MatchResult } from "./types";

const MAX_REASON_CHARS = 400;

export const MatchOutputSchema = z.object({
  matches: z.array(
    z.object({
      id: z.string(),
      strength: z.enum(["strong", "good"]),
      reason: z.string(),
    })
  ),
});

/** The same shape as a strict JSON schema for the Responses API. */
export const MATCH_OUTPUT_JSON_SCHEMA = {
  type: "object",
  additionalProperties: false,
  required: ["matches"],
  properties: {
    matches: {
      type: "array",
      items: {
        type: "object",
        additionalProperties: false,
        required: ["id", "strength", "reason"],
        properties: {
          id: { type: "string" },
          strength: { type: "string", enum: ["strong", "good"] },
          reason: { type: "string" },
        },
      },
    },
  },
} as const;

/**
 * A reason is model text shaped by other students' cards and shown to the
 * reader, so it is stored as one plain line: no links, no email addresses.
 * (The page renders it as text, never as HTML or Markdown.)
 */
function cleanReason(text: string): string {
  return text
    .replace(/\[([^\]]*)\]\([^)]*\)/g, "$1")
    .replace(/\bhttps?:\/\/\S+/gi, "")
    .replace(/\bwww\.\S+/gi, "")
    .replace(/\S+@\S+\.\S+/g, "")
    .replace(/\s+/g, " ")
    .trim()
    .slice(0, MAX_REASON_CHARS);
}

/**
 * Turns the model's answer into storable matches. Labels that are not in
 * the pool, repeats and anything past `topN` are dropped; ranks are
 * reassigned 1…n in the model's order. Returns null when the answer is not
 * the expected shape at all (an error), and [] when the model found nobody
 * (a real answer).
 */
export function sanitizeMatches(
  raw: unknown,
  idMap: Map<string, string>,
  topN: number
): MatchResult[] | null {
  const parsed = MatchOutputSchema.safeParse(raw);
  if (!parsed.success) return null;

  const seen = new Set<string>();
  const results: MatchResult[] = [];
  for (const item of parsed.data.matches) {
    const candidateId = idMap.get(item.id.trim());
    const reason = cleanReason(item.reason);
    if (!candidateId || seen.has(candidateId) || !reason) continue;
    seen.add(candidateId);
    results.push({
      candidateId,
      rank: results.length + 1,
      strength: item.strength,
      reason,
    });
    if (results.length >= topN) break;
  }
  return results;
}
