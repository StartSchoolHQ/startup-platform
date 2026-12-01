import { z } from "zod";

// ============================================
// API REQUEST SCHEMAS
// ============================================

/**
 * Support ticket validation schema
 */
export const SupportTicketSchema = z.object({
  priority: z.enum(["low", "medium", "high", "critical"], {
    message: "Priority must be low, medium, high, or critical",
  }),
  category: z.string().min(1, "Category is required").max(50),
  title: z.string().min(1, "Title is required").max(100),
  description: z
    .string()
    .min(10, "Description must be at least 10 characters")
    .max(2000, "Description must be at most 2000 characters"),
});

export type SupportTicketData = z.infer<typeof SupportTicketSchema>;

/** Student proposal for a new My Journey task (mirrors suggest_task_v1). */
export const TaskSuggestionSchema = z.object({
  achievementId: z.string().uuid("Pick a phase from the list."),
  title: z
    .string()
    .trim()
    .min(5, "Title must be 5–80 characters.")
    .max(80, "Title must be 5–80 characters."),
  description: z
    .string()
    .trim()
    .min(10, "Description must be 10–300 characters.")
    .max(300, "Description must be 10–300 characters."),
});

export type TaskSuggestionInput = z.infer<typeof TaskSuggestionSchema>;

// ============================================
// FORM SCHEMAS
// ============================================

/**
 * Weekly report validation schema (team context)
 * Updated 2026-01-29:
 * - Blockers section now optional single field
 * - Commitment explanation optional & conditional (only for in_progress/not_done)
 * - nextWeekPriority replaced with nextWeekCommitments array
 * - Min chars reduced to 5-10 for required fields
 */
export const WeeklyReportSchema = z
  .object({
    // Q1: This week's commitments - explanation is optional
    commitments: z
      .array(
        z.object({
          text: z.string().min(5, "Commitment must be at least 5 characters"),
          status: z.enum(["completed", "in_progress", "not_done"]),
          explanation: z.string().optional(),
        })
      )
      .refine(
        (commitments) => commitments.some((c) => c.text.trim().length >= 5),
        { message: "At least one commitment is required" }
      ),
    // Q2: Blockers - optional single field
    blockers: z.string().optional(),
    // Q3: Meetings + conditional fields
    meetingsHeld: z.number().int().min(0, "Meetings held cannot be negative"),
    keyInsight: z.string().optional(),
    mostImportantOutcome: z.string().optional(),
    measurableProgress: z
      .string()
      .min(5, "Measurable progress must be at least 5 characters"),
    biggestAchievement: z
      .string()
      .min(5, "Achievement must be at least 5 characters"),
    achievementImpact: z
      .string()
      .min(5, "Achievement impact must be at least 5 characters"),
    // Q6: Commitments for next week
    nextWeekCommitments: z
      .array(z.string())
      .refine((commitments) => commitments.some((c) => c.trim().length >= 5), {
        message: "At least one commitment for next week is required",
      }),
    teamRecognition: z.string().optional(),
    alignmentScore: z.number().int().min(1).max(10),
    alignmentReason: z
      .string()
      .min(5, "Alignment reason must be at least 5 characters"),
  })
  .refine(
    (data) => {
      if (data.meetingsHeld > 0) {
        return (
          (data.keyInsight?.trim().length ?? 0) >= 5 &&
          (data.mostImportantOutcome?.trim().length ?? 0) >= 5
        );
      }
      return true;
    },
    {
      message:
        "Key insight and most important outcome are required when meetings > 0",
      path: ["keyInsight"],
    }
  );

export type WeeklyReportFormData = z.infer<typeof WeeklyReportSchema>;

/**
 * Individual (My Journey) weekly report — the four questions kept from the
 * team form (#1, #2, #6, #8). Callers strip blank rows with
 * `normalizeIndividualReport` before parsing; the RPC re-validates with the
 * same rules and messages.
 */
