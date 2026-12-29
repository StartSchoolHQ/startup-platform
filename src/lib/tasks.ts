import { createClient } from "@/lib/supabase/client";
import { peerReviewHistorySchema } from "@/lib/validation-schemas";
import {
  AdminTaskItem,
  TaskCategory,
  TaskPriority,
  TaskStatus,
  TaskTableItem,
  TeamTask,
} from "@/types/team-journey";

// Type for partial progress data returned from database queries
type PartialProgressData = {
  team_id?: string | null;
  assigned_to_user_id?: string | null;
  assigned_at?: string | null;
  status?: string;
  started_at?: string | null;
  completed_at?: string | null;
  submitted_at?: string | null;
  updated_at?: string;
  submission_data?: unknown;
  submission_notes?: string | null;
  reviewer_user_id?: string | null;
  review_feedback?: string | null;
  peer_review_history?: unknown;
  submission_history?: unknown;
} | null;

// Function to convert database task to UI format for the simplified architecture
export function convertTeamTaskToTableItem(task: TeamTask): TaskTableItem {
  // Map database status to UI status
  const getUIStatus = (status: TaskStatus): TaskTableItem["status"] => {
    switch (status) {
      case "approved":
        return "Finished";
      case "in_progress":
        return "In Progress";
      case "rejected":
      case "revision_required":
        return "Not Accepted";
      case "pending_review":
        return "Peer Review";
      case "not_started":
      default:
        return "Not Started";
    }
  };

  // Map difficulty level to UI difficulty
  const getDifficulty = (level: number): TaskTableItem["difficulty"] => {
    if (level >= 4) return "Hard";
    if (level >= 3) return "Medium";
    return "Easy";
  };

  return {
    id: task.progress_id || "", // Use progress_id as the main ID for UI
    title: task.title,
    description: task.description,
    responsible: task.assignee_name
      ? {
          name: task.assignee_name,
          avatar: task.assignee_avatar_url || "/avatars/john-doe.jpg",
          date: task.assigned_at
            ? new Date(task.assigned_at).toLocaleDateString()
            : "",
        }
      : undefined,
    difficulty: getDifficulty(task.difficulty_level),
    xp: task.base_xp_reward,
    points: task.base_points_reward,
    status: getUIStatus(task.status),
    action: task.status === "approved" ? "done" : "complete",
    isAvailable: task.is_available,
    is_confidential: task.is_confidential,
    // Extended task details for preview
    detailed_instructions: task.detailed_instructions,
    learning_objectives: task.learning_objectives,
    deliverables: task.deliverables,
    resources: task.resources,
  };
}

// Fetch team tasks using the new simplified architecture
export async function getTeamTasks(teamId: string): Promise<TaskTableItem[]> {
  try {
    const supabase = createClient();

    // Use the new simplified function
    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const { data, error } = await (supabase as any).rpc(
      "get_team_tasks_simple",
      { p_team_id: teamId }
    );

    if (error) {
      return [];
    }

    // Convert raw data to TeamTask format
    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const tasks: TeamTask[] = (data || []).map((row: any) => ({
      progress_id: row.progress_id,
      task_id: row.task_id,
      title: row.title,
      description: row.description,
      category: row.category,
      priority: row.priority,
      difficulty_level: row.difficulty_level,
      base_xp_reward: row.base_xp_reward,
      base_points_reward: row.base_points_reward || 0,
      status: row.status,
      assigned_to_user_id: row.assigned_to_user_id,
      assignee_name: row.assignee_name,
      assignee_avatar_url: row.assignee_avatar_url,
      assigned_at: row.assigned_at,
      started_at: row.started_at,
      completed_at: row.completed_at,
      is_available: row.is_available,
      is_confidential: row.is_confidential,
      detailed_instructions: row.detailed_instructions,
      tips_content: row.tips_content,
      peer_review_criteria: row.peer_review_criteria,
      learning_objectives: row.learning_objectives,
      deliverables: row.deliverables,
      resources: row.resources,
      // Backwards compatibility
      id: row.progress_id,
      xp_reward: row.base_xp_reward,
    }));

    return tasks.map(convertTeamTaskToTableItem);
  } catch (error) {
    return [];
  }
}

// ============================================================================
// NEW VISIBLE TASK FUNCTIONS (Phase 1 - Lazy Progress Model)
// ============================================================================

