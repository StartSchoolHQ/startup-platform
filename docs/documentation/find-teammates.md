# Find teammates

A read-only page (`/dashboard/find-teammates`) that suggests students without
a team to talk to, with a model-written reason for each, and lets every
student browse the rest. Students reach out by email and team up through the
existing create-team + invite flow. Nothing on the page writes to teams.

Built 2026-12-01. Design: `docs/internal/superpowers/specs/2026-12-01-find-teammates-design.md`.

## Switches

| Switch | Where | Effect |
| --- | --- | --- |
| Team Journey | Admin → Settings → Programme phase | The page and its sidebar entry exist only while it is on. Admins always see them. |
| Require everyone to update their founder card | Admin → Settings → Find teammates | While on, anyone with an old-format card is sent once to `/profile/setup` ("Update your founder card", answers pre-filled). |

Settings row: `platform_settings.matchmaking` =
`{ card_update_required, model, top_n }` (defaults `false`, `gpt-5.4-mini`, `5`).
`model` and `top_n` have no UI; change them with `set_platform_setting_v1`.

## Founder card

`founder_profiles` gained `hours_per_week` (`under_10 | 10_20 | 20_40 | 40_plus`),
`work_place` (`on_site | remote | hybrid`) and `card_version` (1 = old format,
2 = saved through the current form). Constraint `founder_profiles_v2_complete`:
a version 2 card must have both new answers. Copy lives in
`src/components/profile/founder-card-copy.ts`; the same form serves setup and
the Account page.

## Who is suggested

An active student (`primary_role = 'user'`) with a version 2 card and no open
membership on an active team, other than the reader. Checked on every read, so
someone who joins a team disappears at once. Test accounts
(`test_%@test.local`) are only ever shown to other test accounts.

**Test flag (added 2026-12-01, on):** while `platform_settings.matchmaking_test`
is `{"include_admins": true}`, admins who meet every other rule are suggested
too. Set it to `false` or delete the row before students get the page.

## How matches are computed

On page visit, not on a schedule:

1. `get_find_teammates_v1()` returns the page in one call: `me`, `run`
   (`status`, `finished_at`, `stale`), stored `matches`, and `people`.
2. When `run.stale` is true the page POSTs `/api/matchmaking/refresh`.
3. The route calls `teammate_match_begin_v1` (service role), which decides
   whether a run may start, then makes one OpenAI call with the reader's card
   and every candidate's card, and stores the result with
   `teammate_match_finish_v1`. A failure is recorded with
   `teammate_match_fail_v1`; previously stored matches stay.

Matches are recomputed when there is no run yet, when the reader's own card
changed after the last run, or when the pool changed and the last run is over
an hour old. At most 20 runs per student per day; past that the route answers
`capped`, stored matches keep showing, and Try again says to come back
tomorrow. A run that never reports back reads as failed after 2 minutes.
`teammate_match_finish_v1` and `_fail_v1` only act on a run that is still
`running`, so a late answer cannot overwrite a run that already closed.

Cost, measured on real cards 2026-12-01: about 10k input tokens and $0.04 per
run with a pool of 62.

## What the model sees

- Cards only, under labels `c01`, `c02`, …: never names, emails or user ids.
- Card texts sit in nonce-delimited data blocks and are treated as data.
- The answer is validated (`src/lib/matchmaking/output.ts`): unknown labels,
  repeats and anything past `top_n` are dropped; reasons are stored as one
  plain line with links and email addresses removed.
- PostHog gets one `$ai_generation` per run (feature `matchmaking`) with the
  rules and the answer, not the card texts.

Prompt: `src/lib/matchmaking/prompt.ts` (`MATCH_PROMPT_VERSION`). To judge a
prompt change against real cards without saving anything:

```bash
npm run matchmaking:dry-run -- --email <student email> [--top 5] [--model gpt-5.4-mini]
```

## Database objects

Migrations `find_teammates_v1`, `find_teammates_v1_1_hardening`,
`find_teammates_v1_2_daily_cap`, `find_teammates_v1_3_admin_test_pool`,
`find_teammates_v1_4_run_guards` (files `20261201123918_*`, `20261201124347_*`,
`20261201125317_*`, `20261201145531_*`, `20261202155010_*`).

- Tables `teammate_matches`, `teammate_match_runs`: RLS on, no policies, no
  anon/authenticated privileges.
- `get_find_teammates_v1()`: authenticated + service_role.
- `teammate_match_begin_v1`, `_finish_v1`, `_fail_v1` and the `_teammate_*` /
  `_find_teammates_open_v1` helpers: service_role only.

## Tests

`tests/matchmaking/` (RPC round-trip against the database with `test_ftm_*`
users that are removed afterwards, prompt, output validation, refresh logic,
filters, settings), `tests/profile/founder-card-schema.test.ts`,
`tests/auth/profile-utils.test.ts`.
