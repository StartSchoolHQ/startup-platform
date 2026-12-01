import { describe, expect, it } from "vitest";
import { filterPeople, NO_FILTERS } from "@/lib/find-teammates/filter";
import type { TeammatePerson } from "@/types/find-teammates";

const person = (over: Partial<TeammatePerson>): TeammatePerson => ({
  id: over.name ?? "x",
  name: "X",
  email: "x@startschool.org",
  avatar_url: null,
  background_lean: "tech",
  background_reason: "Built two products.",
  bio_energizes: "Shipping.",
  bio_skills: "React, Node.js",
  bio_gaps: "Sales",
  hours_per_week: "20_40",
  work_place: "hybrid",
  ...over,
});

const anna = person({ name: "Anna", background_lean: "business" });
const boris = person({
  name: "Boris",
  hours_per_week: "under_10",
  work_place: "remote",
  bio_skills: "Fundraising, pitching",
});
const cilla = person({ name: "Cilla", hours_per_week: null, work_place: null });
const all = [anna, boris, cilla];
const names = (list: TeammatePerson[]) => list.map((p) => p.name);

describe("filterPeople", () => {
  it("passes everyone with no filters set", () => {
    expect(names(filterPeople(all, NO_FILTERS))).toEqual([
      "Anna",
      "Boris",
      "Cilla",
    ]);
  });

  it("filters by lean, hours and place on their own", () => {
    expect(
      names(filterPeople(all, { ...NO_FILTERS, lean: "business" }))
    ).toEqual(["Anna"]);
    expect(
      names(filterPeople(all, { ...NO_FILTERS, hours: "under_10" }))
    ).toEqual(["Boris"]);
    expect(
      names(filterPeople(all, { ...NO_FILTERS, place: "hybrid" }))
    ).toEqual(["Anna"]);
  });

  it("drops a person with no hours under a specific hours filter", () => {
    expect(names(filterPeople(all, { ...NO_FILTERS, hours: "20_40" }))).toEqual(
      ["Anna"]
    );
  });

  it("searches the name and the four texts, ignoring case", () => {
    expect(
      names(filterPeople(all, { ...NO_FILTERS, q: "  FUNDRAISING " }))
    ).toEqual(["Boris"]);
    expect(names(filterPeople(all, { ...NO_FILTERS, q: "cil" }))).toEqual([
      "Cilla",
    ]);
    expect(names(filterPeople(all, { ...NO_FILTERS, q: "sales" }))).toEqual([
      "Anna",
      "Boris",
      "Cilla",
    ]);
  });

  it("combines every filter", () => {
    expect(
      names(
        filterPeople(all, {
          lean: "tech",
          hours: "under_10",
          place: "remote",
          q: "pitch",
        })
      )
    ).toEqual(["Boris"]);
    expect(
      filterPeople(all, {
        lean: "business",
        hours: "under_10",
        place: "all",
        q: "",
      })
    ).toEqual([]);
  });
});
