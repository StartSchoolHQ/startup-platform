/**
 * Profile utility functions for handling async trigger operations
 */

import { SupabaseClient } from "@supabase/supabase-js";
import {
  CURRENT_CARD_VERSION,
  getMatchmakingSettings,
} from "@/lib/matchmaking/settings";

interface UserProfile {
  id: string;
  name: string | null;
  avatar_url: string | null;
  email: string;
}

/**
 * Waits for a user profile to exist in public.users table.
 * Handles race condition between auth.users creation and trigger execution.
 *
 * Uses exponential backoff: 50ms, 100ms, 200ms, 400ms, 800ms
 * Total max wait: ~1.5 seconds
 *
 * @param supabase - Supabase client
 * @param userId - User ID to check
 * @returns User profile or null if not found after retries
 */
export async function waitForProfile(
  supabase: SupabaseClient,
  userId: string
): Promise<UserProfile | null> {
  const maxRetries = 5;
  const baseDelay = 50; // Start with 50ms

  for (let attempt = 0; attempt < maxRetries; attempt++) {
    const { data: profile, error } = await supabase
      .from("users")
      .select("id, name, avatar_url, email")
      .eq("id", userId)
      .single();

    // Profile found!
    if (profile && !error) {
      return profile;
    }

    // If error is NOT "not found", something else is wrong
    if (error && error.code !== "PGRST116") {
      console.error("Profile check error:", error);
      return null;
    }

    // Profile not found yet, wait before retrying
    if (attempt < maxRetries - 1) {
      const delay = baseDelay * Math.pow(2, attempt);
      await new Promise((resolve) => setTimeout(resolve, delay));
    }
  }

  // Profile still doesn't exist after retries
  console.warn(
    `Profile not found for user ${userId} after ${maxRetries} attempts`
  );
  return null;
}

/**
 * A profile is complete when the user has a display name AND an avatar.
 * Both are collected on /profile/setup.
 */
export function isProfileComplete(
  profile: Pick<UserProfile, "name" | "avatar_url"> | null
): boolean {
  return !!profile?.name?.trim() && !!profile?.avatar_url?.trim();
}

/** True when the user has saved a founder card (profile setup step 2). */
export async function hasFounderCard(
  supabase: SupabaseClient,
  userId: string
): Promise<boolean> {
  const { data } = await supabase
    .from("founder_profiles")
    .select("user_id")
    .eq("user_id", userId)
    .maybeSingle();
  return !!data;
}

/**
 * Where the user's founder card stands:
 *   "none"     — no card yet (first sign-in, normal two-step setup)
 *   "outdated" — an old-format card while admins require the new one
 *   "current"  — nothing to do
 * The settings row is only read for an old card, so the common case stays
 * one query.
 */
export type FounderCardState = "none" | "outdated" | "current";

export async function getFounderCardState(
  supabase: SupabaseClient,
  userId: string
): Promise<FounderCardState> {
  const { data } = await supabase
    .from("founder_profiles")
    .select("card_version")
    .eq("user_id", userId)
    .maybeSingle();
  if (!data) return "none";
  if ((data.card_version ?? 1) >= CURRENT_CARD_VERSION) return "current";
  try {
    const settings = await getMatchmakingSettings(supabase);
    return settings.cardUpdateRequired ? "outdated" : "current";
  } catch {
    // An unreadable settings row must never lock people out of the dashboard.
    return "current";
  }
}

/**
 * Full setup gate: name + avatar on public.users AND a founder card that is
 * current. Used by /auth/callback, dashboard/layout.tsx and /profile/setup.
 */
export async function isSetupComplete(
  supabase: SupabaseClient,
  userId: string,
  profile: Pick<UserProfile, "name" | "avatar_url"> | null
): Promise<boolean> {
  if (!isProfileComplete(profile)) return false;
  return (await getFounderCardState(supabase, userId)) === "current";
}
