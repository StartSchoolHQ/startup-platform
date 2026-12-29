/**
 * Peer Review Functions
 *
 * Handles:
 * - Available tasks for peer review
 * - Submitted tasks tracking
 * - Completed review history
 * - Review statistics
 */

import { createClient } from "../supabase/client";

/**
 * Get tasks available for peer review
 * Users can only review tasks from teams they are NOT members of
 */
export async function getAvailableTasksForReview(userId: string) {
  if (!userId) return [];
  const supabase = createClient();

  // A team's submission is readable by the team, its reviewer and admins
  // only, so the queue comes from a server function: who is waiting, for
  // which task, for what reward. The submission itself arrives with the
  // "accepted" query once the review is picked up.
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const { data, error } = await (supabase as any).rpc("get_review_queue_v1");

  if (error) {
    throw error;
  }

  return Array.isArray(data) ? data : [];
}

/**
 * Get user's own submitted tasks for review
 * Shows tasks the user submitted with their review status
 */
export async function getMySubmittedTasksForReview(userId: string) {
  const supabase = createClient();

  const { data, error } = await supabase
    .from("task_progress" as never)
    .select(
      `
      id,
      task_id,
      team_id,
      assigned_to_user_id,
      completed_at,
      submission_data,
      submission_notes,
      status,
      reviewer_user_id,
      tasks!inner(
        id,
        title,
        description,
        difficulty_level,
        base_xp_reward,
        base_points_reward,
        category
      ),
      teams!inner(
        id,
        name
      ),
      reviewer:users!task_progress_reviewer_user_id_fkey_public(
        id,
        name,
        avatar_url
      )
    `
    )
    .in("status", [
      "pending_review",
      "approved",
      "rejected",
      "revision_required",
    ])
    .eq("context", "team")
    .eq("assigned_to_user_id", userId);

  if (error) {
    throw error;
  }

  return data || [];
}

/**
 * Get completed peer reviews by the user
 * Shows BOTH approved AND rejected reviews immediately
 */
export async function getCompletedPeerReviews(userId: string) {
  if (!userId) return [];
  const supabase = createClient();

  // One row per decision the caller made, newest first, with the task's
  // whole review history. Built on the server: the browser used to pull
  // every team task and filter them here.
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const { data, error } = await (supabase as any).rpc(
    "get_my_completed_reviews_v1"
  );

  if (error) {
    throw error;
  }

  return Array.isArray(data) ? data : [];
}

/**
 * Get submitted tasks history for a user
 * Shows tasks the user submitted and their review outcomes
 */
export async function getSubmittedTasksHistory(userId: string) {
  const supabase = createClient();

  const { data: taskProgressData, error } = await supabase
    .from("task_progress")
    .select(
      `
      id,
      task_id,
      team_id,
      assigned_to_user_id,
      completed_at,
      updated_at,
      submission_data,
      submission_notes,
      status,
      review_feedback,
      peer_review_history,
      tasks(
        id,
        title,
        description,
        difficulty_level,
        base_xp_reward,
        base_points_reward,
        category
      ),
      teams(
        id,
        name
      )
    `
    )
    .eq("assigned_to_user_id", userId)
    .eq("context", "team")
    .in("status", ["approved", "rejected"])
    .not("peer_review_history", "is", null)
    .order("updated_at", { ascending: false });

  if (error) {
    throw error;
  }

  return taskProgressData || [];
}
