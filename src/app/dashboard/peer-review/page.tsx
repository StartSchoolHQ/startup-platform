"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { redirect, useRouter, useSearchParams } from "next/navigation";
import posthog from "posthog-js";
import { useCallback, useEffect, useState } from "react";

import { Avatar, AvatarFallback, AvatarImage } from "@/components/ui/avatar";
import { Badge } from "@/components/ui/badge";
import { InlineAlert } from "@/components/ui/inline-alert";
import { Skeleton } from "@/components/ui/skeleton";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import { usePlatformSettings } from "@/hooks/use-platform-settings";
import { invalidateNotifications } from "@/hooks/use-task-notifications";
import { AnimatePresence, motion } from "framer-motion";
import { toast } from "sonner";

import { StatsCardComponent } from "@/components/dashboard/stats-card";
import { TaskRow } from "@/components/tasks/task-row";
import { useApp } from "@/contexts/app-context";
import {
  getAvailableTasksForReview,
  getCompletedPeerReviews,
  getMySubmittedTasksForReview,
  getPeerReviewStatsFromTransactions,
} from "@/lib/database";
import { createClient } from "@/lib/supabase/client";
import {
  CheckCircle2,
  CreditCard,
  FileText,
  History,
  Trophy,
  User,
  Users,
  Zap,
} from "lucide-react";

import { TaskDetailsModal } from "@/components/ui/task-details-modal";
import { economyLabels } from "@/lib/economy-labels";
import {
  parseReviewHistory,
  ReviewHistoryDialog,
} from "@/components/peer-review/review-history-list";
import { Button } from "@/components/ui/button";

// Peer review sits entirely in the Team economy.
const teamLabels = economyLabels("team");

interface PeerReviewStats {
  availableTasksCount: number;
  tasksReviewedByUser: number;
  totalPointsEarned: number;
  totalXpEarned: number;
}

interface AvailableTask {
  id: string;
  task_id: string;
  team_id: string;
  assigned_to_user_id: string | null;
  completed_at: string;
  /** Absent on queue rows: only the assigned reviewer may read it. */
  submission_data?: Record<string, unknown>;
  submission_notes?: string;
  status: "pending_review" | "approved" | "rejected" | "revision_required";
  peer_review_history?: unknown;
  reviewer?: {
    id: string;
    name: string;
    avatar_url?: string;
  } | null;
  tasks: {
    id: string;
    title: string;
    description: string;
    difficulty_level: number;
    base_xp_reward: number;
    base_points_reward: number;
    category: string;
    peer_review_criteria?: Array<{
      category: string;
      points: string[];
    }>;
  } | null;
  teams: {
    id: string;
    name: string;
  } | null;
}

interface CompletedReview {
  id: string;
  task_id: string;
  team_id: string | null;
  assigned_to_user_id: string | null;
  completed_at: string | null;
  updated_at: string;
  submission_data: unknown;
  submission_notes: string | null;
  status: "approved" | "rejected"; // Now only approved/rejected since these are completed reviews
  review_feedback: string | null;
  peer_review_history?: unknown;
  // Additional metadata for individual reviews
  review_index?: number;
  total_reviews?: number;
  reviewer_name?: string;
  reviewer_avatar_url?: string;
  tasks:
    | {
        id: string;
        title: string;
        description: string;
        difficulty_level: number;
        base_xp_reward: number;
        base_points_reward: number;
        category: string;
      }
    | null
    | unknown;
  teams:
    | {
        id: string;
        name: string;
      }
    | null
    | unknown;
  assigned_user: {
    id: string;
    name: string | null;
    avatar_url: string | null;
  } | null;
}