export const IndividualWeeklyReportSchema = z.object({
  commitments: z
    .array(
      z.object({
        text: z.string().min(5, "Commitment must be at least 5 characters"),
        status: z.enum(["completed", "in_progress", "not_done"]),
        explanation: z.string().optional(),
      })
    )
    .min(1, "At least one commitment is required"),
  blockers: z.string().optional(),
  nextWeekCommitments: z
    .array(
      z.string().min(5, "Next week commitment must be at least 5 characters")
    )
    .min(1, "At least one commitment for next week is required"),
  alignmentScore: z
    .number()
    .int()
    .min(1, "Alignment score must be a whole number between 1 and 10")
    .max(10, "Alignment score must be a whole number between 1 and 10"),
  alignmentReason: z
    .string()
    .min(5, "Alignment reason must be at least 5 characters"),
});

export type IndividualWeeklyReportFormData = z.infer<
  typeof IndividualWeeklyReportSchema
>;

/**
 * Client meeting validation schema
 * Updated 2026-01-20:
 * - Min chars reduced to 5 (3 for role)
 * - clientResponsibilities and segmentRelevance now optional
 * - Added meetingDate for backdate support
 * - User-friendly error messages
 */
export const ClientMeetingSchema = z.object({
  clientName: z
    .string()
    .min(1, "Please enter the client or company name")
    .min(2, "Client name is too short (minimum 2 characters)")
    .trim(),
  responsibleUserId: z
    .string()
    .min(1, "Please select who conducted this meeting"),
  meetingDate: z.string().min(1, "Please select when the meeting took place"),
  // Q1: Who & relevance
  clientRole: z
    .string()
    .min(1, "Please enter the client's role")
    .min(3, "Role is too short (minimum 3 characters)"),
  clientResponsibilities: z
    .string()
    .min(5, "If provided, responsibilities should be at least 5 characters")
    .optional()
    .or(z.literal("")),
  segmentRelevance: z
    .string()
    .min(5, "If provided, segment relevance should be at least 5 characters")
    .optional()
    .or(z.literal("")),
  // Q2: Goal & assumptions (combined into single field)
  meetingGoal: z
    .string()
    .min(1, "Please describe the meeting goal and assumptions you tested")
    .min(
      5,
      "Meeting goal is too short - please provide more detail (minimum 5 characters)"
    ),
  assumptionsTested: z
    .string()
    .min(5, "If provided, assumptions should be at least 5 characters")
    .optional()
    .or(z.literal("")),
  // Q3: Feedback
  clientFeedback: z
    .string()
    .min(1, "Please describe what feedback the client gave")
    .min(
      5,
      "Client feedback is too short - what did they say? (minimum 5 characters)"
    ),
  feedbackValidation: z
    .string()
    .min(5, "If provided, validation feedback should be at least 5 characters")
    .optional()
    .or(z.literal("")),
  feedbackChallenges: z
    .string()
    .min(5, "If provided, challenges feedback should be at least 5 characters")
    .optional()
    .or(z.literal("")),
  // Q4: Main learnings
  mainLearnings: z
    .string()
    .min(1, "Please share what you learned from this meeting")
    .min(
      5,
      "Main learnings is too short - what insights did you gain? (minimum 5 characters)"
    ),
  // Q5: Next steps
  nextStepsClient: z
    .string()
    .min(1, "Please describe the next steps agreed with the client")
    .min(
      5,
      "Next steps is too short - what was agreed? (minimum 5 characters)"
    ),
  interestLevel: z
    .string()
    .min(1, "Please select the client's level of interest"),
  // Q6: Internal actions
  internalActions: z
    .string()
    .min(1, "Please describe what your team will do next")
    .min(
      5,
      "Internal actions is too short - what will you do? (minimum 5 characters)"
    ),
  actionDeadline: z
    .string()
    .min(1, "Please set a deadline for the action items"),
  actionResponsible: z
    .string()
    .min(1, "Please select who is responsible for follow-up"),
  // Q7: Team improvements (optional)
  teamImprovements: z.string().optional(),
});

export type ClientMeetingFormData = z.infer<typeof ClientMeetingSchema>;

// ============================================
// ADMIN API VALIDATION SCHEMAS
// ============================================

/**
 * UUID validation helper
 */
export const UUIDSchema = z.string().uuid("Invalid UUID format");

/**
 * Admin team update schema
 */
