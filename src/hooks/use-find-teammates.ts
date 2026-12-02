"use client";

import { useEffect, useRef } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { toast } from "sonner";
import { useApp } from "@/contexts/app-context";
import { createClient } from "@/lib/supabase/client";
import type { FindTeammatesData } from "@/types/find-teammates";

export const findTeammatesKey = (userId: string | undefined) =>
  ["findTeammates", "page", userId] as const;

const REFRESH_FALLBACK =
  "We couldn't work out your matches. Try again in a minute.";
const CAPPED_MESSAGE =
  "Matches were recomputed 20 times today, which is the daily limit. Try again tomorrow.";

/**
 * The Find teammates page in one read (`get_find_teammates_v1`) plus the
 * recompute call. The page never decides when matches are due: the RPC says
 * `run.stale`, this hook asks the server once per visit, and the server
 * refuses anything that is not actually due.
 */
export function useFindTeammates(enabled: boolean) {
  const { user } = useApp();
  const queryClient = useQueryClient();
  const key = findTeammatesKey(user?.id);

  const query = useQuery({
    queryKey: key,
    queryFn: async (): Promise<FindTeammatesData> => {
      const { data, error } = await createClient().rpc("get_find_teammates_v1");
      if (error) throw new Error(error.message);
      return data as unknown as FindTeammatesData;
    },
    enabled: enabled && !!user?.id,
    staleTime: 60_000,
    // Another tab (or an earlier visit) is computing: watch for it to land.
    refetchInterval: (q) =>
      q.state.data?.run.status === "running" ? 4_000 : false,
  });

  // `manual`: the student pressed Try again (the per-visit call is silent).
  const refresh = useMutation<
    string | undefined,
    Error,
    { manual: boolean } | void
  >({
    mutationFn: async () => {
      const res = await fetch("/api/matchmaking/refresh", { method: "POST" });
      const body = (await res.json().catch(() => null)) as {
        status?: string;
        error?: string;
      } | null;
      if (res.ok) return body?.status;
      throw new Error(body?.error ?? REFRESH_FALLBACK);
    },
    retry: 0,
    onSuccess: (status, vars) => {
      if (status === "capped" && vars?.manual) toast.info(CAPPED_MESSAGE);
      return queryClient.invalidateQueries({ queryKey: key });
    },
    onError: (error) => {
      toast.error(error.message);
      queryClient.invalidateQueries({ queryKey: key });
    },
  });

  // Ask for a recompute once per visit when the server says it is due.
  const asked = useRef(false);
  const due = !!query.data?.me.card_ready && !!query.data?.run.stale;
  const { mutate, isPending } = refresh;
  useEffect(() => {
    if (!due || asked.current || isPending) return;
    asked.current = true;
    mutate();
  }, [due, isPending, mutate]);

  return {
    data: query.data,
    isLoading: query.isPending,
    isError: query.isError,
    refetch: query.refetch,
    refresh,
  };
}