function TableSkeleton({
  columns,
  rows = 3,
}: {
  columns: number;
  rows?: number;
}) {
  return (
    <div className="bg-card overflow-hidden rounded-xl border">
      <div className="overflow-x-auto">
        <table className="w-full">
          <thead className="bg-muted/40">
            <tr className="border-b">
              {Array.from({ length: columns }).map((_, i) => (
                <th key={i} className="px-4 py-3">
                  <Skeleton className="h-4 w-20" />
                </th>
              ))}
            </tr>
          </thead>
          <tbody className="divide-y">
            {Array.from({ length: rows }).map((_, rowIdx) => (
              <tr key={rowIdx} className="border-border/50 border-b">
                {Array.from({ length: columns }).map((_, colIdx) => (
                  <td key={colIdx} className="px-4 py-3">
                    <Skeleton
                      className={`h-4 ${colIdx === 0 ? "w-32" : "w-16"}`}
                    />
                  </td>
                ))}
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}

export default function PeerReviewPage() {
  const router = useRouter();
  const searchParams = useSearchParams();
  const { user, loading: userLoading } = useApp();
  const queryClient = useQueryClient();
  const {
    data: journeys,
    isLoading: journeysLoading,
    isError: journeysError,
  } = usePlatformSettings();

  // UI state only
  const [modalState, setModalState] = useState({
    isOpen: false,
    selectedTask: null as AvailableTask | null,
    isSubmitting: false,
  });
  const [acceptingTaskId, setAcceptingTaskId] = useState<string | null>(null);

  // Tab state synced to URL
  const validTabs = ["available-tests", "my-tests", "my-tasks", "history"];
  const tabFromUrl = searchParams.get("tab");
  const activeTab = validTabs.includes(tabFromUrl ?? "")
    ? tabFromUrl!
    : "available-tests";

  const setActiveTab = useCallback(
    (tab: string) => {
      const params = new URLSearchParams(searchParams.toString());
      if (tab === "available-tests") {
        params.delete("tab");
      } else {
        params.set("tab", tab);
      }
      const query = params.toString();
      router.replace(query ? `?${query}` : window.location.pathname, {
        scroll: false,
      });
    },
    [searchParams, router]
  );

  // React Query: Available tasks for review
  const { data: availableTasks = [], isPending: loadingAvailable } = useQuery({
    queryKey: ["peerReview", "available", user?.id],
    queryFn: () => getAvailableTasksForReview(user!.id),
    enabled: !!user?.id,
  });

  // React Query: My submitted tasks
  const { data: myTasks = [], isPending: loadingMyTasks } = useQuery({
    queryKey: ["peerReview", "myTasks", user?.id],
    queryFn: () => getMySubmittedTasksForReview(user!.id),
    enabled: !!user?.id,
  });

  // React Query: Tasks I accepted for review
  const { data: myAcceptedTasks = [], isPending: loadingAccepted } = useQuery({
    queryKey: ["peerReview", "accepted", user?.id],
    queryFn: async () => {
      const supabase = createClient();
      // eslint-disable-next-line @typescript-eslint/no-explicit-any
      const { data } = await (supabase as any)
        .from("task_progress")
        .select(
          `
          id,
          task_id,
          team_id,
          assigned_to_user_id,
          reviewer_user_id,
          completed_at,
          submission_data,
          peer_review_history,
          tasks(
            id,
            title,
            description,
            difficulty_level,
            base_xp_reward,
            base_points_reward,
            category,
            peer_review_criteria
          ),
          teams(
            id,
            name
          ),
          reviewer:users!reviewer_user_id(
            id,
            name,
            avatar_url
          )
        `
        )
        .eq("reviewer_user_id", user!.id)
        .eq("status", "pending_review");
      return data || [];
    },
    enabled: !!user?.id,
  });

  // React Query: Completed peer reviews
  const { data: completedReviews = [] } = useQuery({
    queryKey: ["peerReview", "completed", user?.id],
    queryFn: () => getCompletedPeerReviews(user!.id),
    enabled: !!user?.id,
  });

  // React Query: Peer review stats
  const { data: statsData } = useQuery({
    queryKey: ["peerReview", "stats", user?.id],
    queryFn: () => getPeerReviewStatsFromTransactions(user!.id),
    enabled: !!user?.id,
  });

  const loading = loadingAvailable || loadingMyTasks || loadingAccepted;

  const peerReviewStats: PeerReviewStats = {
    availableTasksCount: availableTasks.length,
    tasksReviewedByUser: statsData?.tasksReviewedByUser || 0,
    totalPointsEarned: statsData?.totalPointsEarned || 0,
    totalXpEarned: statsData?.totalXpEarned || 0,
  };

  // Handle task ID from notification URL params
  useEffect(() => {
    const taskId = searchParams.get("task");
    if (taskId) {
      // TODO: If taskId is provided, we could auto-open the task modal
      console.log("Task ID from notification:", taskId);
    }
  }, [searchParams]);

  // Alert state for inline feedback
  const [alertState, setAlertState] = useState<{
    variant: "success" | "error" | "info";
    message: string;
    description?: string;
  } | null>(null);

  // Auto-dismiss alert after 4 seconds
  useEffect(() => {
    if (alertState) {
      const timer = setTimeout(() => setAlertState(null), 4000);
      return () => clearTimeout(timer);
    }
  }, [alertState]);

  // Mutation: Accept task for review with optimistic update
  const acceptTaskMutation = useMutation({
    mutationFn: async (taskId: string) => {
      const supabase = createClient();
      // eslint-disable-next-line @typescript-eslint/no-explicit-any
      const { data, error } = await (supabase as any).rpc(
        "accept_external_task_for_review",
        { p_progress_id: taskId }
      );
      if (error) throw error;
      if (!data?.success)
        throw new Error(data?.error || "Failed to accept task");
      return { taskId };
    },
    onMutate: async (taskId) => {
      // Cancel outgoing refetches
      await queryClient.cancelQueries({ queryKey: ["peerReview"] });

      // Get current available tasks from cache
      const currentAvailableTasks =
        queryClient.getQueryData<AvailableTask[]>([
          "peerReview",
          "available",
          user?.id,
        ]) || [];

      // Find the task being accepted
      const acceptedTask = currentAvailableTasks.find(
        (task) => task.id === taskId
      );
      if (!acceptedTask) return;

      // Optimistically update cache
      queryClient.setQueryData(
        ["peerReview", "accepted", user?.id],
        (old: AvailableTask[] = []) => [...old, acceptedTask]
      );
      queryClient.setQueryData(
        ["peerReview", "available", user?.id],
        (old: AvailableTask[] = []) => old.filter((task) => task.id !== taskId)
      );

      // Switch tab and open modal
      setActiveTab("my-tests");
      setModalState({
        isOpen: true,
        selectedTask: acceptedTask,
        isSubmitting: false,
      });
      setAcceptingTaskId(taskId);

      return { acceptedTask };
    },
    onSuccess: () => {
      // Load the full task (submission, history) now that it is ours.
      queryClient.invalidateQueries({
        queryKey: ["peerReview", "accepted", user?.id],
      });
      setAlertState({
        variant: "success",
        message: "Task accepted for review",
        description: 'Check the "My Tests" tab to begin testing.',
      });
    },
    onError: () => {
      // Revert optimistic update
      queryClient.invalidateQueries({ queryKey: ["peerReview"] });
      setAlertState({
        variant: "error",
        message: "Failed to accept task for review",
        description:
          "Please try again or contact support if the issue persists.",
      });
    },
    onSettled: () => {
      setAcceptingTaskId(null);
    },
  });

  const acceptTaskForReview = (taskId: string) => {
    if (!user?.id) return;
    if (myAcceptedTasks.length > 0) {
      setAlertState({
        variant: "info",
        message: "Review limit reached",
        description:
          "You can only review one task at a time. Please complete your current review first.",
      });
      return;
    }
    acceptTaskMutation.mutate(taskId);
  };

  // History tab: the review whose full history dialog is open.
  const [historyReview, setHistoryReview] = useState<CompletedReview | null>(
    null
  );

  const openReviewModal = (task: AvailableTask) => {
    setModalState({ isOpen: true, selectedTask: task, isSubmitting: false });
  };

  // Mutation: Submit review with optimistic update
  const submitReviewMutation = useMutation({
    mutationFn: async ({
      taskId,
      progressId,
      feedback,
      decision,
      isContinuation,
    }: {
      taskId: string;
      progressId: string;
      feedback: string;
      decision: "accepted" | "rejected";
      isContinuation: boolean;
    }) => {
      const supabase = createClient();
      // eslint-disable-next-line @typescript-eslint/no-explicit-any
      const { data, error } = await (supabase as any).rpc(
        "submit_external_peer_review",
        {
          p_progress_id: progressId,
          p_decision: decision,
          p_feedback: feedback || null,
          p_is_continuation: isContinuation,
        }
      );
      if (error) throw error;
      if (!data?.success)
        throw new Error(data?.error || "Failed to submit review");
      // What the server actually paid. A third and later rejection of the
      // same task pays nothing (fee cap, peer_review_fixes_v1).
      const paid = data.reviewer_reward as
        { xp_earned?: number; points_earned?: number } | undefined;
      return {
        taskId,
        decision,
        feedback,
        paidXp: Number(paid?.xp_earned ?? 0),
        paidPoints: Number(paid?.points_earned ?? 0),
      };
    },
    onMutate: async ({ progressId }) => {
      await queryClient.cancelQueries({ queryKey: ["peerReview"] });

      // Remove from accepted tasks
      queryClient.setQueryData(
        ["peerReview", "accepted", user?.id],
        (old: AvailableTask[] = []) =>
          old.filter((task) => task.id !== progressId)
      );

      // Close modal immediately
      setModalState({ isOpen: false, selectedTask: null, isSubmitting: false });
    },
    onSuccess: (result, variables) => {
      const estimatedXP = result.paidXp;
      const estimatedPoints = result.paidPoints;
      const wasPaid = estimatedXP > 0 || estimatedPoints > 0;

      posthog.capture("peer_review_submitted", {
        task_id: variables.taskId,
        progress_id: variables.progressId,
        decision: variables.decision,
        is_continuation: variables.isContinuation,
        has_feedback: Boolean(variables.feedback),
        estimated_xp: estimatedXP,
        estimated_points: estimatedPoints,
      });

      const reviewType = variables.isContinuation
        ? "Follow-up review"
        : "Review";
      toast.success(`${reviewType} submitted successfully! \u2705`, {
        description: wasPaid
          ? `Task ${variables.decision}. You earned ${estimatedXP} ${teamLabels.xp} and ${estimatedPoints} ${teamLabels.points}.`
          : `Task ${variables.decision}. No reward this time: only the first two rejections of a task are paid.`,
        duration: 5000,
      });

      invalidateNotifications(queryClient, user?.id);
      queryClient.invalidateQueries({ queryKey: ["peerReview"] });
      queryClient.invalidateQueries({ queryKey: ["dashboard"] });
    },
    onError: (error: Error) => {
      queryClient.invalidateQueries({ queryKey: ["peerReview"] });

      if (error.message?.includes("DUPLICATE PREVENTION")) {
        toast.error("Review Submission Error", {
          description:
            "You have already reviewed this task. Refreshing the page to update your view.",
          duration: 6000,
        });
        setTimeout(() => window.location.reload(), 2000);
      } else {
        toast.error("Failed to submit review", {
          description:
            error.message ||
            "Please try again or contact support if the issue persists.",
        });
      }
    },
  });

  const submitReview = (
    feedback: string,
    decision: "accepted" | "rejected"
  ) => {
    if (!modalState.selectedTask || !decision || !user?.id) return;
    if (modalState.isSubmitting) return;

    const hasPreviouslyReviewedTask = completedReviews.some(
      (review) => review.task_id === modalState.selectedTask!.task_id
    );
    const isAssignedReviewer = modalState.selectedTask.reviewer?.id === user.id;
    const isValidContinuation = isAssignedReviewer || hasPreviouslyReviewedTask;

    if (hasPreviouslyReviewedTask && !isValidContinuation) {
      toast.error("Already Reviewed", {
        description:
          "You have already reviewed this task. Refreshing to sync your view.",
        duration: 4000,
      });
      setTimeout(() => window.location.reload(), 1500);
      return;
    }

    setModalState((prev) => ({ ...prev, isSubmitting: true }));

    submitReviewMutation.mutate({
      taskId: modalState.selectedTask.task_id,
      progressId: modalState.selectedTask.id,
      feedback,
      decision,
      isContinuation: isValidContinuation,
    });
  };

  // Journey guard: peer review only exists in the Team Journey phase, so
  // students lose this page while it is off. Admins keep access. Only a
  // successful settings read may redirect — a failed fetch falls back to
  // JOURNEY_DEFAULTS and must never bounce anyone off the page.
  const settingsSettled = !journeysLoading && !userLoading;
  const guardReady = settingsSettled && !journeysError;
  if (guardReady && !journeys.teamJourney && user?.primary_role !== "admin") {
    redirect("/dashboard");
  }
  if (!settingsSettled) {
    return (
      <div className="space-y-6">
        <Skeleton className="h-9 w-48" />
        <div className="grid grid-cols-1 gap-4 md:grid-cols-2 lg:grid-cols-4">
          {Array.from({ length: 4 }).map((_, i) => (
            <Skeleton key={i} className="h-28 rounded-xl" />
          ))}
        </div>
        <Skeleton className="h-64 rounded-xl" />
      </div>
    );
  }

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="space-y-1">
        <h1 className="text-2xl font-semibold tracking-tight sm:text-3xl">
          Peer Review
        </h1>
        <p className="text-muted-foreground text-sm">
          Review other teams&apos; work, earn a share of the reward, and track
          your own submissions.
        </p>
      </div>

      {/* Stats Cards Grid */}
      <div className="grid grid-cols-1 gap-4 md:grid-cols-2 lg:grid-cols-4">
        <StatsCardComponent
          title="Reviews Available"
          value={
            loading ? "..." : peerReviewStats.availableTasksCount.toString()
          }
          subtitle="Available for review"
          icon={FileText}
          iconColor="text-primary"
        />
        <StatsCardComponent
          title="Tasks Reviewed By You"
          value={
            loading ? "..." : peerReviewStats.tasksReviewedByUser.toString()
          }
          subtitle="Reviews completed"
          icon={User}
          iconColor="text-primary"
        />
        <StatsCardComponent
          title={`${teamLabels.points} Earned`}
          value={loading ? "..." : peerReviewStats.totalPointsEarned.toString()}
          subtitle="From peer reviews"
          icon={CreditCard}
          iconColor="text-primary"
        />
        <StatsCardComponent
          title={`${teamLabels.xp} Earned`}
          value={loading ? "..." : peerReviewStats.totalXpEarned.toString()}
          subtitle="From peer reviews"
          icon={Zap}
          iconColor="text-primary"
        />
      </div>

      {/* Tabs */}
      <Tabs value={activeTab} onValueChange={setActiveTab} className="w-full">
        <TabsList className="h-9">
          <TabsTrigger value="available-tests" className="gap-2 px-4">
            <Trophy className="h-3.5 w-3.5" />
            Available Reviews
          </TabsTrigger>
          <TabsTrigger value="my-tests" className="gap-2 px-4">
            <CheckCircle2 className="h-3.5 w-3.5" />
            My Reviews
          </TabsTrigger>
          <TabsTrigger value="my-tasks" className="gap-2 px-4">
            <Users className="h-3.5 w-3.5" />
            My Tasks
          </TabsTrigger>
          <TabsTrigger value="history" className="gap-2 px-4">
            <History className="h-3.5 w-3.5" />
            History
          </TabsTrigger>
        </TabsList>

        <TabsContent value="available-tests" className="mt-4">
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ duration: 0.2 }}
            className="space-y-6"
          >
            <AnimatePresence>
              {alertState && (
                <motion.div
                  initial={{ opacity: 0, height: 0 }}
                  animate={{ opacity: 1, height: "auto" }}
                  exit={{ opacity: 0, height: 0 }}
                  transition={{ duration: 0.2 }}
                >
                  <InlineAlert
                    variant={alertState.variant}
                    message={alertState.message}
                    description={alertState.description}
                    onDismiss={() => setAlertState(null)}
                  />
                </motion.div>
              )}
            </AnimatePresence>

            {myAcceptedTasks.length > 0 && (
              <div className="bg-primary/5 border-primary/20 rounded-lg border p-4">
                <p className="text-primary text-sm">
                  <strong>Note:</strong> You currently have{" "}
                  {myAcceptedTasks.length} task(s) for review. Complete your
                  current review before accepting new tasks.
                </p>
              </div>
            )}

            {loading ? (
              <TableSkeleton columns={6} rows={3} />
            ) : (
              <div className="bg-card overflow-hidden rounded-xl border">
                <div className="overflow-x-auto">
                  <table className="w-full">
                    <thead className="bg-muted/40">
                      <tr className="border-b">
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Task to Test
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Team
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Reviewer {teamLabels.xp} (10%)
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Reviewer {teamLabels.points} (10%)
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Submitted
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-right text-xs font-medium whitespace-nowrap">
                          Action
                        </th>
                      </tr>
                    </thead>
                    <tbody className="divide-y">
                      {availableTasks.length === 0 ? (
                        <tr>
                          <td
                            colSpan={6}
                            className="text-muted-foreground px-4 py-10 text-center text-sm"
                          >
                            No submitted tasks for review
                          </td>
                        </tr>
                      ) : (
                        (availableTasks as AvailableTask[])
                          .filter((task) => task.tasks && task.teams) // Filter out tasks with null relations
                          .map((task) => (
                            <TaskRow
                              key={task.id}
                              task={task}
                              variant="available"
                              onAction={() => acceptTaskForReview(task.id)}
                              actionLoading={acceptingTaskId === task.id}
                              reviewerReward={true}
                              actionButtonText={
                                acceptingTaskId === task.id
                                  ? "Accepting..."
                                  : myAcceptedTasks.length > 0
                                    ? "Max 1 Task"
                                    : "Accept Review"
                              }
                              actionButtonDisabled={
                                acceptingTaskId === task.id ||
                                myAcceptedTasks.length > 0
                              }
                              actionButtonVariant="default"
                            />
                          ))
                      )}
                    </tbody>
                  </table>
                </div>
              </div>
            )}
          </motion.div>
        </TabsContent>

        <TabsContent value="my-tests" className="mt-4">
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ duration: 0.2 }}
            className="space-y-6"
          >
            <AnimatePresence>
              {alertState && (
                <motion.div
                  initial={{ opacity: 0, height: 0 }}
                  animate={{ opacity: 1, height: "auto" }}
                  exit={{ opacity: 0, height: 0 }}
                  transition={{ duration: 0.2 }}
                >
                  <InlineAlert
                    variant={alertState.variant}
                    message={alertState.message}
                    description={alertState.description}
                    onDismiss={() => setAlertState(null)}
                  />
                </motion.div>
              )}
            </AnimatePresence>

            <div className="bg-card overflow-hidden rounded-xl border">
              <div className="overflow-x-auto">
                <table className="w-full">
                  <thead className="bg-muted/40">
                    <tr className="border-b">
                      <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                        Task to Review
                      </th>
                      <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                        Team
                      </th>
                      <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                        Reviewer {teamLabels.xp} (10%)
                      </th>
                      <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                        Reviewer {teamLabels.points} (10%)
                      </th>
                      <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                        Submitted
                      </th>
                      <th className="text-muted-foreground px-4 py-3 text-right text-xs font-medium whitespace-nowrap">
                        Action
                      </th>
                    </tr>
                  </thead>
                  <tbody className="divide-y">
                    {myAcceptedTasks.length === 0 ? (
                      <tr>
                        <td
                          colSpan={6}
                          className="text-muted-foreground px-4 py-10 text-center text-sm"
                        >
                          No tasks accepted for review yet
                        </td>
                      </tr>
                    ) : (
                      (myAcceptedTasks as AvailableTask[]).map((task) => (
                        <TaskRow
                          key={task.id}
                          task={task}
                          variant="review"
                          reviewerReward={true}
                          onAction={() => openReviewModal(task)}
                          actionButtonText="Review Submission"
                        />
                      ))
                    )}
                  </tbody>
                </table>
              </div>
            </div>
          </motion.div>
        </TabsContent>

        <TabsContent value="my-tasks" className="mt-4">
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ duration: 0.2 }}
            className="space-y-6"
          >
            <AnimatePresence>
              {alertState && (
                <motion.div
                  initial={{ opacity: 0, height: 0 }}
                  animate={{ opacity: 1, height: "auto" }}
                  exit={{ opacity: 0, height: 0 }}
                  transition={{ duration: 0.2 }}
                >
                  <InlineAlert
                    variant={alertState.variant}
                    message={alertState.message}
                    description={alertState.description}
                    onDismiss={() => setAlertState(null)}
                  />
                </motion.div>
              )}
            </AnimatePresence>

            {loading ? (
              <TableSkeleton columns={6} rows={3} />
            ) : (
              <div className="bg-card overflow-hidden rounded-xl border">
                <div className="overflow-x-auto">
                  <table className="w-full">
                    <thead className="bg-muted/40">
                      <tr className="border-b">
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Task
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Team
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Status
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Submitted
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-right text-xs font-medium whitespace-nowrap">
                          Action
                        </th>
                      </tr>
                    </thead>
                    <tbody className="divide-y">
                      {myTasks.length === 0 ? (
                        <tr>
                          <td
                            colSpan={6}
                            className="text-muted-foreground px-4 py-10 text-center text-sm"
                          >
                            You haven&apos;t submitted any tasks for review
                          </td>
                        </tr>
                      ) : (
                        (myTasks as AvailableTask[])
                          .filter((task) => task.tasks && task.teams) // Filter out tasks with null relations
                          .map((task) => (
                            <TaskRow
                              key={task.id}
                              task={task}
                              variant="submitted"
                              onAction={() => {
                                router.push(
                                  `/dashboard/team-journey/task/${task.id}`
                                );
                              }}
                              actionLoading={false}
                              actionButtonText="View Feedback"
                              actionButtonDisabled={
                                !(
                                  task.status === "approved" ||
                                  task.status === "rejected" ||
                                  task.status === "revision_required"
                                )
                              }
                              actionButtonVariant="outline"
                              showStatus={true}
                            />
                          ))
                      )}
                    </tbody>
                  </table>
                </div>
              </div>
            )}
          </motion.div>
        </TabsContent>

        <TabsContent value="history" className="mt-4">
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ duration: 0.2 }}
            className="space-y-6"
          >
            {loading ? (
              <TableSkeleton columns={7} rows={3} />
            ) : (
              <div className="bg-card overflow-hidden rounded-xl border">
                <div className="overflow-x-auto">
                  <table className="w-full">
                    <thead className="bg-muted/40">
                      <tr className="border-b">
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Task Reviewed
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Team
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Assignee
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          {teamLabels.xp} Earned
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          {teamLabels.points} Earned
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Status
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-left text-xs font-medium whitespace-nowrap">
                          Reviewed
                        </th>
                        <th className="text-muted-foreground px-4 py-3 text-right text-xs font-medium whitespace-nowrap">
                          History
                        </th>
                      </tr>
                    </thead>
                    <tbody className="divide-y">
                      {completedReviews.length === 0 ? (
                        <tr>
                          <td
                            colSpan={8}
                            className="text-muted-foreground px-4 py-10 text-center text-sm"
                          >
                            You haven&apos;t completed any peer reviews yet
                          </td>
                        </tr>
                      ) : (
                        completedReviews
                          .filter((review) => review.tasks && review.teams) // Filter out reviews with null relations
                          .map((review) => (
                            <tr key={review.id} className="hover:bg-muted/40">
                              {/* Task Name */}
                              <td className="px-4 py-3">
                                <div className="flex items-center gap-3">
                                  <div>
                                    <div className="flex items-center gap-2">
                                      <div className="text-sm font-medium">
                                        {review.tasks &&
                                        typeof review.tasks === "object" &&
                                        "title" in review.tasks
                                          ? String(review.tasks.title)
                                          : "Unknown Task"}
                                      </div>
                                      {review.total_reviews &&
                                        review.total_reviews > 1 && (
                                          <Badge
                                            variant="secondary"
                                            className="text-xs"
                                          >
                                            Review{" "}
                                            {(review.review_index || 0) + 1}/
                                            {review.total_reviews}
                                          </Badge>
                                        )}
                                    </div>
                                    <div className="text-muted-foreground max-w-xs truncate text-xs">
                                      {review.tasks &&
                                      typeof review.tasks === "object" &&
                                      "description" in review.tasks
                                        ? String(review.tasks.description)
                                        : ""}
                                    </div>
                                  </div>
                                </div>
                              </td>

                              {/* Team */}
                              <td className="px-4 py-3">
                                <div className="flex items-center gap-2">
                                  <div className="bg-primary/60 h-1.5 w-1.5 rounded-full"></div>
                                  <span className="text-sm font-medium">
                                    {review.teams &&
                                    typeof review.teams === "object" &&
                                    "name" in review.teams
                                      ? String(review.teams.name)
                                      : "Unknown Team"}
                                  </span>
                                </div>
                              </td>

                              {/* Assignee */}
                              <td className="px-4 py-3">
                                <div className="flex items-center gap-2">
                                  <Avatar className="h-6 w-6">
                                    <AvatarImage
                                      src={
                                        review.assigned_user?.avatar_url ||
                                        "/avatars/default.jpg"
                                      }
                                      alt={review.assigned_user?.name || "User"}
                                    />
                                    <AvatarFallback className="bg-primary/10 text-primary text-xs font-semibold">
                                      {review.assigned_user?.name
                                        ?.charAt(0)
                                        .toUpperCase() || "U"}
                                    </AvatarFallback>
                                  </Avatar>
                                  <span className="text-sm font-medium">
                                    {review.assigned_user?.name ||
                                      "Unknown User"}
                                  </span>
                                </div>
                              </td>

                              {/* XP Earned */}
                              <td className="px-4 py-3">
                                <div className="flex items-center gap-1">
                                  <Zap className="text-primary h-3.5 w-3.5" />
                                  <span className="text-sm font-medium">
                                    {Math.max(
                                      1,
                                      Math.round(
                                        (review.tasks &&
                                        typeof review.tasks === "object" &&
                                        "base_xp_reward" in review.tasks
                                          ? Number(
                                              review.tasks.base_xp_reward
                                            ) || 0
                                          : 0) * 0.1
                                      )
                                    )}
                                  </span>
                                </div>
                              </td>

                              {/* Points Earned */}
                              <td className="px-4 py-3">
                                <div className="flex items-center gap-1">
                                  <CreditCard className="text-primary h-3.5 w-3.5" />
                                  <span className="text-sm font-medium">
                                    {Math.max(
                                      1,
                                      Math.round(
                                        (review.tasks &&
                                        typeof review.tasks === "object" &&
                                        "base_points_reward" in review.tasks
                                          ? Number(
                                              review.tasks.base_points_reward
                                            ) || 0
                                          : 0) * 0.1
                                      )
                                    )}
                                  </span>
                                </div>
                              </td>

                              {/* Status */}
                              <td className="px-4 py-3">
                                <span
                                  className={
                                    review.status === "approved"
                                      ? "rounded-full bg-green-500/10 px-2 py-0.5 text-[11px] font-medium text-green-700 dark:text-green-400"
                                      : "rounded-full bg-red-500/10 px-2 py-0.5 text-[11px] font-medium text-red-700 dark:text-red-400"
                                  }
                                >
                                  {review.status === "approved"
                                    ? "Approved"
                                    : "Rejected"}
                                </span>
                              </td>

                              {/* Reviewed Date */}
                              <td className="px-4 py-3">
                                <div className="text-muted-foreground text-sm">
                                  {new Date(
                                    review.updated_at
                                  ).toLocaleDateString("en-US", {
                                    year: "numeric",
                                    month: "short",
                                    day: "numeric",
                                  })}
                                </div>
                              </td>

                              {/* Full review history of the task */}
                              <td className="px-4 py-3 text-right">
                                <Button
                                  variant="outline"
                                  size="sm"
                                  className="h-7 text-xs"
                                  onClick={() => setHistoryReview(review)}
                                >
                                  View
                                </Button>
                              </td>
                            </tr>
                          ))
                      )}
                    </tbody>
                  </table>
                </div>
              </div>
            )}
          </motion.div>
        </TabsContent>
      </Tabs>

      {/* Review Modal */}
      <ReviewHistoryDialog
        open={historyReview !== null}
        onOpenChange={(open) => {
          if (!open) setHistoryReview(null);
        }}
        taskTitle={
          (historyReview?.tasks as { title?: string } | null)?.title ?? "Task"
        }
        teamName={(historyReview?.teams as { name?: string } | null)?.name}
        history={parseReviewHistory(historyReview?.peer_review_history)}
      />

      <TaskDetailsModal
        mode="review"
        economy="team"
        isOpen={modalState.isOpen}
        onClose={() =>
          setModalState({
            isOpen: false,
            selectedTask: null,
            isSubmitting: false,
          })
        }
        // The queue row has no submission; the accepted query brings it once
        // the review is ours, so prefer that copy of the task.
        taskData={
          myAcceptedTasks.find(
            (t: AvailableTask) => t.id === modalState.selectedTask?.id
          ) ||
          modalState.selectedTask ||
          undefined
        }
        onReviewSubmit={async (
          feedback: string,
          decision: "accepted" | "rejected"
        ) => {
          await submitReview(feedback, decision);
        }}
        submittingReview={modalState.isSubmitting}
      />

      {/* Feedback Modal */}
      {/* Feedback modal removed: selectedFeedbackTask was unused and removed */}
    </div>
  );
}
