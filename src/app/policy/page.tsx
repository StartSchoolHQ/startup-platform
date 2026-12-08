import type { Metadata } from "next";
import {
  LEGAL_ENTITY,
  LegalPage,
  LegalSection,
} from "@/components/legal/legal-page";

export const metadata: Metadata = {
  title: "Privacy Policy — StartSchool Platform",
  description:
    "How the StartSchool Platform collects, uses and protects personal data.",
};

export const dynamic = "force-static";

export default function PrivacyPolicyPage() {
  return (
    <LegalPage
      title="Privacy Policy"
      effectiveDate="2026-12-08"
      intro="This policy explains what personal data the StartSchool Platform collects, why, and what your rights are. It applies to everyone who signs in to the platform."
    >
      <LegalSection id="controller" title="1. Who we are">
        <p>
          The data controller is <strong>{LEGAL_ENTITY.name}</strong>,
          registration number {LEGAL_ENTITY.registrationNumber}, a foundation
          registered in {LEGAL_ENTITY.country}. Contact us at{" "}
          <a href={`mailto:${LEGAL_ENTITY.contactEmail}`}>
            {LEGAL_ENTITY.contactEmail}
          </a>
          .
        </p>
      </LegalSection>

      <LegalSection id="data" title="2. What we collect">
        <ul>
          <li>
            <strong>Google account data</strong> when you sign in with Google:
            your name, email address and profile picture URL. We use Google only
            to verify who you are. We do not read your Gmail, Drive, Calendar or
            any other Google data.
          </li>
          <li>
            <strong>Profile data</strong> you add on the platform: display name,
            the profile photo you upload and your founder card (your background,
            what energises you, your skills and gaps, and how much and where you
            plan to work).
          </li>
          <li>
            <strong>Programme content</strong> you submit: task submissions,
            weekly reports, peer reviews, meeting notes, team details, messages
            to support and your conversations with the Startie assistant.
          </li>
          <li>
            <strong>Progress data</strong> the platform generates: completed
            tasks, experience points, credits, achievements, leaderboard
            positions and strikes.
          </li>
          <li>
            <strong>Study records</strong> from the other tools the programme
            uses, linked to you by your email address: your progress on the
            coding curriculum and your attendance.
          </li>
          <li>
            <strong>Technical data</strong>: IP address, browser and device
            type, pages visited and actions taken, collected through product
            analytics and error reporting.
          </li>
        </ul>
      </LegalSection>

      <LegalSection id="purposes" title="3. Why we process it">
        <ul>
          <li>To run the StartSchool programme you are enrolled in.</li>
          <li>To keep your account secure and prevent misuse.</li>
          <li>
            To review task submissions, including with automated (AI) tools
            whose results may be checked by our staff.
          </li>
          <li>To show progress, rankings and achievements to your cohort.</li>
          <li>
            To answer your questions through the Startie assistant, an AI tool.
          </li>
          <li>
            To suggest possible teammates by comparing founder cards with an AI
            tool.
          </li>
          <li>
            To follow your progress in the programme, send you reminders in the
            platform and by email, and offer help when you fall behind.
          </li>
          <li>To understand how the platform is used and to fix errors.</li>
          <li>
            After your batch ends, to issue diplomas, to understand how the
            programme performed and to support the StartSchool alumni community.
          </li>
        </ul>
        <p>
          The legal bases are performance of the programme agreement with you
          and our legitimate interest in running a secure, working platform and
          improving the programme. Where we ask for your agreement, for example
          before listing you by name in an alumni directory, the legal basis is
          your consent, which you can withdraw at any time.
        </p>
      </LegalSection>

      <LegalSection id="processors" title="4. Who we share it with">
        <p>
          We do not sell personal data. We use these service providers, who
          process data only on our instructions:
        </p>
        <ul>
          <li>Supabase — database, authentication and file storage.</li>
          <li>Vercel — hosting of the platform.</li>
          <li>
            Google — sign-in, and the Google Workspace tools we use to send
            reminder emails and keep study records.
          </li>
          <li>
            PostHog — product analytics, including a record of the requests sent
            to AI tools and their answers, which we use to check their quality.
          </li>
          <li>Sentry — error reporting.</li>
          <li>
            n8n — automation that sends reminder emails and runs daily progress
            checks.
          </li>
          <li>
            OpenAI — three uses. Review of task submissions: the submission and
            the task instructions are sent, not your account details. The
            Startie assistant: your messages, your first name and a summary of
            your progress are sent. Teammate suggestions: founder cards are sent
            without names or email addresses.
          </li>
        </ul>
        <p>
          We may share information about the startups built in the programme
          (team name, description, website and overall progress figures) with
          the StartSchool alumni council. We share information about you
          personally with the council only if you agree.
        </p>
        <p>
          Some providers process data outside the EU/EEA. Where that happens,
          transfers rely on the European Commission&apos;s standard contractual
          clauses or an equivalent safeguard.
        </p>
      </LegalSection>

      <LegalSection id="retention" title="5. How long we keep it">
        <p>
          We keep your data while you take part in the programme and for as long
          as needed afterwards to issue diplomas, answer questions about your
          participation and meet legal obligations. When a programme batch is
          closed, accounts are archived: you can no longer sign in, and the data
          is kept so we can issue and verify diplomas and understand how the
          programme performed. We have not set a fixed deletion date for
          archived data. You can ask us to delete your account and data at any
          time.
        </p>
      </LegalSection>

      <LegalSection id="cookies" title="6. Cookies">
        <p>
          The platform sets cookies that keep you signed in and a small number
          of analytics cookies that help us understand usage. We do not use
          advertising cookies.
        </p>
      </LegalSection>

      <LegalSection id="rights" title="7. Your rights">
        <p>
          You can ask to access, correct, delete or receive a copy of your data,
          and to restrict or object to how we process it. Email{" "}
          <a href={`mailto:${LEGAL_ENTITY.contactEmail}`}>
            {LEGAL_ENTITY.contactEmail}
          </a>
          . You also have the right to complain to the Latvian Data State
          Inspectorate (Datu valsts inspekcija).
        </p>
      </LegalSection>

      <LegalSection id="changes" title="8. Changes">
        <p>
          We may update this policy. The effective date at the top shows the
          current version. Material changes will be announced on the platform.
        </p>
      </LegalSection>
    </LegalPage>
  );
}
