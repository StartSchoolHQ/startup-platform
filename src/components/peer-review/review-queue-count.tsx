"use client";

import { useQuery } from "@tanstack/react-query";
import { useApp } from "@/contexts/app-context";
import { getAvailableTasksForReview } from "@/lib/database";

/**
 * Small count next to "Peer Review" in the sidebar: team tasks waiting for a
 * reviewer that this user could take. Shares the Peer Review page's query
 * (same key), so accepting or finishing a review there updates it. Renders
 * nothing while the queue is empty.
 */
export function ReviewQueueCount() {
  const { user } = useApp();

  const { data: waiting = [] } = useQuery({
    queryKey: ["peerReview", "available", user?.id],
    queryFn: () => getAvailableTasksForReview(user!.id),
    enabled: !!user?.id,
    staleTime: 2 * 60 * 1000,
  });

  if (waiting.length === 0) return null;

  return (
    <span
      className="bg-primary/10 text-primary ml-auto rounded-full px-1.5 text-[10px] font-semibold tabular-nums"
      aria-label={`${waiting.length} waiting for review`}
    >
      {waiting.length}
    </span>
  );
}