// Fetch team tasks using the new visible architecture (alongside existing getTeamTasks)
export async function getTeamTasksVisible(
  teamId: string,
  userId?: string
): Promise<TaskTableItem[]> {
  try {
    const supabase = createClient();

    // Get current user if not provided
    let currentUserId = userId;
    if (!currentUserId) {
      const {
        data: { user },
      } = await supabase.auth.getUser();
      currentUserId = user?.id;
    }

    // Use the new visible function that shows ALL tasks with lazy progress
    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const { data, error } = await (supabase as any).rpc(
      "get_team_tasks_visible",
      { p_team_id: teamId, p_user_id: currentUserId }
    );

    if (error) {
      return [];
    }

    // Convert raw data to TeamTask format
    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const tasks: TeamTask[] = (data || []).map((row: any) => ({
      progress_id: row.progress_id,
      task_id: row.task_id,
      title: row.task_title,
      description: row.task_description,
      category: row.category,
      priority: row.priority,
      difficulty_level: row.difficulty_level,
      base_xp_reward: row.base_xp_reward,
      base_points_reward: row.base_points_reward || 0,
      status: row.progress_status,
      assigned_to_user_id: row.assigned_to_user_id,
      assignee_name: row.assignee_name,
      assignee_avatar_url: row.assignee_avatar_url,
      assigned_at: row.assigned_at,
      started_at: row.started_at,
      completed_at: row.completed_at,
      is_available: row.is_available,
      is_confidential: row.is_confidential,
      detailed_instructions: row.detailed_instructions,
      tips_content: row.tips_content,
      peer_review_criteria: row.peer_review_criteria,
      learning_objectives: row.learning_objectives,
      deliverables: row.deliverables,
      resources: row.resources,
      // Backwards compatibility
      id: row.progress_id || `temp-${row.task_id}`, // Use task_id if no progress yet
      xp_reward: row.base_xp_reward,
    }));

    return tasks.map(convertTeamTaskToTableItem);
  } catch (error) {
    return [];
  }
}

// Fetch user tasks using the new visible architecture (alongside existing getUserTasks)
export async function getUserTasksVisible(
  userId: string
): Promise<TaskTableItem[]> {
  try {
    const supabase = createClient();

    // Use the new visible function that shows ALL individual tasks with lazy progress
    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const { data, error } = await (supabase as any).rpc(
      "get_user_tasks_visible",
      {
        p_user_id: userId,
      }
    );

    if (error) {
      return [];
    }

    // Convert to TaskTableItem format
    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const result = (data || []).map((row: any) => {
      const getUIStatus = (status: TaskStatus): TaskTableItem["status"] => {
        switch (status) {
          case "approved":
            return "Finished";
          case "in_progress":
            return "In Progress";
          case "rejected":
          case "revision_required":
            return "Not Accepted";
          case "pending_review":
            return "Peer Review";
          case "not_started":
          default:
            return "Not Started";
        }
      };

      const getDifficulty = (level: number): TaskTableItem["difficulty"] => {
        if (level >= 4) return "Hard";
        if (level >= 3) return "Medium";
        return "Easy";
      };

      return {
        id: row.progress_id || `temp-${row.task_id}`, // Use task_id if no progress yet
        title: row.title,
        description: row.description,
        difficulty: getDifficulty(row.difficulty_level),
        xp: row.base_xp_reward,
        points: row.base_points_reward || 0,
        status: getUIStatus(row.display_status),
        action: row.display_status === "approved" ? "done" : "complete",
        isAvailable: row.is_available,
      };
    });

    return result;
  } catch (error) {
    return [];
  }
}

// Helper function to create progress entry if needed (lazy creation)
export async function createProgressIfNeeded(
  taskId: string,
  teamId?: string,
  userId?: string,
  context: "team" | "individual" = "team"
): Promise<string | null> {
  try {
    const supabase = createClient();

    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const { data, error } = await (supabase as any).rpc(
      "create_progress_if_needed_v2",
      {
        p_task_id: taskId,
        p_team_id: teamId || null,
        p_user_id: userId || null,
        p_context: context,
      }
    );

    if (error) {
      return null;
    }

    return data; // Returns the progress_id
  } catch (error) {
    return null;
  }
}

