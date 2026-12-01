import type {
  BackgroundLean,
  HoursPerWeek,
  WorkPlace,
} from "@/lib/validation-schemas";

/** A founder card as the model sees it: no name, no email. */
export interface MatchCard {
  background_lean: BackgroundLean;
  background_reason: string;
  bio_energizes: string;
  bio_skills: string;
  bio_gaps: string;
  hours_per_week: HoursPerWeek | null;
  work_place: WorkPlace | null;
}

/** One candidate in the pool, keyed by `users.id`. */
export interface PoolEntry {
  id: string;
  card: MatchCard;
}

export type MatchStrength = "strong" | "good";

export interface MatchResult {
  candidateId: string;
  rank: number;
  strength: MatchStrength;
  reason: string;
}
