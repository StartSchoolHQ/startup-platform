import { NextResponse } from "next/server";
import * as Sentry from "@sentry/nextjs";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { flushAiTelemetry } from "@/lib/ai/telemetry";
import { refreshMatches } from "@/lib/matchmaking/run";

export const maxDuration = 60;

/**
 * Recomputes the signed-in student's teammate matches when they are due.
 * No body: a caller can only ever refresh their own. The gates (page open,
 * card current, not already running, actually stale) live in
 * `teammate_match_begin_v1`, so calling this in a loop costs nothing.
 */
export async function POST() {
  const supabase = await createClient();
  const {
    data: { user },
    error: authError,
  } = await supabase.auth.getUser();
  if (authError || !user) {
    return NextResponse.json({ error: "Sign in first." }, { status: 401 });
  }

  try {
    const outcome = await refreshMatches(createAdminClient(), user.id);
    if (outcome === "closed") {
      return NextResponse.json(
        { error: "Find teammates is not open yet." },
        { status: 403 }
      );
    }
    if (outcome === "card_not_ready") {
      return NextResponse.json(
        { error: "Update your founder card to get matches." },
        { status: 409 }
      );
    }
    return NextResponse.json({ status: outcome });
  } catch (e) {
    Sentry.captureException(e);
    return NextResponse.json(
      {
        error: "We couldn't work out your matches. Try again in a minute.",
      },
      { status: 502 }
    );
  } finally {
    await flushAiTelemetry();
  }
}
