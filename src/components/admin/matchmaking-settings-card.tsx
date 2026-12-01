"use client";

import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Label } from "@/components/ui/label";
import { Skeleton } from "@/components/ui/skeleton";
import { Switch } from "@/components/ui/switch";
import {
  useMatchmakingSettings,
  useSetMatchmakingSettings,
} from "@/hooks/use-matchmaking-settings";

/** Admin → Settings: the one-time founder card update for Find teammates. */
export function MatchmakingSettingsCard() {
  const { data: settings, isLoading, isError } = useMatchmakingSettings();
  const setSettings = useSetMatchmakingSettings();

  if (isError) {
    return (
      <Card>
        <CardHeader>
          <CardTitle>Find teammates</CardTitle>
        </CardHeader>
        <CardContent>
          <p className="text-destructive text-sm">
            Couldn&apos;t load Find teammates settings — refresh to try again.
          </p>
        </CardContent>
      </Card>
    );
  }

  return (
    <Card>
      <CardHeader>
        <CardTitle>Find teammates</CardTitle>
        <CardDescription>
          The teammate suggestions page opens together with Team Journey. It
          only suggests students whose founder card is in the new format.
        </CardDescription>
      </CardHeader>
      <CardContent>
        <div className="flex items-center justify-between gap-4">
          <div className="space-y-0.5">
            <Label htmlFor="matchmaking-card-update">
              Require everyone to update their founder card
            </Label>
            <p className="text-muted-foreground text-sm">
              Everyone is sent to the new card form once, at their next visit.
              Their old answers are pre-filled.
            </p>
          </div>
          {isLoading ? (
            <Skeleton className="h-[1.15rem] w-8 rounded-full" />
          ) : (
            <Switch
              id="matchmaking-card-update"
              checked={settings.cardUpdateRequired}
              disabled={setSettings.isPending}
              onCheckedChange={(checked) =>
                setSettings.mutate({ cardUpdateRequired: checked })
              }
            />
          )}
        </div>
      </CardContent>
    </Card>
  );
}