// Enhanced task starting with lazy progress creation. Resolves to the
// task_progress id so callers can open the task straight away.
export async function startTaskLazy(
  taskId: string,
  teamId?: string,
  userId?: string,
  context: "team" | "individual" = "team"
): Promise<string> {
  try {
    // First ensure progress entry exists
    // For team context: pass teamId but NOT userId (constraint requirement)
    // For individual context: pass userId but NOT teamId (constraint requirement)
    const progressId = await createProgressIfNeeded(
      taskId,
      context === "team" ? teamId : undefined,
      context === "individual" ? userId : undefined,
      context
    );

    if (!progressId) {
      throw new Error("Failed to create task progress entry");
    }

    if (context === "individual") {
      // Solo tasks have no team: `startTask` → `assign_user_to_task_simple`
      // requires team membership and always fails for them. RLS ("Users can
      // update own individual tasks") scopes this update to the caller's row.
      if (!userId) throw new Error("User ID is required to start a solo task");
      const supabase = createClient();
      const now = new Date().toISOString();
      const { error } = await supabase
        .from("task_progress")
        .update({
          status: "in_progress",
          started_at: now,
          assigned_to_user_id: userId,
          updated_at: now,
        })
        .eq("id", progressId)
        .eq("user_id", userId);
      if (error) throw new Error("Failed to start task: " + error.message);
      return progressId;
    }

    // Now start the task using existing startTask function
    await startTask(progressId, userId || "");
    return progressId;
  } catch (error) {
    if (error instanceof Error) throw error;
    throw new Error("Failed to start task");
  }
}

// Assign a task to a team member using the new lazy progress architecture
export async function assignTaskToMember(
  taskIdOrProgressId: string,
  userId: string,
  teamId?: string
): Promise<void> {
  try {
    const supabase = createClient();

    // First, check if this is a task_id (new task) or progress_id (existing task)
    // Try to find existing progress entry first
    const { data: existingProgress } = await supabase
      .from("task_progress")
      .select("id, task_id")
      .eq("id", taskIdOrProgressId)
      .maybeSingle(); // Use maybeSingle to avoid errors when not found

    let progressId: string;

    if (existingProgress) {
      // This is already a progress_id
      progressId = taskIdOrProgressId;
    } else {
      // Check if this is a temporary ID (temp-{task_id})
      let actualTaskId = taskIdOrProgressId;
      if (taskIdOrProgressId.startsWith("temp-")) {
        actualTaskId = taskIdOrProgressId.replace("temp-", "");
      }

      // This might be a task_id, try to find if it's a valid task
      const { data: task } = await supabase
        .from("tasks")
        .select("id")
        .eq("id", actualTaskId)
        .single();

      if (!task) {
        throw new Error("Task not found");
      }

      // Use the actual task ID for the rest of the function
      taskIdOrProgressId = actualTaskId;

      // This is a task_id, create progress entry first if needed
      if (!teamId) {
        throw new Error("Team ID is required to assign a new task");
      }

      const createdProgressId = await createProgressIfNeeded(
        taskIdOrProgressId, // task_id
        teamId,
        undefined, // user_id should be null for team context
        "team"
      );

      if (!createdProgressId) {
        throw new Error("Failed to create progress entry for task");
      }

      progressId = createdProgressId;
    }

    // Now assign using the progress_id
    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const { data, error } = await (supabase as any).rpc(
      "assign_user_to_task_simple",
      {
        p_progress_id: progressId,
        p_user_id: userId,
      }
    );

    if (error) {
      throw new Error("Failed to assign task: " + error.message);
    }

    if (!data?.[0]?.success) {
      throw new Error("Failed to assign task to team member");
    }
  } catch (error) {
    if (error instanceof Error) throw error;
    throw new Error("Failed to assign task");
  }
}

// Fetch user's assigned tasks (for My Journey page)
export async function getUserTasks(userId: string): Promise<TaskTableItem[]> {
  try {
    const supabase = createClient();

    // Use SQL query to fetch user tasks with peer review feedback
    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const { data, error } = await (supabase as any).rpc(
      "get_user_tasks_with_feedback",
      {
        p_user_id: userId,
      }
    );

    if (error) {
      return [];
    }

    // Convert to TaskTableItem format
    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const result = (data || []).map((row: any) => {
      const getUIStatus = (status: TaskStatus): TaskTableItem["status"] => {
        switch (status) {
          case "approved":
            return "Finished";
          case "in_progress":
            return "In Progress";
          case "rejected":
          case "revision_required":
            return "Not Accepted";
          case "pending_review":
            return "Peer Review";
          case "not_started":
          default:
            return "Not Started";
        }
      };

      const getDifficulty = (level: number): TaskTableItem["difficulty"] => {
        if (level >= 4) return "Hard";
        if (level >= 3) return "Medium";
        return "Easy";
      };

      return {
        id: row.progress_id,
        title: row.title,
        description: row.description,
        difficulty: getDifficulty(row.difficulty_level),
        xp: row.base_xp_reward,
        points: row.base_credits_reward || row.base_xp_reward,
        status: getUIStatus(row.status),
        action: row.status === "approved" ? "done" : "complete",
        isAvailable: true,
        // Add additional data for showing peer review feedback
        reviewFeedback: row.peer_review_feedback,
        reviewerName: row.reviewer_name,
        reviewerAvatarUrl: row.reviewer_avatar_url,
        teamName: row.team_name,
        assignedAt: row.assigned_at,
        completedAt: row.completed_at,
      };
    });

    return result;
  } catch (error) {
    return [];
  }
}

