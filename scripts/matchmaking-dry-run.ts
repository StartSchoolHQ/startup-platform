/**
 * Dry run of the Find teammates ranking for one student (writes nothing,
 * captures no telemetry). The pool is every other active student with a
 * founder card, whatever its version, so it works before anyone has
 * rewritten their card.
 *
 *   npm run matchmaking:dry-run -- --email <student email> [--top 5] [--model gpt-5.4-mini]
 */
import { config } from "dotenv";
import { createClient } from "@supabase/supabase-js";
import { getOpenAI } from "../src/lib/ai-review/openai-client";
import { rankPool } from "../src/lib/matchmaking/run";
import { parseMatchmakingSettings } from "../src/lib/matchmaking/settings";
import type { MatchCard, PoolEntry } from "../src/lib/matchmaking/types";

config({ path: ".env.local" });

// Telemetry is off under NODE_ENV=test; a dry run must not log generations.
(process.env as Record<string, string>).NODE_ENV = "test";

function arg(name: string, fallback: string): string {
  const i = process.argv.indexOf(`--${name}`);
  return i >= 0 && process.argv[i + 1] ? process.argv[i + 1] : fallback;
}

const CARD_COLUMNS =
  "user_id, background_lean, background_reason, bio_energizes, bio_skills, bio_gaps, hours_per_week, work_place";

async function main() {
  const email = arg("email", "");
  if (!email) throw new Error("Pass --email <student email>");

  const db = createClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.SUPABASE_SERVICE_ROLE_KEY!,
    { auth: { autoRefreshToken: false, persistSession: false } }
  );

  const { data: users, error: usersErr } = await db
    .from("users")
    .select("id, name, email")
    .eq("status", "active")
    .eq("primary_role", "user")
    .not("email", "like", "test\\_%@test.local");
  if (usersErr) throw usersErr;
  const reader = users.find((u) => u.email === email);
  if (!reader) throw new Error(`No active student with email ${email}`);

  const { data: cards, error: cardsErr } = await db
    .from("founder_profiles")
    .select(CARD_COLUMNS);
  if (cardsErr) throw cardsErr;
  const cardOf = new Map(
    cards.map(({ user_id, ...card }) => [user_id, card as MatchCard])
  );
  const me = cardOf.get(reader.id);
  if (!me) throw new Error(`${email} has no founder card`);

  const nameOf = new Map(users.map((u) => [u.id, u.name ?? u.email]));
  const pool: PoolEntry[] = users
    .filter((u) => u.id !== reader.id && cardOf.has(u.id))
    .map((u) => ({ id: u.id, card: cardOf.get(u.id)! }));

  const { data: row } = await db
    .from("platform_settings")
    .select("value")
    .eq("key", "matchmaking")
    .maybeSingle();
  const settings = parseMatchmakingSettings(row?.value);
  const model = arg("model", settings.model);
  const topN = Number(arg("top", String(settings.topN)));

  const result = await rankPool({
    openai: getOpenAI(),
    model,
    topN,
    me,
    pool,
    telemetry: { distinctId: reader.id, traceId: "dry-run", sessionId: null },
  });

  console.log(`\n${reader.name} (${me.background_lean}) — pool ${pool.length}`);
  console.log(`  skills:      ${me.bio_skills}`);
  console.log(`  looking for: ${me.bio_gaps}\n`);
  for (const m of result.matches) {
    const them = cardOf.get(m.candidateId)!;
    console.log(
      `${m.rank}. [${m.strength}] ${nameOf.get(m.candidateId)} (${them.background_lean})`
    );
    console.log(`   ${m.reason}`);
    console.log(`   their skills: ${them.bio_skills}`);
    console.log(`   they want:    ${them.bio_gaps}\n`);
  }
  if (result.matches.length === 0) console.log("No matches returned.\n");
  console.log(
    `${result.model} · ${result.usage.input} in / ${result.usage.output} out · $${result.costUsd.toFixed(4)}`
  );
}

main().catch((e) => {
  console.error(e instanceof Error ? e.message : e);
  process.exit(1);
});
