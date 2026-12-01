-- Team task review criteria v1 (2026-11-26)
--
-- Four active team tasks had peer_review_criteria = [] although their
-- review_instructions hold a full checklist, so the reviewer's "Peer Review
-- Criteria" panel was empty: TEAM-TASK-09, TEAM-TASK-28, TEAM-LEGAL-04,
-- TEAM-PITCH-07. The criteria below are those instructions, point for point,
-- in the structure the other 113 team tasks use
-- ([{category, points[]}, ...]). Nothing is added or reworded beyond
-- trimming markdown and using straight quotes. review_instructions untouched.
--
-- Previous values: public.team_task_criteria_backup_20261126.
--
-- ROLLBACK
--   update public.tasks t
--   set peer_review_criteria = b.peer_review_criteria, updated_at = b.updated_at
--   from public.team_task_criteria_backup_20261126 b where b.id = t.id;
--   drop table public.team_task_criteria_backup_20261126;

create table if not exists public.team_task_criteria_backup_20261126 as
select id, template_code, peer_review_criteria, updated_at
from public.tasks
where template_code in ('TEAM-TASK-09', 'TEAM-TASK-28', 'TEAM-LEGAL-04', 'TEAM-PITCH-07');

alter table public.team_task_criteria_backup_20261126 enable row level security;
revoke all on public.team_task_criteria_backup_20261126 from anon, authenticated;

update public.tasks
set updated_at = now(),
    peer_review_criteria = $j$[
  {
    "category": "What to evaluate:",
    "points": [
      "1. Is the ProductHunt launch page live and accessible? Click the provided link. Does it take you to a real ProductHunt product page (not a 404 or \"coming soon\" page)?",
      "2. Did the product finish in the Top 5? Look for the ProductHunt badge on the launch page (e.g. \"#1 Product of the Day\", \"#3 Product of the Day\"). The badge number must be 1, 2, 3, 4, or 5.",
      "3. Is the student listed as a maker/team member? Check the \"Makers\" or \"Team\" section on the ProductHunt page. Is the student's name/profile listed?",
      "4. Does the launch page include 3+ images and a clear description? Check the product gallery. Are there at least 3 screenshots/images? Is there a description explaining what the product does?",
      "5. Is the launch recent (within 30 days)? Check the launch date shown on the ProductHunt page. Was it posted within the last 30 days?",
      "6. Is the linked product actually live? Click the \"Visit\" or product website link from the ProductHunt page. Does it go to a working product (not a \"coming soon\" or placeholder page)?"
    ]
  },
  {
    "category": "Reject if:",
    "points": [
      "- The link goes to someone else's product or the student is not listed as a maker/team member",
      "- The product does not have a Top 5 badge (ranks #6 or lower, or has no daily ranking badge)",
      "- The launch only shows \"Top 10\" or weekly/monthly rankings (must be Top 5 of the day)",
      "- The launch is older than 30 days from today's date",
      "- The product link leads to a non-functional website, coming soon page, or requires login/access to view anything",
      "- The provided link is to a ProductHunt profile page instead of a specific product launch page",
      "- The screenshot doesn't match the linked launch page"
    ]
  }
]$j$::jsonb
where template_code = 'TEAM-TASK-09';

