/**
 * DB round-trip for the Find teammates RPCs. Creates five auth users
 * (test_ftm_*@test.local) with founder cards and one "[TEST]" team, drives
 * the page reader as signed-in users and the match writers as the service
 * role, and deletes every row it created. Runs against the production
 * project. Team Journey is off there, so the "open" cases use a test admin.
 */
import { afterAll, beforeAll, describe, expect, it } from "vitest";
import { createClient, type SupabaseClient } from "@supabase/supabase-js";

const url = process.env.NEXT_PUBLIC_SUPABASE_URL!;
const serviceKey = process.env.SUPABASE_SERVICE_ROLE_KEY!;
const anonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!;
const STAMP = Date.now();
const PASSWORD = `Test-${crypto.randomUUID()}`;
const email = (tag: string) => `test_ftm_${STAMP}_${tag}@test.local`;

type Page = {
  me: { card_ready: boolean; on_team: boolean };
  run: { status: string; finished_at: string | null; stale: boolean };
  matches: {
    rank: number;
    strength: string;
    reason: string;
    person: { id: string };
  }[];
  people: { id: string; email: string }[];
};

let admin: SupabaseClient;
let asA: SupabaseClient;
let asB: SupabaseClient;
const ids: Record<"a" | "b" | "c" | "d" | "e", string> = {
  a: "",
  b: "",
  c: "",
  d: "",
  e: "",
};
/** Every auth user this run created, so a failed setup still cleans up. */
const created: string[] = [];
let teamId: string | null = null;
let signature = "";

async function deleteUserRows(id: string): Promise<void> {
  await admin.from("teammate_matches").delete().eq("user_id", id);
  await admin.from("teammate_matches").delete().eq("candidate_id", id);
  await admin.from("teammate_match_runs").delete().eq("user_id", id);
  await admin.from("team_members").delete().eq("user_id", id);
  await admin.from("teams").delete().eq("founder_id", id);
  await admin.from("founder_profiles").delete().eq("user_id", id);
  await admin.from("notifications").delete().eq("user_id", id);
  await admin.from("users").delete().eq("id", id);
  const { error } = await admin.auth.admin.deleteUser(id);
  if (error) throw error;
}

async function purgeOrphans(): Promise<void> {
  const { data, error } = await admin.auth.admin.listUsers({ perPage: 1000 });
  if (error) throw error;
  for (const u of data.users.filter((x) => x.email?.startsWith("test_ftm_"))) {
    await deleteUserRows(u.id);
  }
}

async function createUser(
  tag: string,
  role: "user" | "admin",
  cardVersion: number
): Promise<string> {
  const { data, error } = await admin.auth.admin.createUser({
    email: email(tag),
    password: PASSWORD,
    email_confirm: true,
  });
  if (error) throw error;
  const id = data.user.id;
  created.push(id);
  const { error: upsertErr } = await admin.from("users").upsert({
    id,
    name: `test_ftm_${tag}`,
    email: email(tag),
    primary_role: role,
    status: "active",
  });
  if (upsertErr) throw upsertErr;
  const { error: cardErr } = await admin.from("founder_profiles").insert({
    user_id: id,
    background_lean: "both",
    background_reason: `test_ftm ${tag} background reason text`,
    bio_energizes: `test_ftm ${tag} what gives me energy text`,
    bio_skills: `test_ftm ${tag} skills: sales, pitching, design`,
    bio_gaps: `test_ftm ${tag} looking for: backend, fundraising`,
    hours_per_week: cardVersion >= 2 ? "20_40" : null,
    work_place: cardVersion >= 2 ? "hybrid" : null,
    card_version: cardVersion,
  });
  if (cardErr) throw cardErr;
  return id;
}

async function signIn(tag: string): Promise<SupabaseClient> {
  const client = createClient(url, anonKey, {
    auth: { autoRefreshToken: false, persistSession: false },
  });
  const { error } = await client.auth.signInWithPassword({
    email: email(tag),
    password: PASSWORD,
  });
  if (error) throw error;
  return client;
}

async function page(): Promise<Page> {
  const { data, error } = await asA.rpc("get_find_teammates_v1");
  if (error) throw error;
  return data as Page;
}

