// @vitest-environment jsdom
import { describe, expect, it, vi } from "vitest";
import { fireEvent, render, screen } from "@testing-library/react";
import { MatchList } from "@/components/find-teammates/match-list";
import type { FindTeammatesData } from "@/types/find-teammates";

const data = (over: Partial<FindTeammatesData> = {}): FindTeammatesData => ({
  me: { card_ready: true, on_team: false },
  run: { status: "done", finished_at: null, stale: false },
  matches: [],
  people: [],
  ...over,
});

describe("MatchList", () => {
  it("shows the error with a working Try again after a failed run", () => {
    const onRetry = vi.fn();
    render(
      <MatchList
        data={data({
          run: { status: "failed", finished_at: null, stale: false },
        })}
        computing={false}
        failed
        onRetry={onRetry}
      />
    );
    expect(screen.getByRole("alert").textContent).toContain(
      "We couldn't work out your matches"
    );
    fireEvent.click(screen.getByRole("button", { name: "Try again" }));
    expect(onRetry).toHaveBeenCalledTimes(1);
    expect(screen.queryByText(/No strong fits/)).toBeNull();
  });

  it("says so when a finished run found nobody", () => {
    render(
      <MatchList
        data={data()}
        computing={false}
        failed={false}
        onRetry={() => {}}
      />
    );
    expect(screen.getByText(/No strong fits right now/)).toBeTruthy();
    expect(screen.queryByRole("alert")).toBeNull();
  });

  it("shows skeletons while the first run is computing", () => {
    const { container } = render(
      <MatchList
        data={data({ run: { status: "none", finished_at: null, stale: true } })}
        computing
        failed={false}
        onRetry={() => {}}
      />
    );
    expect(screen.getByText(/Finding your matches/)).toBeTruthy();
    expect(container.querySelector('[aria-busy="true"]')).not.toBeNull();
  });

  it("asks for a card update instead of matches when the card is old", () => {
    render(
      <MatchList
        data={data({
          me: { card_ready: false, on_team: false },
          run: { status: "none", finished_at: null, stale: false },
        })}
        computing={false}
        failed={false}
        onRetry={() => {}}
      />
    );
    expect(
      screen.getByText(/Update your founder card to get matches/)
    ).toBeTruthy();
  });
});
