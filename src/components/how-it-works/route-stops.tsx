import {
  CalendarClock,
  ClipboardCheck,
  FileText,
  MessageSquarePlus,
  Rocket,
  Trophy,
  User,
} from "lucide-react";
import type { JourneySettings } from "@/hooks/use-platform-settings";
import type {
  RouteStopAction,
  RouteStopData,
} from "@/components/how-it-works/route-stop";

export const WEEKLY_REPORT_ACTION = "open-weekly-report";

/**
 * The programme as stops, in the order a student meets them. Copy is
 * owned by the programme team (2026-09-16 version); the two My Journey
 * stops only appear while that phase is on. `weeklyReportAction` is the
 * button on the report stop, or null when the student has nothing to
 * submit right now (team form, or this week already sent).
 */
export function buildRouteStops(
  journeys: JourneySettings,
  weeklyReportAction: RouteStopAction | null = null
): RouteStopData[] {
  const stops: RouteStopData[] = [];

  if (journeys.myJourney) {
    stops.push({
      id: "my-journey",
      icon: User,
      title: "Work through My Journey",
      body: [
        "Explore your My Journey tasks, develop your individual skills, and track your progress throughout the programme.",
      ],
      links: [{ label: "Open My Journey", href: "/dashboard/my-journey" }],
    });

    stops.push({
      id: "weekly-report",
      icon: CalendarClock,
      title: "Submit your Weekly Report",
      body: [
        "Submit your mandatory weekly report to reflect on what you've accomplished, identify your main focus areas, and recognise any challenges or bottlenecks. It's an opportunity to understand your progress and make the most of your journey.",
        "Due every Monday at 12:00 (Riga time); a report filed Monday to Thursday still counts for the week that just ended. The Weekly report card on My Journey opens the form any day; from Friday a banner reminds you too.",
      ],
      actions: weeklyReportAction ? [weeklyReportAction] : undefined,
    });
  }

  // Team Journey stops (draft copy, 2026-12-29 — the numbers mirror the
  // rules in the database: 8 meetings, 75% + mandatory, 10% reviewer fee,
  // 100-point report penalty).
  if (journeys.teamJourney) {
    stops.push({
      id: "team-journey",
      icon: Rocket,
      title: "Build your startup in Team Journey",
      body: [
        "Create a team for 100 Team Points or accept an invitation, then log 8 client meetings to unlock the team tasks. Every completed meeting pays Team XP and Team Points.",
        "The tasks come in five stages: Idea Validation, Solution Validation, MVP Development, Go-to-Market and Growth. The next stage opens once every mandatory task of the current one is approved and 75% of its tasks are done. Recurring tasks stay open in every stage.",
        "A task's reward is shared by the whole team, and finishing a stage pays a bonus on top.",
      ],
      links: [{ label: "Open Team Journey", href: "/dashboard/team-journey" }],
    });

    stops.push({
      id: "peer-review",
      icon: ClipboardCheck,
      title: "Review other teams, get reviewed",
      body: [
        "A submitted team task goes to a member of another team. They approve it or send it back with feedback; you fix it and resubmit to the same reviewer.",
        "Reviewing pays 10% of the task's reward. Pick up a review on the Peer Review page and finish it within 4 days, or it goes back to the queue.",
      ],
      links: [{ label: "Open Peer Review", href: "/dashboard/peer-review" }],
    });

    stops.push({
      id: "team-weekly-report",
      icon: FileText,
      title: "Send the team weekly report",
      body: [
        "Every member of a team sends their own report from the team page, due Monday at 12:00 (Riga time).",
        "A missed report is a strike, and the whole team loses 100 Team Points each. Explain the strike on the team page: when an admin accepts every explanation for that week, the points come back.",
      ],
    });
  }

  stops.push({
    id: "leaderboard",
    icon: Trophy,
    title: "Track your progress on the Leaderboard",
    body: [
      "Check the leaderboard to see how your progress compares with your peers. Earn points, move up the rankings, and get closer to unlocking rewards.",
    ],
    links: [{ label: "Open Leaderboard", href: "/dashboard/leaderboard" }],
  });

  stops.push({
    id: "feedback",
    icon: MessageSquarePlus,
    highlight: true,
    title: "Help Us Improve the Platform!",
    body: [
      "Your ideas can make a difference. Suggest new tasks you'd like to see in My Journey, report bugs, or share your ideas for improving the user experience.",
      "If your suggestion is implemented, you'll earn additional points that bring you closer to unlocking rewards.",
    ],
    links: [
      { label: "Suggest a task", href: "/dashboard/support?mode=suggest" },
      { label: "Report a problem", href: "/dashboard/support" },
    ],
  });

  return stops;
}
