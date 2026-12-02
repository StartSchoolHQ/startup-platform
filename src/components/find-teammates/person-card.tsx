"use client";

import { ChevronDown } from "lucide-react";
import { Avatar, AvatarFallback, AvatarImage } from "@/components/ui/avatar";
import { Badge } from "@/components/ui/badge";
import { Card } from "@/components/ui/card";
import {
  Collapsible,
  CollapsibleContent,
  CollapsibleTrigger,
} from "@/components/ui/collapsible";
import {
  HOURS_LABELS,
  WORK_PLACE_LABELS,
} from "@/components/profile/founder-card-copy";
import { LeanBadge } from "@/components/profile/lean-badge";
import type { TeammateMatch, TeammatePerson } from "@/types/find-teammates";
import { CopyEmailButton } from "./copy-email-button";

const STRENGTH_LABEL: Record<TeammateMatch["strength"], string> = {
  strong: "Strong match",
  good: "Good match",
};

function initials(name: string): string {
  return name
    .split(/\s+/)
    .filter(Boolean)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");
}

function Fact({ label, text }: { label: string; text: string }) {
  return (
    <div className="space-y-0.5">
      <dt className="text-muted-foreground text-xs font-medium">{label}</dt>
      <dd className="text-sm whitespace-pre-line">{text}</dd>
    </div>
  );
}

/**
 * One student on the Find teammates page. With `match` it is a suggestion
 * (strength + the model's reason, rendered as plain text); without, a row of
 * the browse list.
 */
export function PersonCard({
  person,
  match,
}: {
  person: TeammatePerson;
  match?: Pick<TeammateMatch, "strength" | "reason">;
}) {
  const work = [
    person.hours_per_week && `${HOURS_LABELS[person.hours_per_week]} h/week`,
    person.work_place && WORK_PLACE_LABELS[person.work_place],
  ].filter(Boolean);

  return (
    <Card className="gap-0 p-4 sm:p-5">
      <div className="flex items-start gap-3">
        <Avatar className="h-10 w-10 shrink-0">
          <AvatarImage src={person.avatar_url ?? undefined} alt="" />
          <AvatarFallback>{initials(person.name)}</AvatarFallback>
        </Avatar>
        <div className="min-w-0 flex-1 space-y-1">
          <div className="flex flex-wrap items-center gap-2">
            <h3 className="truncate font-semibold">{person.name}</h3>
            <LeanBadge lean={person.background_lean} />
            {match && (
              <Badge
                variant={match.strength === "strong" ? "default" : "secondary"}
              >
                {STRENGTH_LABEL[match.strength]}
              </Badge>
            )}
          </div>
          <div className="flex flex-wrap items-center gap-x-3 gap-y-0.5">
            {work.length > 0 && (
              <span className="text-muted-foreground text-sm">
                {work.join(" · ")}
              </span>
            )}
            <CopyEmailButton email={person.email} />
          </div>
        </div>
      </div>

      {match ? (
        <p className="mt-3 text-sm">
          <span className="font-medium">Why: </span>
          {match.reason}
        </p>
      ) : (
        <dl className="mt-3 grid gap-3 sm:grid-cols-2">
          <Fact label="Top skills" text={person.bio_skills} />
          <Fact label="Looking for" text={person.bio_gaps} />
        </dl>
      )}

      <Collapsible className="mt-3">
        <CollapsibleTrigger className="group text-muted-foreground hover:text-foreground flex items-center gap-1 text-sm">
          <ChevronDown className="h-4 w-4 transition-transform group-data-[state=open]:rotate-180" />
          <span className="group-data-[state=open]:hidden">Show full card</span>
          <span className="hidden group-data-[state=open]:inline">
            Hide full card
          </span>
        </CollapsibleTrigger>
        <CollapsibleContent>
          <dl className="mt-3 grid gap-3 border-t pt-3 sm:grid-cols-2">
            <Fact label="Experience" text={person.background_reason} />
            <Fact label="Gets energy from" text={person.bio_energizes} />
            {match && <Fact label="Top skills" text={person.bio_skills} />}
            {match && <Fact label="Looking for" text={person.bio_gaps} />}
          </dl>
        </CollapsibleContent>
      </Collapsible>
    </Card>
  );
}

export function PersonCardSkeleton() {
  return (
    <Card className="gap-0 p-4 sm:p-5">
      <div className="flex items-start gap-3">
        <div className="bg-muted h-10 w-10 shrink-0 animate-pulse rounded-full" />
        <div className="flex-1 space-y-2">
          <div className="bg-muted h-4 w-40 animate-pulse rounded" />
          <div className="bg-muted h-3 w-56 animate-pulse rounded" />
        </div>
      </div>
      <div className="bg-muted mt-4 h-3 w-full animate-pulse rounded" />
      <div className="bg-muted mt-2 h-3 w-2/3 animate-pulse rounded" />
    </Card>
  );
}