beforeAll(async () => {
  admin = createClient(url, serviceKey, {
    auth: { autoRefreshToken: false, persistSession: false },
  });
  await purgeOrphans();
  ids.a = await createUser("a", "admin", 2);
  ids.b = await createUser("b", "user", 2);
  ids.c = await createUser("c", "user", 2);
  ids.d = await createUser("d", "user", 2);
  ids.e = await createUser("e", "user", 1);
  asA = await signIn("a");
  asB = await signIn("b");
});

afterAll(async () => {
  for (const id of created) await deleteUserRows(id);
  const { data } = await admin
    .from("users")
    .select("id")
    .like("email", "test\\_ftm\\_%");
  expect(data ?? []).toHaveLength(0);
});

describe("get_find_teammates_v1", () => {
  it("is closed for a student while Team Journey is off", async () => {
    const { data: journeys } = await admin
      .from("platform_settings")
      .select("value")
      .eq("key", "journeys")
      .single();
    if ((journeys?.value as { team_journey?: boolean }).team_journey) return;
    const { data, error } = await asB.rpc("get_find_teammates_v1");
    expect(data).toBeNull();
    expect(error?.message).toMatch(/find_teammates_closed/);
  });

  it("lists v2 teamless students and skips v1 cards and self", async () => {
    const p = await page();
    const listed = p.people.map((x) => x.id);
    expect(listed).toEqual(expect.arrayContaining([ids.b, ids.c, ids.d]));
    expect(listed).not.toContain(ids.a);
    expect(listed).not.toContain(ids.e);
    expect(p.me).toEqual({ card_ready: true, on_team: false });
    expect(p.run).toEqual({ status: "none", finished_at: null, stale: true });
    expect(p.matches).toEqual([]);
  });
});

