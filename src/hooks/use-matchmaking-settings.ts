"use client";

import { useEffect, useState } from "react";
import {
  useMutation,
  useQuery,
  useQueryClient,
  type UseMutationResult,
} from "@tanstack/react-query";
import { toast } from "sonner";
import { createClient } from "@/lib/supabase/client";
import {
  MATCHMAKING_DEFAULTS,
  parseMatchmakingSettings,
  toMatchmakingSettingsRow,
  type MatchmakingSettings,
} from "@/lib/matchmaking/settings";

export const MATCHMAKING_SETTINGS_KEY = ["platform-settings", "matchmaking"];

/** `platform_settings.matchmaking` — readable by every signed-in user. */
export function useMatchmakingSettings(): {
  data: MatchmakingSettings;
  isLoading: boolean;
  isError: boolean;
} {
  const [mounted, setMounted] = useState(false);
  useEffect(() => {
    // Same SSR-hydration guard as usePlatformSettings.
    // eslint-disable-next-line react-hooks/set-state-in-effect
    setMounted(true);
  }, []);

  const {
    data = MATCHMAKING_DEFAULTS,
    isLoading,
    isError,
  } = useQuery({
    queryKey: MATCHMAKING_SETTINGS_KEY,
    queryFn: async () => {
      const { data, error } = await createClient()
        .from("platform_settings")
        .select("value")
        .eq("key", "matchmaking")
        .maybeSingle();
      if (error) throw new Error(error.message);
      return parseMatchmakingSettings(data?.value);
    },
    enabled: mounted,
    staleTime: 5 * 60 * 1000,
  });

  return { data, isLoading: isLoading || !mounted, isError };
}

/** Admin-only write through `set_platform_setting_v1`. */
export function useSetMatchmakingSettings(): UseMutationResult<
  MatchmakingSettings,
  Error,
  Partial<MatchmakingSettings>
> {
  const queryClient = useQueryClient();
  const { data: current } = useMatchmakingSettings();

  return useMutation<MatchmakingSettings, Error, Partial<MatchmakingSettings>>({
    mutationFn: async (patch) => {
      const next = { ...current, ...patch };
      const { data, error } = await createClient().rpc(
        "set_platform_setting_v1",
        { p_key: "matchmaking", p_value: toMatchmakingSettingsRow(next) }
      );
      if (error) throw new Error(error.message);
      return parseMatchmakingSettings(data);
    },
    retry: 0,
    onSuccess: (data) => {
      toast.success("Find teammates settings updated");
      queryClient.setQueryData(MATCHMAKING_SETTINGS_KEY, data);
      queryClient.invalidateQueries({ queryKey: MATCHMAKING_SETTINGS_KEY });
    },
    onError: (error) => {
      toast.error(
        `Could not update Find teammates settings — ${error.message}. Only admins can change this.`
      );
    },
  });
}