// Get a single task by progress ID
// NEW: Lazy progress compatible version - handles both task_id and progress_id
export async function getTaskByIdLazy(
  taskIdOrProgressId: string,
  userId: string,
  teamId?: string
): Promise<TeamTask | null> {
  try {
    const supabase = createClient();

    // First, try to find if it's a progress_id
    const { data: existingProgress } = await supabase
      .from("task_progress")
      .select("id, task_id, team_id, user_id, context")
      .eq("id", taskIdOrProgressId)
      .maybeSingle();

    let actualTaskId: string;
    let progressId: string | undefined;

    // Check if this is a temporary ID (temp-{task_id})
    if (taskIdOrProgressId.startsWith("temp-")) {
      actualTaskId = taskIdOrProgressId.replace("temp-", "");
      progressId = undefined; // No progress exists yet for temp IDs

      // Validate the extracted task_id exists
      const { data: taskExists } = await supabase
        .from("tasks")
        .select("id")
        .eq("id", actualTaskId)
        .single();

      if (!taskExists) {
        return null;
      }
    } else if (existingProgress) {
      // This is a progress_id
      actualTaskId = existingProgress.task_id;
      progressId = taskIdOrProgressId;
    } else {
      // This might be a task_id - validate it exists
      const { data: taskExists } = await supabase
        .from("tasks")
        .select("id")
        .eq("id", taskIdOrProgressId)
        .single();

      if (!taskExists) {
        return null;
      }

      actualTaskId = taskIdOrProgressId;
      progressId = undefined; // No progress exists yet

      // Opened by task id for a team (a link made before the task was
      // started): if the team has a row by now, show that row.
      if (teamId) {
        const { data: teamRow } = await supabase
          .from("task_progress")
          .select("id")
          .eq("task_id", actualTaskId)
          .eq("team_id", teamId)
          .eq("context", "team")
          .order("created_at", { ascending: false })
          .limit(1)
          .maybeSingle();
        if (teamRow) progressId = teamRow.id;
      }
    }

    // Fetch the task data
    const { data: taskData, error: taskError } = await supabase
      .from("tasks")
      .select(
        `
        id,
        title,
        description,
        category,
        priority,
        difficulty_level,
        base_xp_reward,
        base_points_reward,
        detailed_instructions,
        tips_content,
        peer_review_criteria,
        learning_objectives,
        deliverables,
        resources,
        submission_form_schema,
        requires_review,
        review_instructions,
        activity_type,
        is_recurring,
        cooldown_days,
        is_mandatory,
        achievements(name, stage_number)
      `
      )
      .eq("id", actualTaskId)
      .single();

    if (taskError || !taskData) {
      return null;
    }

    // Fetch progress data if it exists
    let progressData: PartialProgressData = null;
    if (progressId) {
      const { data: progress } = await supabase
        .from("task_progress")
        .select(
          `
          id,
          task_id,
          team_id,
          user_id,
          assigned_to_user_id,
          assigned_at,
          status,
          started_at,
          completed_at,
          submitted_at,
          updated_at,
          submission_data,
          submission_notes,
          reviewer_user_id,
          review_feedback,
          peer_review_history,
          submission_history,
          context,
          activity_type
        `
        )
        .eq("id", progressId)
        .single();

      progressData = progress;
    }

    // Build the TeamTask object
    const task: TeamTask = {
      id: progressId || actualTaskId, // Use progress_id if available, otherwise task_id
      progress_id: progressId || "none", // Use "none" for tasks without progress yet
      task_id: actualTaskId,
      title: taskData.title,
      description: taskData.description || "",
      category: (taskData.category as TaskCategory) || "development",
      priority: (taskData.priority as TaskPriority) || "medium",
      difficulty_level: taskData.difficulty_level || 1,
      base_xp_reward: taskData.base_xp_reward || 0,
      base_points_reward: taskData.base_points_reward || 0,
      xp_reward: taskData.base_xp_reward || 0, // xp_reward maps to base_xp_reward
      is_recurring: taskData.is_recurring === true,
      cooldown_days: taskData.cooldown_days ?? null,
      stage_name: taskData.achievements?.name ?? null,
      is_mandatory: taskData.is_mandatory === true,
      detailed_instructions: taskData.detailed_instructions || undefined,
      tips_content:
        (taskData.tips_content as Array<{ title: string; content: string }>) ||
        undefined,
      peer_review_criteria:
        (taskData.peer_review_criteria as Array<{
          category: string;
          points: string[];
        }>) || undefined,
      learning_objectives: taskData.learning_objectives || undefined,
      deliverables: taskData.deliverables || undefined,
      resources:
        (taskData.resources as Array<{
          title: string;
          type: string;
          url: string;
          description: string;
        }>) || undefined,
      submission_form_schema:
        (taskData.submission_form_schema as {
          fields: Array<{
            name: string;
            type: "text" | "textarea" | "url_list" | "file";
            label: string;
            placeholder?: string;
            required?: boolean;
            multiple?: boolean;
            accept?: string;
          }>;
        }) || undefined,

      // Progress-specific fields (null if no progress exists)
      team_id: progressData?.team_id || teamId || undefined,
      assigned_to_user_id: progressData?.assigned_to_user_id || undefined,
      assigned_at: progressData?.assigned_at || undefined,
      status: (progressData?.status as TaskStatus) || "not_started",
      started_at: progressData?.started_at || undefined,
      completed_at: progressData?.completed_at || undefined,
      submitted_at: progressData?.submitted_at ?? null,
      updated_at: progressData?.updated_at || new Date().toISOString(),
      submission_data: progressData?.submission_data
        ? typeof progressData.submission_data === "string"
          ? JSON.parse(progressData.submission_data)
          : (progressData.submission_data as Record<string, unknown>)
        : undefined,
      submission_notes: progressData?.submission_notes || undefined,
      reviewer_user_id: progressData?.reviewer_user_id || undefined,
      review_feedback: progressData?.review_feedback || undefined,
      peer_review_history:
        (progressData?.peer_review_history as Array<{
          timestamp: string;
          event_type:
            "submitted_for_review" | "reviewer_assigned" | "review_completed";
          reviewer_id?: string;
          reviewer_name?: string;
          reviewer_avatar_url?: string;
          decision?: "approved" | "rejected";
          feedback?: string;
        }>) || [],

      submission_history: (
        (progressData?.submission_history as TeamTask["submission_history"]) ||
        []
      ).map((entry) => ({
        ...entry,
        submission_data:
          typeof entry.submission_data === "string"
            ? JSON.parse(entry.submission_data)
            : entry.submission_data,
      })),

      // Computed fields - base_credits_reward is mapped from base_points_reward in UI components
      // requires_review and review_instructions are part of the database schema but not the TypeScript interface

      // Additional fields for UI
      assignee_name: undefined, // Will be populated separately if needed
      assignee_avatar_url: undefined,
      reviewer_name: undefined,
      reviewer_avatar_url: undefined,
    };

    // Populate assignee info if task is assigned
    if (task.assigned_to_user_id) {
      const { data: assigneeData } = await supabase
        .from("users")
        .select("name, avatar_url")
        .eq("id", task.assigned_to_user_id)
        .single();

      if (assigneeData) {
        task.assignee_name = assigneeData.name || undefined;
        task.assignee_avatar_url = assigneeData.avatar_url || undefined;
      }
    }

    // Populate reviewer info if task has reviewer
    if (task.reviewer_user_id) {
      const { data: reviewerData } = await supabase
        .from("users")
        .select("name, avatar_url")
        .eq("id", task.reviewer_user_id)
        .single();

      if (reviewerData) {
        task.reviewer_name = reviewerData.name || undefined;
        task.reviewer_avatar_url = reviewerData.avatar_url || undefined;
      }
    }

    return task;
  } catch (error) {
    return null;
  }
}