describe("match run writers", () => {
  it("begin takes the run once and never hands out names or emails", async () => {
    const first = await admin.rpc("teammate_match_begin_v1", {
      p_user_id: ids.a,
    });
    expect(first.error).toBeNull();
    const payload = first.data as {
      status: string;
      signature: string;
      me: Record<string, unknown>;
      candidates: Record<string, unknown>[];
    };
    expect(payload.status).toBe("started");
    signature = payload.signature;
    expect(payload.candidates.map((c) => c.id)).toEqual(
      expect.arrayContaining([ids.b, ids.c, ids.d])
    );
    const text = JSON.stringify(payload);
    expect(text).not.toMatch(/"name"|"email"|@test\.local/);

    const second = await admin.rpc("teammate_match_begin_v1", {
      p_user_id: ids.a,
    });
    expect((second.data as { status: string }).status).toBe("in_progress");
  });

  it("finish stores matches and they come back ranked", async () => {
    const { error } = await admin.rpc("teammate_match_finish_v1", {
      p_user_id: ids.a,
      p_signature: signature,
      p_matches: [
        { candidate_id: ids.b, rank: 1, strength: "strong", reason: "r-b" },
        { candidate_id: ids.c, rank: 2, strength: "good", reason: "r-c" },
      ],
      p_meta: {
        model: "test-model",
        prompt_version: "test",
        input_tokens: 10,
        cached_tokens: 0,
        output_tokens: 5,
        cost_usd: 0.001,
      },
    });
    expect(error).toBeNull();
    const p = await page();
    expect(
      p.matches.map((m) => [m.rank, m.strength, m.reason, m.person.id])
    ).toEqual([
      [1, "strong", "r-b", ids.b],
      [2, "good", "r-c", ids.c],
    ]);
    const listed = p.people.map((x) => x.id);
    expect(listed).not.toContain(ids.b);
    expect(listed).not.toContain(ids.c);
    expect(listed).toContain(ids.d);
    expect(p.run.status).toBe("done");
    expect(p.run.stale).toBe(false);

    const again = await admin.rpc("teammate_match_begin_v1", {
      p_user_id: ids.a,
    });
    expect((again.data as { status: string }).status).toBe("fresh");
  });

  it("a matched student who joins a team disappears", async () => {
    const { data: team, error: teamErr } = await admin
      .from("teams")
      .insert({
        name: `[TEST] ftm ${STAMP}`,
        description: "test_ftm team",
        founder_id: ids.d,
        member_count: 2,
      })
      .select("id")
      .single();
    if (teamErr) throw teamErr;
    teamId = team.id;
    const { error: memberErr } = await admin.from("team_members").insert([
      { team_id: teamId, user_id: ids.d, team_role: "founder" },
      { team_id: teamId, user_id: ids.b, team_role: "member" },
    ]);
    if (memberErr) throw memberErr;

    const p = await page();
    expect(p.matches.map((m) => m.person.id)).toEqual([ids.c]);
    const listed = p.people.map((x) => x.id);
    expect(listed).not.toContain(ids.b);
    expect(listed).not.toContain(ids.d);
  });

  it("an edit of the reader's own card makes the run stale", async () => {
    const { error } = await admin
      .from("founder_profiles")
      .update({ bio_skills: "test_ftm a skills, edited after the run" })
      .eq("user_id", ids.a);
    if (error) throw error;
    expect((await page()).run.stale).toBe(true);
  });

  it("fail keeps the stored matches", async () => {
    const begin = await admin.rpc("teammate_match_begin_v1", {
      p_user_id: ids.a,
    });
    expect((begin.data as { status: string }).status).toBe("started");
    const { error } = await admin.rpc("teammate_match_fail_v1", {
      p_user_id: ids.a,
      p_error: "boom",
    });
    expect(error).toBeNull();
    const p = await page();
    expect(p.run.status).toBe("failed");
    expect(p.run.stale).toBe(false);
    expect(p.matches.map((m) => m.person.id)).toEqual([ids.c]);
  });

  it("a late finish or fail leaves a closed run alone", async () => {
    const finish = await admin.rpc("teammate_match_finish_v1", {
      p_user_id: ids.a,
      p_signature: "late",
      p_matches: [],
      p_meta: { model: "late-model" },
    });
    expect(finish.error).toBeNull();
    const fail = await admin.rpc("teammate_match_fail_v1", {
      p_user_id: ids.a,
      p_error: "late",
    });
    expect(fail.error).toBeNull();

    const { data: run } = await admin
      .from("teammate_match_runs")
      .select("status, error, model")
      .eq("user_id", ids.a)
      .single();
    expect(run).toEqual({
      status: "failed",
      error: "boom",
      model: "test-model",
    });
    const { data: stored } = await admin
      .from("teammate_matches")
      .select("candidate_id")
      .eq("user_id", ids.a);
    expect(stored).toHaveLength(2);
  });

  it("a card cannot claim version 2 without hours and work place", async () => {
    const { error } = await asB
      .from("founder_profiles")
      .update({ hours_per_week: null, card_version: 2 })
      .eq("user_id", ids.b);
    expect(error?.message).toMatch(/founder_profiles_v2_complete/);
  });

  it("is closed for a caller whose account is not active", async () => {
    const { error: archiveErr } = await admin
      .from("users")
      .update({ status: "archived" })
      .eq("id", ids.a);
    if (archiveErr) throw archiveErr;
    try {
      const { data, error } = await asA.rpc("get_find_teammates_v1");
      expect(data).toBeNull();
      expect(error?.message).toMatch(/find_teammates_closed/);
    } finally {
      await admin.from("users").update({ status: "active" }).eq("id", ids.a);
    }
  });

  it("stops starting runs after 20 in one day", async () => {
    const { error: setErr } = await admin
      .from("teammate_match_runs")
      .update({
        runs_today: 20,
        runs_day: new Date().toISOString().slice(0, 10),
      })
      .eq("user_id", ids.a);
    if (setErr) throw setErr;
    const capped = await admin.rpc("teammate_match_begin_v1", {
      p_user_id: ids.a,
    });
    expect((capped.data as { status: string }).status).toBe("capped");

    // A new day starts the count again.
    await admin
      .from("teammate_match_runs")
      .update({ runs_day: "2026-01-01" })
      .eq("user_id", ids.a);
    const next = await admin.rpc("teammate_match_begin_v1", {
      p_user_id: ids.a,
    });
    expect((next.data as { status: string }).status).toBe("started");
    const { data: run } = await admin
      .from("teammate_match_runs")
      .select("runs_today")
      .eq("user_id", ids.a)
      .single();
    expect(run?.runs_today).toBe(1);
  });

  it("students cannot touch the tables or the service functions", async () => {
    const table = await asB.from("teammate_matches").select("user_id");
    expect(table.error?.message).toMatch(/permission denied/i);
    const fn = await asB.rpc("teammate_match_begin_v1", { p_user_id: ids.b });
    expect(fn.error?.message).toMatch(/permission denied/i);
  });
});
