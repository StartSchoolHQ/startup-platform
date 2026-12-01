"use client";

import * as React from "react";
import Link from "next/link";
import Image from "next/image";
import { useApp } from "@/contexts/app-context";
import { useQuery } from "@tanstack/react-query";
import { createClient } from "@/lib/supabase/client";
import {
  Compass,
  Trophy,
  User,
  UserSearch,
  Users,
  FileText,
  Settings,
  HelpCircle,
  Rocket,
  Sparkles,
  type LucideIcon,
} from "lucide-react";
import {
  usePlatformSettings,
  type JourneySettings,
} from "@/hooks/use-platform-settings";

import { NotificationCenter } from "@/components/notification-center";
import { WhatsNewDot } from "@/components/changelog/whats-new";
import { ReviewQueueCount } from "@/components/peer-review/review-queue-count";

import { NavMain } from "@/components/nav-main";
import { adminNavItems } from "@/components/admin-nav-items";
import { NavUser } from "@/components/nav-user";
import {
  Sidebar,
  SidebarContent,
  SidebarFooter,
  SidebarHeader,
  SidebarMenu,
  SidebarMenuButton,
  SidebarMenuItem,
} from "@/components/ui/sidebar";

type NavMainItem = {
  title: string;
  url: string;
  icon: LucideIcon;
  /** When set, the item only shows while that journey is enabled. */
  journey?: keyof JourneySettings;
  badge?: React.ReactNode;
  /** Admins only (the page redirects everyone else as well). */
  adminOnly?: boolean;
};

// "Overview" (/dashboard) was retired on 2026-09-15 — the route now forwards
// to the journey that is on. Its components stay in src/components/dashboard/
// as deprecated code; re-add { title: "Overview", url: "/dashboard", icon:
// BarChart3 } here to bring the page back.
// Order (2026-09-15): My Journey, Leaderboard, the Team Journey pages while
// that phase is on, then the How it works guide, Support, and What's new
// (the changelog) last.
const navMainItems: NavMainItem[] = [
  {
    title: "My Journey",
    url: "/dashboard/my-journey",
    icon: User,
    journey: "myJourney",
  },
  {
    title: "Leaderboard",
    url: "/dashboard/leaderboard",
    icon: Trophy,
  },
  {
    title: "Team Journey",
    url: "/dashboard/team-journey",
    icon: Users,
    journey: "teamJourney",
  },
  {
    title: "Find teammates",
    url: "/dashboard/find-teammates",
    icon: UserSearch,
    journey: "teamJourney",
  },
  {
    title: "Peer Review",
    url: "/dashboard/peer-review",
    icon: FileText,
    journey: "teamJourney",
    badge: <ReviewQueueCount />,
  },
  {
    title: "How it works",
    url: "/dashboard/how-it-works",
    icon: Compass,
  },
  {
    title: "Support",
    url: "/dashboard/support",
    icon: HelpCircle,
  },
  {
    title: "What's new",
    url: "/dashboard/changelog",
    icon: Sparkles,
    badge: <WhatsNewDot />,
    adminOnly: true, // 2026-10-30: changelog visible to admins only for now
  },
];

export function AppSidebar({ ...props }: React.ComponentProps<typeof Sidebar>) {
  const { user } = useApp();
  const { data: journeys } = usePlatformSettings();
  const isAdmin = user?.primary_role === "admin";

  // Fetch user's team for dynamic nav link
  const { data: userTeam } = useQuery({
    queryKey: ["userTeamNav", user?.id],
    queryFn: async () => {
      const supabase = createClient();
      const { data } = await supabase
        .from("team_members")
        .select("team_id, teams(id, name)")
        .eq("user_id", user!.id)
        .is("left_at", null)
        .limit(1)
        .maybeSingle();
      if (!data?.teams) return null;
      const team = data.teams as unknown as { id: string; name: string };
      return { id: team.id, name: team.name };
    },
    enabled: !!user?.id,
    staleTime: 5 * 60 * 1000,
  });

  // Memoize navigation items to prevent flickering
  const navigationItems = React.useMemo(() => {
    // Journey items follow the programme phase for students. Admins see
    // every journey regardless, so they can inspect and test a paused
    // journey (the page guards let admins through the same way).
    const baseItems: NavMainItem[] = navMainItems.filter(
      (item) =>
        (!item.journey || journeys[item.journey] || isAdmin) &&
        (!item.adminOnly || isAdmin)
    );

    // Insert dynamic team link after Leaderboard
    if (userTeam && (journeys.teamJourney || isAdmin)) {
      const leaderboardIndex = baseItems.findIndex(
        (item) => item.url === "/dashboard/leaderboard"
      );
      const teamItem = {
        title: `${userTeam.name} Team`,
        url: `/dashboard/team-journey/${userTeam.id}`,
        icon: Rocket,
      };
      baseItems.splice(leaderboardIndex + 1, 0, teamItem);
    }

    // Add admin section if user is admin (show whenever role is available)
    if (isAdmin) {
      return [
        ...baseItems,
        {
          title: "Admin",
          url: "/dashboard/admin",
          icon: Settings,
          items: adminNavItems(journeys.teamJourney),
        },
      ];
    }

    return baseItems;
    // Only recreate when admin role, team or programme phase changes
  }, [isAdmin, userTeam, journeys]);

  return (
    <Sidebar variant="inset" {...props}>
      <SidebarHeader>
        <SidebarMenu>
          <SidebarMenuItem>
            <div className="flex w-full items-center justify-between px-2">
              <SidebarMenuButton size="lg" asChild className="flex-1">
                <Link href="/dashboard">
                  <div className="flex w-full items-center justify-center">
                    <Image
                      src="/images/startschool-logo.png"
                      alt="StartSchool"
                      width={132}
                      height={34}
                      className="h-8 w-auto object-contain"
                      priority
                    />
                  </div>
                </Link>
              </SidebarMenuButton>
              <div className="ml-2 flex-shrink-0">
                <NotificationCenter />
              </div>
            </div>
          </SidebarMenuItem>
        </SidebarMenu>
      </SidebarHeader>
      <SidebarContent>
        <NavMain items={navigationItems} />
      </SidebarContent>
      <SidebarFooter>
        {user && (
          <NavUser
            user={{
              name: user.name || "User",
              email: user.email,
              avatar: user.avatar_url || "",
            }}
          />
        )}
      </SidebarFooter>
    </Sidebar>
  );
}
