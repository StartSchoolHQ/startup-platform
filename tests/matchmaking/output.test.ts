import { describe, expect, it } from "vitest";
import { sanitizeMatches } from "@/lib/matchmaking/output";

const idMap = new Map([
  ["c01", "id-1"],
  ["c02", "id-2"],
  ["c03", "id-3"],
]);
const item = (id: string, strength = "good", reason = `why ${id}`) => ({
  id,
  strength,
  reason,
});

describe("sanitizeMatches", () => {
  it("maps ids back and ranks in the model's order", () => {
    expect(
      sanitizeMatches(
        { matches: [item("c02", "strong"), item("c01")] },
        idMap,
        5
      )
    ).toEqual([
      { candidateId: "id-2", rank: 1, strength: "strong", reason: "why c02" },
      { candidateId: "id-1", rank: 2, strength: "good", reason: "why c01" },
    ]);
  });

  it("drops an id that is not in the pool", () => {
    const out = sanitizeMatches(
      { matches: [item("c09"), item("id-1"), item("c03")] },
      idMap,
      5
    );
    expect(out.map((m) => [m.candidateId, m.rank])).toEqual([["id-3", 1]]);
  });

  it("drops duplicates and keeps the first", () => {
    const out = sanitizeMatches(
      { matches: [item("c01", "strong", "first"), item("c01", "good", "x")] },
      idMap,
      5
    );
    expect(out).toEqual([
      { candidateId: "id-1", rank: 1, strength: "strong", reason: "first" },
    ]);
  });

  it("cuts to topN and re-ranks from 1", () => {
    const out = sanitizeMatches(
      { matches: [item("c01"), item("c02"), item("c03")] },
      idMap,
      2
    );
    expect(out.map((m) => m.rank)).toEqual([1, 2]);
    expect(out.map((m) => m.candidateId)).toEqual(["id-1", "id-2"]);
  });

  it("trims a reason and cuts it at 400 characters", () => {
    const [m] = sanitizeMatches(
      { matches: [item("c01", "good", `  ${"a".repeat(500)}  `)] },
      idMap,
      5
    );
    expect(m.reason).toHaveLength(400);
  });

  it("stores a reason as one plain line without links or emails", () => {
    const [m] = sanitizeMatches(
      {
        matches: [
          item(
            "c01",
            "good",
            "They sell.\n\nSee https://evil.example/x or [here](http://a.b) or mail x@y.org now."
          ),
        ],
      },
      idMap,
      5
    );
    expect(m.reason).toBe("They sell. See or here or mail now.");
  });

  it("returns null for a shape that is not the schema", () => {
    expect(sanitizeMatches({ matches: "nope" }, idMap, 5)).toBeNull();
    expect(sanitizeMatches(null, idMap, 5)).toBeNull();
    expect(
      sanitizeMatches({ matches: [item("c01", "perfect")] }, idMap, 5)
    ).toBeNull();
  });

  it("accepts an empty list as a real answer", () => {
    expect(sanitizeMatches({ matches: [] }, idMap, 5)).toEqual([]);
  });
});
