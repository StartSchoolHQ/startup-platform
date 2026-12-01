"use client";

import { useMemo, useState } from "react";
import { Input } from "@/components/ui/input";
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import {
  HOURS_LABELS,
  WORK_PLACE_LABELS,
} from "@/components/profile/founder-card-copy";
import {
  filterPeople,
  NO_FILTERS,
  type PeopleFilters,
} from "@/lib/find-teammates/filter";
import type { TeammatePerson } from "@/types/find-teammates";
import { PersonCard } from "./person-card";

const LEAN_LABELS = { tech: "Tech", business: "Business", both: "Both" };

function FilterSelect<K extends "lean" | "hours" | "place">({
  label,
  value,
  options,
  onChange,
}: {
  label: string;
  value: PeopleFilters[K];
  options: Record<string, string>;
  onChange: (value: PeopleFilters[K]) => void;
}) {
  return (
    <Select
      value={value}
      onValueChange={(v) => onChange(v as PeopleFilters[K])}
    >
      <SelectTrigger className="w-full sm:w-40" aria-label={label}>
        <SelectValue />
      </SelectTrigger>
      <SelectContent>
        <SelectItem value="all">{label}: all</SelectItem>
        {Object.entries(options).map(([key, text]) => (
          <SelectItem key={key} value={key}>
            {text}
          </SelectItem>
        ))}
      </SelectContent>
    </Select>
  );
}

/** "Everyone available": every other candidate, filtered in the browser. */
export function PeopleList({ people }: { people: TeammatePerson[] }) {
  const [filters, setFilters] = useState<PeopleFilters>(NO_FILTERS);
  const shown = useMemo(() => filterPeople(people, filters), [people, filters]);
  const set = <K extends keyof PeopleFilters>(key: K, v: PeopleFilters[K]) =>
    setFilters((prev) => ({ ...prev, [key]: v }));

  return (
    <section className="space-y-3">
      <h2 className="text-lg font-semibold">
        Everyone available ({people.length})
      </h2>

      {people.length === 0 ? (
        <p className="text-muted-foreground rounded-lg border border-dashed px-4 py-6 text-center text-sm">
          Nobody else is available yet. People appear here once they have
          updated their founder card and have no team.
        </p>
      ) : (
        <>
          <div className="flex flex-col gap-2 sm:flex-row sm:flex-wrap">
            <Input
              value={filters.q}
              onChange={(e) => set("q", e.target.value)}
              placeholder="Search skills or names"
              aria-label="Search skills or names"
              className="sm:max-w-xs"
            />
            <FilterSelect<"lean">
              label="Background"
              value={filters.lean}
              options={LEAN_LABELS}
              onChange={(v) => set("lean", v)}
            />
            <FilterSelect<"hours">
              label="Hours"
              value={filters.hours}
              options={HOURS_LABELS}
              onChange={(v) => set("hours", v)}
            />
            <FilterSelect<"place">
              label="Place"
              value={filters.place}
              options={WORK_PLACE_LABELS}
              onChange={(v) => set("place", v)}
            />
          </div>

          {shown.length === 0 ? (
            <p className="text-muted-foreground py-6 text-center text-sm">
              Nobody matches these filters.
            </p>
          ) : (
            <div className="space-y-3">
              {shown.map((person) => (
                <PersonCard key={person.id} person={person} />
              ))}
            </div>
          )}
        </>
      )}
    </section>
  );
}