export const AdminTeamUpdateSchema = z.object({
  name: z.string().min(1, "Team name is required").max(100).optional(),
  description: z.string().max(500).optional(),
  website: z.string().url("Invalid URL format").max(255).optional(),
  status: z.enum(["active", "inactive", "pending"]).optional(),
  team_points: z.number().int().min(0).optional(),
  strikes_count: z.number().int().min(0).max(3).optional(),
});

export type AdminTeamUpdate = z.infer<typeof AdminTeamUpdateSchema>;

/**
 * Admin user update schema
 */
export const AdminUserUpdateSchema = z.object({
  name: z.string().min(1, "Name is required").max(100).optional(),
  email: z.string().email("Invalid email address").optional(),
  primary_role: z.enum(["student", "admin"]).optional(),
  secondary_roles: z.array(z.string()).optional(),
  balance: z.number().min(0).optional(),
  total_points: z.number().int().min(0).optional(),
});

export type AdminUserUpdate = z.infer<typeof AdminUserUpdateSchema>;

// ============================================
// JSONB FIELD SCHEMAS
// ============================================

/**
 * Peer review history entry schema
 * Validates the structure written by add_peer_review_history_entry RPC
 */
export const peerReviewHistoryEntrySchema = z.object({
  timestamp: z.string(),
  event_type: z.string(),
  reviewer_id: z.string().uuid().nullable(),
  reviewer_name: z.string().nullable(),
  reviewer_avatar_url: z.string().nullable(),
  decision: z.string().nullable(),
  feedback: z.string().nullable(),
});

/**
 * Peer review history array schema
 * Used for task_progress.peer_review_history JSONB field
 */
export const peerReviewHistorySchema = z.array(peerReviewHistoryEntrySchema);

export type PeerReviewHistoryEntry = z.infer<
  typeof peerReviewHistoryEntrySchema
>;
export type PeerReviewHistory = z.infer<typeof peerReviewHistorySchema>;

// ============================================
// SCHOLARSHIP AGREEMENT SCHEMAS
// ============================================

/**
 * Student form submission for a scholarship agreement.
 * Captured by the public /full-scholarship-agreement and
 * /partial-scholarship-agreement pages before Dokobit eID redirect.
 * Email is collected twice to catch typos client-side; the schema enforces
 * the match server-side as defence-in-depth.
 */
export const ScholarshipFormSchema = z
  .object({
    agreement_type: z.enum([
      "full",
      "partial",
      "part_time",
      "laptop",
      "keycard",
    ]),
    email: z.string().email("Invalid email").max(320).trim().toLowerCase(),
    confirm_email: z
      .string()
      .email("Invalid email")
      .max(320)
      .trim()
      .toLowerCase(),
    phone: z
      .string()
      .min(4, "Phone too short")
      .max(32, "Phone too long")
      .regex(
        /^[+0-9 ()\-]+$/,
        "Phone may only contain digits, +, spaces, () and -"
      ),
    address: z
      .string()
      .min(4, "Address too short")
      .max(500, "Address too long")
      .trim(),
    // Date of birth (ISO YYYY-MM-DD from the HTML date input). Only the
    // part-time contract renders it ("born on …"); full/partial omit it.
    // Required for part_time — enforced in the superRefine below.
    birthdate: z
      .string()
      .regex(/^\d{4}-\d{2}-\d{2}$/, "Invalid date")
      .optional(),
    language: z.enum(["lv", "en"]).default("en"),
  })
  .refine((v) => v.email === v.confirm_email, {
    message: "Emails do not match",
    path: ["confirm_email"],
  })
  .superRefine((v, ctx) => {
    if (v.agreement_type === "part_time" && !v.birthdate) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        message: "Date of birth is required",
        path: ["birthdate"],
      });
    }
  });

export type ScholarshipFormInput = z.infer<typeof ScholarshipFormSchema>;

// ============================================
// DIPLOMA SCHEMAS
// ============================================

export const QwasarProgressUploadSchema = z.object({
  rows: z
    .array(
      z.object({
        qwasar_login: z.string().min(1),
        track: z.string().min(1),
        percent: z.number().int().min(0).max(100),
        cohort: z.string(),
        qwasar_status: z.string(),
      })
    )
    .min(1)
    .max(10000),
});
export type QwasarProgressUploadInput = z.infer<
  typeof QwasarProgressUploadSchema