update public.tasks
set updated_at = now(),
    peer_review_criteria = $j$[
  {
    "category": "Influencer list quality:",
    "points": [
      "1. Does the document contain exactly 10 influencers with all required information? Check that each row/entry includes: influencer name, platform (Instagram/TikTok/YouTube/etc.), handle or profile link, follower count, engagement rate, niche relevance description, and email address.",
      "2. Are at least 7 influencers showing engagement rates above 2%? Look at the engagement rate column and count how many show percentages greater than 2%. Must be at least 7 out of 10.",
      "3. Do the follower counts fall between 1,000 and 100,000? Verify each influencer listed has follower counts within this range (no mega-influencers with 500K followers, no accounts with 200 followers).",
      "4. Can you verify at least 3 profiles are real and active? Click on 3 random profile links from the list. Do the accounts exist? Can you see they've posted within the last 30 days?",
      "5. Is the engagement rate math correct for at least 2 profiles you check? Pick 2 influencers and visit their profiles. Check their last 3 posts. Does (total likes + total comments) / followers / 3 roughly equal the listed engagement rate?"
    ]
  },
  {
    "category": "Cold email quality:",
    "points": [
      "6. Are there screenshots of 10 sent emails? Count the email screenshots. Must be exactly 10 different emails to 10 different recipients.",
      "7. Do the emails show personalization for each influencer? Read through at least 5 emails. Does each one mention something specific about that influencer's content, style, or recent posts? (e.g. \"I loved your recent video about X\" or \"Your post on Y really resonated with me\")",
      "8. Do the emails include a clear value proposition or offer? Check that each email explains what's in it for the influencer (free product, affiliate deal, paid sponsorship, revenue share, etc.)",
      "9. Are the emails actually sent (not just drafted)? Look for \"Sent\" folder screenshots, delivery confirmations, or timestamps showing the emails were actually sent (not sitting in drafts)."
    ]
  },
  {
    "category": "Reject if:",
    "points": [
      "- The document link is broken, requires login access, or asks for permission",
      "- Fewer than 10 influencers are listed, or fewer than 7 have engagement rates above 2%",
      "- Any influencer has followers outside the 1,000-100,000 range",
      "- Multiple profiles you check don't exist, are private, or haven't posted in 30+ days",
      "- The engagement rates appear fabricated (when you check, the math is way off)",
      "- The list includes obvious celebrities, brand accounts, or meme pages with no niche relevance",
      "- All 10 influencers are from the same \"top influencer\" list found on Google (copy-pasted)",
      "- Fewer than 10 email screenshots are provided",
      "- Emails are clearly the same template with only the name swapped out (no genuine personalization)",
      "- Emails don't include any collaboration offer or value proposition",
      "- Screenshots show emails in \"Draft\" status rather than actually sent",
      "- Email recipients don't match the influencers listed in the spreadsheet"
    ]
  }
]$j$::jsonb
where template_code = 'TEAM-TASK-28';

update public.tasks
set updated_at = now(),
    peer_review_criteria = $j$[
  {
    "category": "What to evaluate:",
    "points": [
      "- Does the agreement clearly list exact equity percentages for each founder, totaling 100%? (e.g. \"Founder A: 50%, Founder B: 30%, Founder C: 20%\")",
      "- Does the document include a vesting schedule with a minimum 1-year cliff? (Look for clearly defined timelines such as \"4-year vesting with a 1-year cliff\" or equivalent)",
      "- Are roles and decision-making rules clearly defined? (Check for voting thresholds, tie-breaker rules, veto rights, or clear decision authority)",
      "- Does the agreement explain what happens to equity in exit scenarios? (Should cover at least three cases, such as a founder leaving voluntarily, termination, or acquisition/sale, including treatment of vested vs. unvested equity)",
      "- Is there clear evidence that all founders acknowledged or signed the agreement? (Signatures, e-signatures, or written confirmation from each named founder, including dates)",
      "- Are real founder names used throughout the document? (Not placeholders like \"Founder 1\" or \"TBD\")"
    ]
  },
  {
    "category": "Reject if:",
    "points": [
      "- The document is a template with placeholder or unfinished text (e.g. \"[Insert equity here]\", \"TBD\")",
      "- Equity percentages are missing, unclear, or do not add up to 100%",
      "- Vesting terms or cliff period are missing or vaguely defined",
      "- Exit scenarios are not addressed or only mentioned at a very high level",
      "- There is no clear acknowledgment or signature from all founders",
      "- The link is broken, inaccessible, or does not lead to the actual agreement document"
    ]
  }
]$j$::jsonb
where template_code = 'TEAM-LEGAL-04';

update public.tasks
set updated_at = now(),
    peer_review_criteria = $j$[
  {
    "category": "Recording criteria:",
    "points": [
      "- Are there 3 separate video recordings?",
      "- Is the speaker visible on camera in all 3 videos?",
      "- Do all 3 pitches present the same business idea?",
      "- Are the 3 pitches NOT word-for-word identical?"
    ]
  },
  {
    "category": "Team review:",
    "points": [
      "- Was a visual board used for the retrospective?",
      "- Did the team conduct the retrospective together?"
    ]
  },
  {
    "category": "Reflection quality:",
    "points": [
      "- Are there 2+ specific improvements identified between versions?",
      "- Is there 1+ area for future work identified?",
      "- Are the improvements concrete and observable (not vague)?"
    ]
  },
  {
    "category": "Pass if every question above is YES. Request revision if:",
    "points": [
      "- Any question above is NO",
      "- Videos are audio-only without showing the speaker",
      "- The improvements are too generic (e.g. \"be better\")",
      "- The retrospective board is missing or incomplete"
    ]
  }
]$j$::jsonb
where template_code = 'TEAM-PITCH-07';
