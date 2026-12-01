"use client";

import { redirect } from "next/navigation";
import { useApp } from "@/contexts/app-context";
import { AdminSkeleton } from "@/components/ui/admin-skeleton";
import { ProgrammePhaseCard } from "@/components/admin/programme-phase-card";
import { AttentionRulesCard } from "@/components/admin/attention-rules-card";
import { ProgramAssistantSettingsCard } from "@/components/admin/program-assistant-settings-card";
import { MatchmakingSettingsCard } from "@/components/admin/matchmaking-settings-card";

export default function AdminSettingsPage() {
  const { user, loading } = useApp();

  if (!loading && (!user || user.primary_role !== "admin")) {
    redirect("/dashboard");
  }
  if (loading) return <AdminSkeleton />;

  return (
    <div className="flex-1 space-y-4 p-4 pt-6 md:p-8">
      <div>
        <h2 className="text-3xl font-bold tracking-tight">Settings</h2>
        <p className="text-muted-foreground text-sm">
          Programme phase, the rules behind the analytics attention list, the
          daily Tech module check and the Find teammates card update. AI
          settings live under Admin → AI.
        </p>
      </div>
      <ProgrammePhaseCard />
      <AttentionRulesCard />
      <ProgramAssistantSettingsCard />
      <MatchmakingSettingsCard />
    </div>
  );
}