// LEGACY: Keep old function for backward compatibility
export async function getTaskById(
  progressId: string
): Promise<TeamTask | null> {
  try {
    const supabase = createClient();

    // Fetch task_progress data first (no foreign key relationships to avoid 406 errors)
    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const { data: progressData, error: progressError } = await (supabase as any)
      .from("task_progress")
      .select(
        `
        id,
        task_id,
        team_id,
        assigned_to_user_id,
        assigned_at,
        status,
        started_at,
        completed_at,
        updated_at,
        submission_data,
        submission_notes,
        reviewer_user_id,
        review_feedback,
        peer_review_history,
        context
      `
      )
      .eq("id", progressId)
      .single();

    if (progressError) {
      return null;
    }

    if (!progressData) return null;

    // Manually fetch task data
    const { data: taskData, error: taskError } = await supabase
      .from("tasks")
      .select(
        `
        title,
        description,
        category,
        priority,
        difficulty_level,
        base_xp_reward,
        base_points_reward,
        detailed_instructions,
        tips_content,
        peer_review_criteria,
        learning_objectives,
        deliverables,
        resources
      `
      )
      .eq("id", progressData.task_id)
      .single();

    if (taskError || !taskData) {
      return null;
    }

    // Manually fetch team data if team context
    let teamData = null;
    if (progressData.team_id && progressData.context === "team") {
      const { data: team } = await supabase
        .from("teams")
        .select("id, name")
        .eq("id", progressData.team_id)
        .single();
      teamData = team;
    }

    // Manually fetch assignee user data if exists
    let assigneeData = null;
    if (progressData.assigned_to_user_id) {
      const { data: user } = await supabase
        .from("users")
        .select("name, avatar_url")
        .eq("id", progressData.assigned_to_user_id)
        .single();
      assigneeData = user;
    }

    // Manually fetch reviewer user data if exists
    let reviewerData = null;
    if (progressData.reviewer_user_id) {
      const { data: reviewer } = await supabase
        .from("users")
        .select("name, avatar_url")
        .eq("id", progressData.reviewer_user_id)
        .single();
      reviewerData = reviewer;
    }

    // Transform the data to match our TeamTask interface
    const task: TeamTask = {
      progress_id: progressData.id,
      task_id: progressData.task_id,
      title: taskData.title,
      description: (taskData.description ?? "") as string,
      category: (taskData.category ?? "development") as TaskCategory,
      priority: (taskData.priority ?? "medium") as TaskPriority,
      difficulty_level: (taskData.difficulty_level ?? 1) as number,
      base_xp_reward: (taskData.base_xp_reward ?? 0) as number,
      base_points_reward: (taskData.base_points_reward ?? 0) as number,
      status: progressData.status as TaskStatus,
      assigned_to_user_id: progressData.assigned_to_user_id ?? undefined,
      assignee_name: assigneeData?.name ?? undefined,
      assignee_avatar_url: assigneeData?.avatar_url ?? undefined,
      assigned_at: progressData.assigned_at ?? undefined,
      started_at: progressData.started_at ?? undefined,
      completed_at: progressData.completed_at ?? undefined,
      updated_at: progressData.updated_at,
      submission_notes: progressData.submission_notes ?? undefined,
      is_available:
        progressData.status !== "completed" &&
        progressData.status !== "approved",
      reviewer_user_id: progressData.reviewer_user_id ?? undefined,
      reviewer_name: reviewerData?.name ?? undefined,
      reviewer_avatar_url: reviewerData?.avatar_url ?? undefined,
      review_feedback: progressData.review_feedback ?? undefined,
      peer_review_history:
        (progressData.peer_review_history as Array<{
          timestamp: string;
          event_type:
            "submitted_for_review" | "reviewer_assigned" | "review_completed";
          reviewer_id?: string;
          reviewer_name?: string;
          reviewer_avatar_url?: string;
          decision?: "approved" | "rejected";
          feedback?: string;
        }>) || [],
      detailed_instructions: taskData.detailed_instructions ?? undefined,
      // eslint-disable-next-line @typescript-eslint/no-explicit-any
      tips_content: (taskData.tips_content as any) ?? undefined,
      // eslint-disable-next-line @typescript-eslint/no-explicit-any
      peer_review_criteria: (taskData.peer_review_criteria as any) ?? undefined,
      // eslint-disable-next-line @typescript-eslint/no-explicit-any
      learning_objectives: (taskData.learning_objectives as any) ?? undefined,
      deliverables: taskData.deliverables ?? undefined,
      // eslint-disable-next-line @typescript-eslint/no-explicit-any
      resources: (taskData.resources as any) ?? undefined,
      // Backwards compatibility
      id: progressData.id,
      xp_reward: (taskData.base_xp_reward ?? 0) as number,
      team_id: progressData.team_id ?? undefined,
      teams: teamData
        ? {
            id: teamData.id,
            name: teamData.name,
          }
        : undefined,
    };

    return task;
  } catch (error) {
    return null;
  }
}

