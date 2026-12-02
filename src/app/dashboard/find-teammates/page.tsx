"use client";

import { AlertCircle } from "lucide-react";
import { redirect } from "next/navigation";
import { Button } from "@/components/ui/button";
import { MatchList } from "@/components/find-teammates/match-list";
import { PeopleList } from "@/components/find-teammates/people-list";
import { PersonCardSkeleton } from "@/components/find-teammates/person-card";
import { useApp } from "@/contexts/app-context";
import { useFindTeammates } from "@/hooks/use-find-teammates";
import { usePlatformSettings } from "@/hooks/use-platform-settings";
import { matchRunState } from "@/lib/find-teammates/run-state";

function Header() {
  return (
    <div className="space-y-1">
      <h1 className="text-3xl font-bold tracking-tight">Find teammates</h1>
      <p className="text-muted-foreground max-w-2xl text-sm">
        People who fit what you&apos;re looking for. Reach out and talk first —
        when you agree, one of you creates the team and invites the other.
      </p>
    </div>
  );
}

/**
 * /dashboard/find-teammates — read-only suggestions of students without a
 * team. Open while Team Journey is on (admins always). Nothing here writes
 * to teams: students reach out by email and team up in the team dialog.
 */
export default function FindTeammatesPage() {
  const { user, loading: userLoading } = useApp();
  const {
    data: journeys,
    isLoading: journeysLoading,
    isError: journeysError,
  } = usePlatformSettings();

  // Same journey guard as the Team Journey pages: only a successful settings
  // read may redirect, and admins always keep access.
  const settingsSettled = !journeysLoading && !userLoading;
  const guardReady = settingsSettled && !journeysError;
  const isAdmin = user?.primary_role === "admin";
  const open = journeys.teamJourney || isAdmin;

  const { data, isLoading, isError, refetch, refresh } = useFindTeammates(
    settingsSettled && open
  );

  if (guardReady && !open) {
    redirect("/dashboard");
  }

  if (!settingsSettled || (open && isLoading)) {
    return (
      <div className="space-y-6">
        <Header />
        <div className="space-y-3" aria-busy="true">
          <PersonCardSkeleton />
          <PersonCardSkeleton />
          <PersonCardSkeleton />
        </div>
      </div>
    );
  }

  if (isError || !data) {
    return (
      <div className="space-y-6">
        <Header />
        <div
          role="alert"
          className="flex flex-wrap items-center justify-between gap-3 rounded-lg bg-red-500/5 px-4 py-3 text-sm text-red-700 dark:text-red-400"
        >
          <span className="flex items-center gap-2">
            <AlertCircle className="h-4 w-4 shrink-0" />
            Couldn&apos;t load Find teammates. Check your connection and try
            again.
          </span>
          <Button variant="outline" size="sm" onClick={() => refetch()}>
            Try again
          </Button>
        </div>
      </div>
    );
  }

  const { computing, failed } = matchRunState(data.run.status, refresh);

  return (
    <div className="space-y-8">
      <Header />
      {data.me.on_team && (
        <p className="bg-muted/50 rounded-lg px-4 py-3 text-sm">
          Looking for one more person for your team? These students don&apos;t
          have a team yet.
        </p>
      )}
      <MatchList
        data={data}
        computing={computing}
        failed={failed}
        onRetry={() => refresh.mutate({ manual: true })}
      />
      <PeopleList people={data.people} />
    </div>
  );
}
