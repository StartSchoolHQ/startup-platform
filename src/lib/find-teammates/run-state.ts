import type { FindTeammatesData } from "@/types/find-teammates";

/**
 * What the page shows for the match run, from the stored run status and the
 * state of this tab's own refresh request.
 *
 * A failed request only counts while the server has nothing finished: a
 * dropped connection after the run completed must not put an error above
 * fresh matches. Nothing is "failed" while a retry is in flight.
 */
export function matchRunState(
  status: FindTeammatesData["run"]["status"],
  request: { isPending: boolean; isError: boolean }
): { computing: boolean; failed: boolean } {
  const computing = request.isPending || status === "running";
  const failed =
    !computing &&
    (status === "failed" || (request.isError && status !== "done"));
  return { computing, failed };
}
