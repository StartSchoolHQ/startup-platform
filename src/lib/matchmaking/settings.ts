import type { SupabaseClient } from "@supabase/supabase-js";

/** The founder card format Find teammates needs (hours + work place). */
export const CURRENT_CARD_VERSION = 2;

export interface MatchmakingSettings {
  /** While true, a card older than CURRENT_CARD_VERSION fails the setup gate. */
  cardUpdateRequired: boolean;
  model: string;
  /** How many matches a student is shown. */
  topN: number;
}

export const MATCHMAKING_DEFAULTS: MatchmakingSettings = {
  cardUpdateRequired: false,
  model: "gpt-5.4-mini",
  topN: 5,
};

/** Same defaults-and-fallback shape as `parseAssistantSettings`. */
export function parseMatchmakingSettings(value: unknown): MatchmakingSettings {
  const raw =
    value && typeof value === "object" && !Array.isArray(value)
      ? (value as Record<string, unknown>)
      : {};
  const topN = raw.top_n;
  return {
    cardUpdateRequired:
      typeof raw.card_update_required === "boolean"
        ? raw.card_update_required
        : MATCHMAKING_DEFAULTS.cardUpdateRequired,
    model:
      typeof raw.model === "string" && raw.model.trim()
        ? raw.model
        : MATCHMAKING_DEFAULTS.model,
    topN:
      typeof topN === "number" && Number.isInteger(topN) && topN >= 1
        ? topN
        : MATCHMAKING_DEFAULTS.topN,
  };
}

/** camelCase settings → the snake_case jsonb row `set_platform_setting_v1` stores. */
export function toMatchmakingSettingsRow(
  s: MatchmakingSettings
): Record<string, string | number | boolean> {
  return {
    card_update_required: s.cardUpdateRequired,
    model: s.model,
    top_n: s.topN,
  };
}

export async function getMatchmakingSettings(
  supabase: SupabaseClient
): Promise<MatchmakingSettings> {
  const { data, error } = await supabase
    .from("platform_settings")
    .select("value")
    .eq("key", "matchmaking")
    .maybeSingle();
  if (error) {
    throw new Error(`matchmaking settings unreadable: ${error.message}`);
  }
  return parseMatchmakingSettings(data?.value);
}
