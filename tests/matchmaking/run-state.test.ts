import { describe, expect, it } from "vitest";
import { matchRunState } from "@/lib/find-teammates/run-state";

const idle = { isPending: false, isError: false };

describe("matchRunState", () => {
  it("is computing while the request is in flight or another tab runs", () => {
    expect(matchRunState("none", { ...idle, isPending: true })).toEqual({
      computing: true,
      failed: false,
    });
    expect(matchRunState("running", idle)).toEqual({
      computing: true,
      failed: false,
    });
  });

  it("is failed when the stored run failed", () => {
    expect(matchRunState("failed", idle)).toEqual({
      computing: false,
      failed: true,
    });
  });

  it("is failed when the request failed and nothing finished", () => {
    expect(matchRunState("none", { ...idle, isError: true }).failed).toBe(true);
  });

  it("does not show a failure once the server has a finished run", () => {
    expect(matchRunState("done", { ...idle, isError: true })).toEqual({
      computing: false,
      failed: false,
    });
  });

  it("does not show a failure while a retry is running", () => {
    expect(
      matchRunState("failed", { isPending: true, isError: false })
    ).toEqual({ computing: true, failed: false });
  });
});
