"use client";

import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { createClient } from "@/lib/supabase/client";
import { getFounderCardState, isProfileComplete } from "@/lib/profile-utils";
import type { FounderCardInput } from "@/lib/validation-schemas";
import { BasicProfileForm } from "@/components/profile/basic-profile-form";
import { FounderCardForm } from "@/components/profile/founder-card-form";
import {
  SETUP_SUBMIT_CLASS,
  SetupLoading,
  SetupShell,
} from "@/components/profile/setup-shell";

type Step = "validating" | "basics" | "card" | "card-update";

/**
 * /profile/setup — two steps after the first Google sign-in:
 *   1. name + avatar (public.users)          2. founder card (founder_profiles)
 * Both must exist before /dashboard lets the user in (see dashboard/layout.tsx
 * and /auth/callback). A user who already has both is sent straight on.
 *
 * While admins require the new card format (Find teammates), a user with an
 * old card lands here too: the card step only, with their answers pre-filled.
 */
export default function ProfileSetupPage() {
  const router = useRouter();
  const [step, setStep] = useState<Step>("validating");
  const [initialName, setInitialName] = useState("");
  const [namePrefilled, setNamePrefilled] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [savedCard, setSavedCard] = useState<FounderCardInput | null>(null);
  const [loadFailed, setLoadFailed] = useState(false);

  useEffect(() => {
    const validateAccess = async () => {
      const supabase = createClient();
      const {
        data: { user },
        error: userError,
      } = await supabase.auth.getUser();
      if (userError || !user) {
        router.push("/login");
        return;
      }

      const [{ data: profile }, cardState] = await Promise.all([
        supabase
          .from("users")
          .select("name, avatar_url")
          .eq("id", user.id)
          .maybeSingle(),
        getFounderCardState(supabase, user.id),
      ]);
      const basicsDone = isProfileComplete(profile);

      if (basicsDone && cardState === "current") {
        router.replace("/dashboard");
        return;
      }
      if (basicsDone && cardState === "outdated") {
        const { data: card, error: cardError } = await supabase
          .from("founder_profiles")
          .select(
            "background_lean, background_reason, bio_energizes, bio_skills, bio_gaps, work_place, hours_per_week"
          )
          .eq("user_id", user.id)
          .maybeSingle();
        if (cardError || !card) {
          // Never show an empty form here: saving it would replace the
          // answers we failed to load.
          setLoadFailed(true);
          return;
        }
        setSavedCard(card as FounderCardInput);
        setStep("card-update");
        return;
      }
      if (basicsDone) {
        setStep("card");
        return;
      }

      // Pre-fill the name: legacy invite metadata first, then Google's.
      const metadata = user.user_metadata || {};
      const prefilled =
        [metadata.first_name, metadata.last_name].filter(Boolean).join(" ") ||
        metadata.full_name ||
        metadata.name ||
        "";
      setInitialName(prefilled);
      setNamePrefilled(!!prefilled);
      setStep("basics");
    };
    validateAccess();
  }, [router]);

  if (loadFailed) {
    return (
      <SetupShell
        step={2}
        title="Update your founder card"
        description="We changed the questions so we can suggest teammates."
        error="We couldn't load your founder card — check your connection and reload the page. Your answers are safe."
        onDismissError={() => window.location.reload()}
      >
        <button
          type="button"
          onClick={() => window.location.reload()}
          className={SETUP_SUBMIT_CLASS}
        >
          <span className="relative z-10">Reload</span>
        </button>
      </SetupShell>
    );
  }

  if (step === "validating") return <SetupLoading />;

  if (step === "basics") {
    return (
      <SetupShell
        step={1}
        title="Complete Your Profile"
        description="Add a profile photo so your team can recognise you"
        error={error}
        onDismissError={() => setError(null)}
      >
        <BasicProfileForm
          initialName={initialName}
          namePrefilled={namePrefilled}
          onError={setError}
          onDone={() => {
            setError(null);
            setStep("card");
          }}
        />
      </SetupShell>
    );
  }

  if (step === "card-update") {
    return (
      <SetupShell
        step={2}
        title="Update your founder card"
        description="We changed the questions so we can suggest teammates. Check your answers and add two new ones."
        error={error}
        onDismissError={() => setError(null)}
      >
        <FounderCardForm
          initial={savedCard}
          submitLabel="Save and continue"
          onError={setError}
          onDone={() => {
            router.push("/dashboard");
            router.refresh();
          }}
        />
      </SetupShell>
    );
  }

  return (
    <SetupShell
      step={2}
      title="Make your profile"
      description="Two honest check-ins — your background and a short founder bio — so you can find teammates who complement you"
      error={error}
      onDismissError={() => setError(null)}
    >
      <FounderCardForm
        onError={setError}
        onDone={() => {
          // Finishing the founder card is the first-sign-in moment (every new
          // account is routed through setup), so land on the platform guide
          // rather than straight in the task list.
          router.push("/dashboard/how-it-works");
          router.refresh();
        }}
      />
    </SetupShell>
  );
}
