import type {
  BackgroundLean,
  FounderCardInput,
  HoursPerWeek,
  WorkPlace,
} from "@/lib/validation-schemas";

/**
 * Copy for the founder card (profile setup step 2 and the Account page).
 * Wording rewritten on 2026-12-01 for Find teammates: every question has a
 * helper and an example, and two choice questions were added. A card saved
 * through this form is version 2.
 */
export { CURRENT_CARD_VERSION } from "@/lib/matchmaking/settings";

/** The free-text questions. */
export type FounderCardField =
  "background_reason" | "bio_energizes" | "bio_skills" | "bio_gaps";

/** The single-choice questions. */
export type FounderCardChoice = Exclude<
  keyof FounderCardInput,
  FounderCardField
>;

export interface FounderCardTextField {
  key: FounderCardField;
  label: string;
  helper: string;
  example: string;
  rows: number;
}

export interface ChoiceOption<T extends string> {
  value: T;
  label: string;
  hint?: string;
}

export const BACKGROUND_SECTION = {
  title: "Your background",
  intro: "Pick what's true today, not what you'd like to be. Teams need both.",
  leanLabel: "Are you more tech or business right now? *",
} as const;

export const BIO_SECTION = {
  title: "Your founder bio",
  intro:
    "What gives you energy, the skills you bring and the skills you're looking for. This is what we use to suggest teammates.",
  footer:
    "Your top skills and the skills you're looking for use the same format on purpose: one student's skills are matched against another's wish list.",
} as const;

export const WORK_SECTION = {
  title: "How you work",
  intro: "Two quick answers so we suggest people who can work the way you do.",
  placeLabel: "Where do you prefer to work? *",
  hoursLabel: "How many hours a week can you commit to a startup? *",
  hoursHelper:
    "Be realistic. Matching people with similar availability prevents most team breakups.",
} as const;

export const LEANS: ChoiceOption<BackgroundLean>[] = [
  { value: "tech", label: "Tech", hint: "Building, engineering, product" },
  { value: "business", label: "Business", hint: "Market, sales, operations" },
  { value: "both", label: "Both", hint: "Building and selling" },
];

export const WORK_PLACE_LABELS: Record<WorkPlace, string> = {
  on_site: "On-site",
  remote: "Remote",
  hybrid: "Hybrid",
};

export const HOURS_LABELS: Record<HoursPerWeek, string> = {
  under_10: "Under 10",
  "10_20": "10–20",
  "20_40": "20–40",
  "40_plus": "40+",
};

export const WORK_PLACE_OPTIONS: ChoiceOption<WorkPlace>[] = (
  Object.keys(WORK_PLACE_LABELS) as WorkPlace[]
).map((value) => ({ value, label: WORK_PLACE_LABELS[value] }));

export const HOURS_OPTIONS: ChoiceOption<HoursPerWeek>[] = (
  Object.keys(HOURS_LABELS) as HoursPerWeek[]
).map((value) => ({ value, label: HOURS_LABELS[value] }));

export const BACKGROUND_FIELD: FounderCardTextField = {
  key: "background_reason",
  label: "What experience makes you say that? *",
  helper:
    "Name concrete roles, projects or things you've built or sold. One or two sentences.",
  example:
    "Ran sales for a 5-person e-commerce startup for 2 years, and organised two student events with 200+ attendees.",
  rows: 3,
};

export const BIO_FIELDS: FounderCardTextField[] = [
  {
    key: "bio_energizes",
    label: "What kind of work gives you energy? *",
    helper:
      "Describe the tasks or situations where you do your best work, not general values.",
    example:
      "Talking to customers and turning messy feedback into a clear plan. Setting goals and keeping a team moving towards them.",
    rows: 3,
  },
  {
    key: "bio_skills",
    label: "Your top skills (3–5) *",
    helper:
      'List specific skills, separated by commas. Skip soft traits like "hard-working".',
    example:
      "B2B sales, social media marketing, project management, pitching, Excel financial models",
    rows: 2,
  },
  {
    key: "bio_gaps",
    label: "Skills you're looking for in a co-founder (3–5) *",
    helper:
      "List the skills your team would be missing without them, in the same format as above.",
    example: "Full-stack development, UI/UX design, fundraising",
    rows: 2,
  },
];