// Permission checking function
export async function checkTaskPermission(
  progressId: string,
  userId: string,
  action: "start" | "complete" | "cancel" | "reassign"
): Promise<{ canManage: boolean; userRole: string; isAssignedUser: boolean }> {
  try {
    const supabase = createClient();

    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const { data, error } = await (supabase as any).rpc(
      "user_can_manage_task",
      {
        p_progress_id: progressId,
        p_user_id: userId,
        p_action: action,
      }
    );

    if (error) {
      return { canManage: false, userRole: "unknown", isAssignedUser: false };
    }

    const result = data?.[0] || {};
    return {
      canManage: result.can_manage || false,
      userRole: result.user_role || "unknown",
      isAssignedUser: result.is_assigned_user || false,
    };
  } catch (error) {
    return { canManage: false, userRole: "unknown", isAssignedUser: false };
  }
}

// Reassign task function
export async function reassignTask(
  progressId: string,
  newUserId: string,
  reassignedByUserId: string
): Promise<void> {
  try {
    const supabase = createClient();

    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const { data, error } = await (supabase as any).rpc("reassign_task", {
      p_progress_id: progressId,
      p_new_user_id: newUserId,
      p_reassigned_by_user_id: reassignedByUserId,
    });

    if (error) {
      throw new Error("Failed to reassign task: " + error.message);
    }

    if (!data?.[0]?.success) {
      throw new Error("Failed to reassign task");
    }
  } catch (error) {
    if (error instanceof Error) throw error;
    throw new Error("Failed to reassign task");
  }
}

