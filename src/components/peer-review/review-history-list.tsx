import { CheckCircle2, XCircle } from "lucide-react";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";
import { formatDate } from "@/lib/date-utils";
import {
  peerReviewHistorySchema,
  type PeerReviewHistory,
  type PeerReviewHistoryEntry,
} from "@/lib/validation-schemas";

/** Reads `task_progress.peer_review_history`; anything unreadable is empty. */
export function parseReviewHistory(raw: unknown): PeerReviewHistory {
  const parsed = peerReviewHistorySchema.safeParse(raw);
  return parsed.success ? parsed.data : [];
}

function eventTitle(entry: PeerReviewHistoryEntry): string {
  const who = entry.reviewer_name || "A reviewer";
  switch (entry.event_type) {
    case "submitted_for_review":
      return "Submitted for peer review";
    case "reviewer_assigned":
      return `${who} picked up the review`;
    case "reviewer_released":
      return `${who} did not finish in time; back in the queue`;
    case "reviewer_removed":
      return `${who} was taken off the review`;
    case "review_completed":
      return entry.decision === "approved"
        ? `Approved by ${who}`
        : entry.decision === "rejected"
          ? `Rejected by ${who}`
          : `Reviewed by ${who}`;
    default:
      return entry.event_type.replace(/_/g, " ");
  }
}

/**
 * Every recorded step of a task's peer review, oldest first: submissions,
 * who picked it up, each decision with its feedback. The same list for
 * everyone in the process: the team, the reviewer, admins.
 */
export function ReviewHistoryList({
  history,
  emptyText = "No review history yet.",
}: {
  history: PeerReviewHistory;
  emptyText?: string;
}) {
  const entries = [...history].sort(
    (a, b) => new Date(a.timestamp).getTime() - new Date(b.timestamp).getTime()
  );

  if (entries.length === 0) {
    return <p className="text-muted-foreground text-sm">{emptyText}</p>;
  }

  return (
    <ol className="space-y-2">
      {entries.map((entry, index) => (
        <li key={index} className="flex gap-3 rounded-lg border p-3 text-sm">
          <span className="mt-0.5 flex h-4 w-4 shrink-0 items-center justify-center">
            {entry.event_type === "review_completed" &&
            entry.decision === "approved" ? (
              <CheckCircle2 className="h-4 w-4 text-green-600" />
            ) : entry.event_type === "review_completed" &&
              entry.decision === "rejected" ? (
              <XCircle className="text-destructive h-4 w-4" />
            ) : (
              <span className="bg-muted-foreground/60 h-2 w-2 rounded-full" />
            )}
          </span>
          <div className="min-w-0 flex-1">
            <p className="font-medium">{eventTitle(entry)}</p>
            <p className="text-muted-foreground text-xs">
              {formatDate(entry.timestamp)}
            </p>
            {entry.feedback && (
              <p className="bg-muted/40 mt-2 rounded-md p-2 whitespace-pre-wrap">
                {entry.feedback}
              </p>
            )}
          </div>
        </li>
      ))}
    </ol>
  );
}

/** The history in a dialog, for table rows that only have room for a button. */
export function ReviewHistoryDialog({
  open,
  onOpenChange,
  taskTitle,
  teamName,
  history,
}: {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  taskTitle: string;
  teamName?: string;
  history: PeerReviewHistory;
}) {
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent className="max-h-[85vh] max-w-xl overflow-y-auto">
        <DialogHeader>
          <DialogTitle>Review history</DialogTitle>
          <DialogDescription>
            {taskTitle}
            {teamName ? ` · ${teamName}` : ""}
          </DialogDescription>
        </DialogHeader>
        <ReviewHistoryList history={history} />
      </DialogContent>
    </Dialog>
  );
}
