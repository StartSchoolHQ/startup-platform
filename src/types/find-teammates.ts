import type {
  BackgroundLean,
  HoursPerWeek,
  WorkPlace,
} from "@/lib/validation-schemas";

/** A student as `get_find_teammates_v1` returns them (keys as in the RPC). */
export interface TeammatePerson {
  id: string;
  name: string;
  email: string;
  avatar_url: string | null;
  background_lean: BackgroundLean;
  background_reason: string;
  bio_energizes: string;
  bio_skills: string;
  bio_gaps: string;
  hours_per_week: HoursPerWeek | null;
  work_place: WorkPlace | null;
}

export interface TeammateMatch {
  rank: number;
  strength: "strong" | "good";
  reason: string;
  person: TeammatePerson;
}

export interface FindTeammatesData {
  me: { card_ready: boolean; on_team: boolean };
  run: {
    status: "none" | "running" | "done" | "failed";
    finished_at: string | null;
    /** True when the page should ask for a recompute. */
    stale: boolean;
  };
  matches: TeammateMatch[];
  people: TeammatePerson[];
}