// Task action functions for the workflow
export async function startTask(
  progressId: string,
  userId: string
): Promise<void> {
  try {
    // Check permission first
    const permission = await checkTaskPermission(progressId, userId, "start");
    if (!permission.canManage) {
      throw new Error("You don't have permission to start this task");
    }

    const supabase = createClient();

    // First assign the task to the user, then update status
    await assignTaskToMember(progressId, userId);

    // Direct update to avoid RPC version conflicts
    const { error } = await supabase
      .from("task_progress")
      .update({
        status: "in_progress",
        started_at: new Date().toISOString(),
        updated_at: new Date().toISOString(),
      })
      .eq("id", progressId);

    if (error) {
      throw new Error("Failed to start task: " + error.message);
    }
  } catch (error) {
    if (error instanceof Error) throw error;
    throw new Error("Failed to start task");
  }
}

export async function completeTask(
  progressId: string,
  submissionData: Record<string, unknown>
): Promise<void> {
  try {
    // Check permission first
    const userId = submissionData.completed_by as string;
    if (userId) {
      const permission = await checkTaskPermission(
        progressId,
        userId,
        "complete"
      );
      if (!permission.canManage) {
        throw new Error("You don't have permission to complete this task");
      }
    }

    const supabase = createClient();

    // Check if this is a resubmission by examining peer review history
    const { data: taskData, error: fetchError } = await supabase
      .from("task_progress")
      .select("status, peer_review_history, reviewer_user_id")
      .eq("id", progressId)
      .single();

    if (fetchError) {
      throw new Error("Failed to fetch task data: " + fetchError.message);
    }

    // Detect resubmission: has reviewer assigned AND has previous review_completed events
    const hasReviewer = !!taskData.reviewer_user_id;
    const parsed = peerReviewHistorySchema.safeParse(
      taskData.peer_review_history
    );
    const reviewHistory = parsed.success ? parsed.data : [];
    if (!parsed.success) {
      console.error("Invalid peer_review_history in tasks.ts:", parsed.error);
    }
    const hasBeenReviewed = reviewHistory.some(
      (event) => event.event_type === "review_completed"
    );
    const isResubmission = hasReviewer && hasBeenReviewed;

    // If this is a resubmission, update submission data first, then use atomic RPC
    if (isResubmission) {
      // Persist the new submission data before the RPC resets review state
      const { error: updateError } = await supabase
        .from("task_progress")
        .update({
          submission_data: JSON.stringify(submissionData),
          submission_notes: (submissionData.notes as string) || null,
          completed_at: new Date().toISOString(),
          updated_at: new Date().toISOString(),
        })
        .eq("id", progressId);

      if (updateError) {
        throw new Error("Failed to update submission: " + updateError.message);
      }

      // eslint-disable-next-line @typescript-eslint/no-explicit-any
      const { data, error: rpcError } = await (supabase as any).rpc(
        "resubmit_task_for_review",
        {
          p_task_id: progressId,
        }
      );

      if (rpcError) {
        throw new Error(
          "Failed to resubmit task for review: " + rpcError.message
        );
      }

      return;
    }

    // Otherwise, this is initial submission - use direct update
    const { error } = await supabase
      .from("task_progress")
      .update({
        status: "pending_review",
        completed_at: new Date().toISOString(),
        submission_data: JSON.stringify(submissionData),
        submission_notes: submissionData.notes as string,
        updated_at: new Date().toISOString(),
      })
      .eq("id", progressId);

    if (error) {
      throw new Error("Failed to complete task: " + error.message);
    }

    // Peer review history will be managed by the peer review system itself
  } catch (error) {
    if (error instanceof Error) throw error;
    throw new Error("Failed to complete task");
  }
}