>;

export const UsernameMappingUploadSchema = z.object({
  rows: z
    .array(z.object({ email: z.string().email(), login: z.string().min(1) }))
    .min(1)
    .max(1000),
});
export type UsernameMappingUploadInput = z.infer<
  typeof UsernameMappingUploadSchema
>;

export const DiplomaIssueSchema = z.object({
  user_id: z.string().uuid(),
  batch_id: z.string().uuid(),
});
export type DiplomaIssueInput = z.infer<typeof DiplomaIssueSchema>;

export const DiplomaBatchUpsertSchema = z.object({
  id: z.string().uuid().optional(),
  name: z.string().min(1).max(100),
  admission_date: z.string().nullable(),
  completion_date: z.string().nullable(),
  number_prefix: z.string().min(1).max(10),
});
export type DiplomaBatchUpsertInput = z.infer<typeof DiplomaBatchUpsertSchema>;

export const DiplomaStudentUpdateSchema = z.object({
  user_id: z.string().uuid(),
  personal_code: z.string().max(30).nullable().optional(),
  startup_module_completed: z.boolean().optional(),
});
export type DiplomaStudentUpdateInput = z.infer<
  typeof DiplomaStudentUpdateSchema
>;

export const CloseBatchSchema = z.object({
  userIds: z.array(z.string().uuid()).max(500),
  teamIds: z.array(z.string().uuid()).max(500),
});
export type CloseBatchInput = z.infer<typeof CloseBatchSchema>;

// ============================================================================
// Founder card (profile setup step 2 → public.founder_profiles)
// ============================================================================

export const BACKGROUND_LEANS = ["tech", "business", "both"] as const;
export type BackgroundLean = (typeof BACKGROUND_LEANS)[number];

export const HOURS_PER_WEEK = [
  "under_10",
  "10_20",
  "20_40",
  "40_plus",
] as const;
export type HoursPerWeek = (typeof HOURS_PER_WEEK)[number];

export const WORK_PLACES = ["on_site", "remote", "hybrid"] as const;
export type WorkPlace = (typeof WORK_PLACES)[number];

const cardText = (max: number) =>
  z
    .string()
    .trim()
    .min(20, "A bit more, please — at least 20 characters.")
    .max(max, `Keep it under ${max} characters.`);

export const FounderCardSchema = z.object({
  background_lean: z.enum(BACKGROUND_LEANS, {
    message: "Pick tech, business or both.",
  }),
  background_reason: cardText(600),
  bio_energizes: cardText(800),
  bio_skills: cardText(800),
  bio_gaps: cardText(800),
  work_place: z.enum(WORK_PLACES, { message: "Pick one." }),
  hours_per_week: z.enum(HOURS_PER_WEEK, { message: "Pick one." }),
});

export type FounderCardInput = z.infer<typeof FounderCardSchema>;

// ---------------------------------------------------------------------------
// Startie assistant — POST /api/assistant/chat
// ---------------------------------------------------------------------------
export const AssistantChatSchema = z.object({
  threadId: z.string().uuid().optional(),
  content: z.string().trim().min(1).max(2000),
  pageContext: z.object({
    route: z.string().max(200),
    taskId: z.string().uuid().optional(),
  }),
});
export type AssistantChatData = z.infer<typeof AssistantChatSchema>;

// ---------------------------------------------------------------------------
// Draft keepalive beacon — POST /api/drafts (tab-close flush)
// ---------------------------------------------------------------------------
export const DraftBeaconSchema = z.discriminatedUnion("kind", [
  z.object({
    kind: z.literal("task"),
    progressId: z.string().uuid(),
    draft: z.record(z.string(), z.unknown()),
  }),
  z.object({
    kind: z.literal("solo_report"),
    data: z.record(z.string(), z.unknown()),
  }),
  z.object({
    kind: z.literal("team_report"),
    teamId: z.string().uuid(),
    data: z.record(z.string(), z.unknown()),
  }),
]);
export type DraftBeacon = z.infer<typeof DraftBeaconSchema>;
