import type {
  BackgroundLean,
  HoursPerWeek,
  WorkPlace,
} from "@/lib/validation-schemas";
import type { TeammatePerson } from "@/types/find-teammates";

export interface PeopleFilters {
  lean: BackgroundLean | "all";
  hours: HoursPerWeek | "all";
  place: WorkPlace | "all";
  /** Free text: matched against the name and the four card texts. */
  q: string;
}

export const NO_FILTERS: PeopleFilters = {
  lean: "all",
  hours: "all",
  place: "all",
  q: "",
};

export function filterPeople(
  people: TeammatePerson[],
  f: PeopleFilters
): TeammatePerson[] {
  const q = f.q.trim().toLowerCase();
  return people.filter((p) => {
    if (f.lean !== "all" && p.background_lean !== f.lean) return false;
    if (f.hours !== "all" && p.hours_per_week !== f.hours) return false;
    if (f.place !== "all" && p.work_place !== f.place) return false;
    if (!q) return true;
    return [
      p.name,
      p.background_reason,
      p.bio_energizes,
      p.bio_skills,
      p.bio_gaps,
    ].some((text) => text.toLowerCase().includes(q));
  });
}