export async function cancelTask(
  progressId: string,
  userId: string
): Promise<void> {
  try {
    // Check permission first
    const permission = await checkTaskPermission(progressId, userId, "cancel");
    if (!permission.canManage) {
      throw new Error("You don't have permission to cancel this task");
    }

    const supabase = createClient();

    // DELETE the task_progress record to reset the task completely
    // This makes the task available again for assignment
    const { error } = await supabase
      .from("task_progress")
      .delete()
      .eq("id", progressId);

    if (error) {
      throw new Error("Failed to cancel task: " + error.message);
    }
  } catch (error) {
    if (error instanceof Error) throw error;
    throw new Error("Failed to cancel task");
  }
}

export async function retryTask(
  progressId: string,
  userId: string
): Promise<void> {
  try {
    // Check permission first
    const permission = await checkTaskPermission(progressId, userId, "start");
    if (!permission.canManage) {
      throw new Error("You don't have permission to retry this task");
    }

    const supabase = createClient();

    // Get the team_id from the existing task_progress record
    const { data: progressData } = await supabase
      .from("task_progress")
      .select("team_id")
      .eq("id", progressId)
      .single();

    if (!progressData?.team_id) {
      throw new Error("Cannot retry task: team information not found");
    }

    // Use single timestamp to avoid race condition
    const now = new Date().toISOString();

    // Reset to in_progress and assign to user
    await assignTaskToMember(progressId, userId, progressData.team_id);

    // Direct update instead of RPC to avoid version conflicts
    const { error } = await supabase
      .from("task_progress")
      .update({
        status: "in_progress",
        started_at: now,
        completed_at: null,
        cancelled_at: null,
        // PRESERVE reviewer_user_id for continuity (Phase 1 fix)
        // reviewer_user_id: null, // REMOVED - don't clear reviewer on retry
        review_feedback: null,
        // KEEP peer_review_history for notification triggers and history display
        updated_at: now,
      })
      .eq("id", progressId);

    if (error) {
      throw new Error("Failed to retry task: " + error.message);
    }
  } catch (error) {
    if (error instanceof Error) throw error;
    throw new Error("Failed to retry task");
  }
}

// Get all tasks for admin management (separated by activity_type)
export async function getAllTasks(
  activityType?: "individual" | "team",
  sortBy?:
    "created_at" | "title" | "priority" | "difficulty_level" | "category",
  sortOrder?: "asc" | "desc"
): Promise<AdminTaskItem[]> {
  try {
    const supabase = createClient();

    let query = supabase
      .from("tasks")
      .select(
        `
        id,
        title,
        description,
        category,
        priority,
        difficulty_level,
        base_xp_reward,
        base_points_reward,
        activity_type,
        is_confidential,
        created_at,
        updated_at
      `
      )
      // A retired task list (a previous batch's) stays in the database for
      // history but is not something an admin manages any more.
      .is("retired_at", null)
      .order(sortBy || "created_at", { ascending: sortOrder === "asc" });

    if (activityType) {
      query = query.eq("activity_type", activityType);
    }

    const { data, error } = await query;

    if (error) {
      return [];
    }

    return (
      data?.map((task): AdminTaskItem => ({
        id: task.id,
        title: task.title,
        description: task.description || "",
        difficulty: (task.difficulty_level === 1
          ? "Easy"
          : task.difficulty_level === 2
            ? "Medium"
            : "Hard") as "Easy" | "Medium" | "Hard",
        xp: task.base_xp_reward || 0,
        points: task.base_points_reward || task.base_xp_reward || 0,
        status: "Not Started" as AdminTaskItem["status"],
        action: "complete" as "complete" | "done",
        // Admin-specific additional fields
        category: task.category || undefined,
        priority: task.priority || undefined,
        activity_type: task.activity_type,
        is_confidential: task.is_confidential || false,
        created_at: task.created_at || undefined,
        updated_at: task.updated_at || task.created_at || undefined,
        difficulty_level: task.difficulty_level || 1,
      })) || []
    );
  } catch (error) {
    return [];
  }
}
