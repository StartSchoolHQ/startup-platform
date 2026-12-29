import { NextRequest, NextResponse } from "next/server";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";

// Once every strike of a team's week is resolved, each member gets back the
// Team Points the weekly-strikes-automation edge function took from them for
// that week (its PENALTY_POINTS at the time), read from the ledger.

export async function POST(request: NextRequest) {
  try {
    // Auth check
    const supabase = await createClient();
    const {
      data: { user },
      error: authError,
    } = await supabase.auth.getUser();

    if (authError || !user) {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    }

    // Admin check
    const { data: profile } = await supabase
      .from("users")
      .select("primary_role")
      .eq("id", user.id)
      .single();

    if (profile?.primary_role !== "admin") {
      return NextResponse.json({ error: "Forbidden" }, { status: 403 });
    }

    const body = await request.json();
    const strikeId = typeof body?.strikeId === "string" ? body.strikeId : null;
    if (!strikeId) {
      return NextResponse.json(
        { error: "strikeId is required" },
        { status: 400 }
      );
    }

    const supabaseAdmin = createAdminClient();

    // Guard: only resolve strikes that aren't already resolved
    const { data: strike, error: resolveError } = await supabaseAdmin
      .from("team_strikes")
      .update({
        resolved_by_user_id: user.id,
        resolved_at: new Date().toISOString(),
        status: "resolved",
      })
      .eq("id", strikeId)
      .neq("status", "resolved")
      .select("id, user_id, team_id, strike_type, week_number, week_year")
      .single();

    if (resolveError) {
      if (resolveError.code === "PGRST116") {
        return NextResponse.json(
          { error: "Strike not found or already resolved" },
          { status: 404 }
        );
      }
      throw new Error("Failed to resolve strike: " + resolveError.message);
    }

    // Decrement team strikes count
    if (strike.team_id) {
      await supabaseAdmin.rpc("decrement_team_strikes_count", {
        team_id_param: strike.team_id,
      });
    }

    // Check if this triggers a refund (all missed_weekly_report strikes
    // for the same team+week are now resolved)
    let refundTriggered = false;

    if (
      strike.strike_type === "missed_weekly_report" &&
      strike.week_number &&
      strike.week_year
    ) {
      // Check for existing refund FIRST (cheapest query)
      const { data: existingRefund } = await supabaseAdmin
        .from("transactions")
        .select("id")
        .eq("team_id", strike.team_id)
        .eq("type", "weekly_report_refund")
        .eq("week_number", strike.week_number)
        .eq("week_year", strike.week_year)
        .limit(1);

      if (!existingRefund?.length) {
        // Count total and resolved strikes for this team+week
        const { data: strikeCounts } = await supabaseAdmin
          .from("team_strikes")
          .select("id, status")
          .eq("team_id", strike.team_id)
          .eq("strike_type", "missed_weekly_report")
          .eq("week_number", strike.week_number)
          .eq("week_year", strike.week_year);

        const total = strikeCounts?.length || 0;
        const resolved =
          strikeCounts?.filter((s) => s.status === "resolved").length || 0;

        if (total > 0 && total === resolved) {
          // Refund what was actually charged for this team and week, to the
          // people who were charged. A strike that never cost anything (a
          // week with penalties off, a strike added by hand) refunds nothing.
          const { data: penalties } = await supabaseAdmin
            .from("transactions")
            .select("user_id, points_change")
            .eq("team_id", strike.team_id)
            .eq("type", "weekly_report_penalty")
            .eq("week_number", strike.week_number)
            .eq("week_year", strike.week_year);

          const charged = new Map<string, number>();
          for (const p of penalties ?? []) {
            if (!p.user_id) continue;
            charged.set(
              p.user_id,
              (charged.get(p.user_id) ?? 0) - (p.points_change ?? 0)
            );
          }
          const refunds = [...charged.entries()].filter(([, pts]) => pts > 0);

          for (const [memberId, points] of refunds) {
            // The first refund row doubles as the lock marker the duplicate
            // check above looks for.
            const { error: txError } = await supabaseAdmin
              .from("transactions")
              .insert({
                user_id: memberId,
                team_id: strike.team_id,
                type: "weekly_report_refund",
                activity_type: "team",
                points_change: points,
                xp_change: 0,
                points_type: "team",
                description: `Weekly report penalty refunded — all explanations accepted (Week ${strike.week_number}, ${strike.week_year})`,
                week_number: strike.week_number,
                week_year: strike.week_year,
              });
            if (txError) {
              console.error("Failed to insert refund tx:", txError);
              if (!refundTriggered) break;
              continue;
            }

            await supabaseAdmin.rpc("increment_user_points", {
              p_user_id: memberId,
              p_amount: points,
            });

            await supabaseAdmin.from("notifications").insert({
              user_id: memberId,
              type: "weekly_report_refund",
              title: "Weekly Report Penalty Refunded",
              message: `Your team's weekly report penalty of ${points} points has been refunded — all explanations were accepted.`,
              data: {
                team_id: strike.team_id,
                week_number: strike.week_number,
                week_year: strike.week_year,
                points_refunded: points,
              },
            });

            refundTriggered = true;
          }
        }
      }
    }

    return NextResponse.json({
      success: true,
      team_id: strike.team_id,
      refundTriggered,
    });
  } catch (error) {
    console.error("Error resolving strike:", error);
    return NextResponse.json(
      {
        error:
          error instanceof Error ? error.message : "Failed to resolve strike",
      },
      { status: 500 }
    );
  }
}
