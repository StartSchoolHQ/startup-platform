import { formatDistanceToNow } from "date-fns";
import { AlertCircle, Loader2 } from "lucide-react";
import Link from "next/link";
import { Button } from "@/components/ui/button";
import type { FindTeammatesData } from "@/types/find-teammates";
import { PersonCard, PersonCardSkeleton } from "./person-card";

function Notice({ children }: { children: React.ReactNode }) {
  return (
    <p className="text-muted-foreground rounded-lg border border-dashed px-4 py-6 text-center text-sm">
      {children}
    </p>
  );
}

/** "Your matches": the suggestions, or whichever state explains their absence. */
export function MatchList({
  data,
  computing,
  failed,
  onRetry,
}: {
  data: FindTeammatesData;
  /** A recompute is running, here or in another tab. */
  computing: boolean;
  failed: boolean;
  onRetry: () => void;
}) {
  const { matches, run, me } = data;

  return (
    <section className="space-y-3">
      <div className="flex flex-wrap items-baseline justify-between gap-2">
        <h2 className="text-lg font-semibold">Your matches</h2>
        {computing && matches.length > 0 ? (
          <span className="text-muted-foreground flex items-center gap-1.5 text-sm">
            <Loader2 className="h-3.5 w-3.5 animate-spin" />
            Updating…
          </span>
        ) : (
          run.finished_at &&
          run.status === "done" && (
            <span className="text-muted-foreground text-sm">
              Updated{" "}
              {formatDistanceToNow(new Date(run.finished_at), {
                addSuffix: true,
              })}
            </span>
          )
        )}
      </div>

      {!me.card_ready ? (
        <Notice>
          Update your founder card to get matches.{" "}
          <Link
            href="/dashboard/account"
            className="text-foreground font-medium underline underline-offset-4"
          >
            Open your founder card
          </Link>
        </Notice>
      ) : failed && !computing ? (
        <div
          role="alert"
          className="flex flex-wrap items-center justify-between gap-3 rounded-lg bg-red-500/5 px-4 py-3 text-sm text-red-700 dark:text-red-400"
        >
          <span className="flex items-center gap-2">
            <AlertCircle className="h-4 w-4 shrink-0" />
            We couldn&apos;t work out your matches. Your card is fine — this is
            on our side.
          </span>
          <Button variant="outline" size="sm" onClick={onRetry}>
            Try again
          </Button>
        </div>
      ) : null}

      {matches.length > 0 ? (
        <div className="space-y-3">
          {matches.map((m) => (
            <PersonCard key={m.person.id} person={m.person} match={m} />
          ))}
        </div>
      ) : computing ? (
        <div className="space-y-3" aria-busy="true">
          <p className="text-muted-foreground text-sm">
            Finding your matches… this takes about 20 seconds.
          </p>
          <PersonCardSkeleton />
          <PersonCardSkeleton />
          <PersonCardSkeleton />
        </div>
      ) : (
        me.card_ready &&
        !failed &&
        run.status === "done" && (
          <Notice>No strong fits right now. Browse everyone below.</Notice>
        )
      )}
    </section>
  );
}
