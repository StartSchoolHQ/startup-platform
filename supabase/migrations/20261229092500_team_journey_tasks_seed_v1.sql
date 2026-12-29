-- Team Journey task list, seed v1 (2026-12-29). Inserts 150 team tasks.
--
-- Source: Google Sheet tab "TASKS_DP(V01) - DEV", repaired export (the CSV in
-- the repo root at the time). Codes: TJ-S<stage>-<nn> in sheet order, TJ-REC-<nn>
-- for recurring tasks. sort_order = the sheet's Order column. The five
-- "N. Achievement: ..." rows are mandatory tasks tagged stage-achievement.
-- Review criteria are parsed from the review instructions (bold header = group).
--
-- Rollback (only while no team has progress on them): remove the rows of
-- public.tasks whose template_code starts with 'TJ-'.

begin;

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-01', $tj$Clearly Define the Problem, Then Rate It$tj$, $tj$Identify the core problem your business solves and assess its severity$tj$,
   $tj$# Clearly Define the Problem, Then Rate It

## Task Description
Identify the specific problem your startup solves and evaluate its severity using measurable criteria.

## Requirements
- Define one specific problem statement (not a solution description) in 100-300 words
- Identify the target customer segment affected by this problem
- Rate the problem severity on at least 3 dimensions (e.g., frequency, financial impact, number of people affected)
- Provide quantitative estimates for each severity dimension (e.g., "affects 50,000+ people" not "affects many people")
- Do NOT submit a product description or feature list - must focus on the problem itself

## Evidence Required
- A document containing your problem definition and severity ratings
- Each severity rating must include your rationale and data sources (even if estimated)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there a clear problem statement (100-300 words) that describes a problem, NOT a solution or product?** (Reject if they describe what their product does instead of what problem exists)
2. **Is a specific target customer segment identified?** (e.g., "small restaurant owners" not just "businesses")
3. **Are there ratings for at least 3 different severity dimensions?** (e.g., frequency, cost impact, number of people affected, time wasted, urgency)
4. **Does each severity rating include a quantitative estimate?** (Look for numbers: "500 people", "$2000/month", "daily occurrence" - NOT vague terms like "many", "significant", "often")
5. **Is there a rationale or data source mentioned for each rating?** (Even if it says "estimated based on..." or "according to..." - they should explain where numbers come from)

**Reject if:**

- The document describes their product features or solution instead of focusing on the problem itself
- Severity ratings use only vague qualitative terms without any numbers ("very painful", "common issue", "many people")
- Fewer than 3 severity dimensions are rated
- The document is under 100 words or appears to be AI-generated filler content
- No target customer segment is specified (or it's overly broad like "everyone" or "people")$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there a clear problem statement (100-300 words) that describes a problem, NOT a solution or product?** (Reject if they describe what their product does instead of what problem exists)","2. **Is a specific target customer segment identified?** (e.g., \"small restaurant owners\" not just \"businesses\")","3. **Are there ratings for at least 3 different severity dimensions?** (e.g., frequency, cost impact, number of people affected, time wasted, urgency)","4. **Does each severity rating include a quantitative estimate?** (Look for numbers: \"500 people\", \"$2000/month\", \"daily occurrence\" - NOT vague terms like \"many\", \"significant\", \"often\")","5. **Is there a rationale or data source mentioned for each rating?** (Even if it says \"estimated based on...\" or \"according to...\" - they should explain where numbers come from)"]},{"category":"Reject if","points":["- The document describes their product features or solution instead of focusing on the problem itself","- Severity ratings use only vague qualitative terms without any numbers (\"very painful\", \"common issue\", \"many people\")","- Fewer than 3 severity dimensions are rated","- The document is under 100 words or appears to be AI-generated filler content","- No target customer segment is specified (or it's overly broad like \"everyone\" or \"people\")"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 4,
   190, 152, true, 'team', true,
   false, 7, true, 1,
   array['stage-1', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-02', $tj$Define Your Customer Persona$tj$, $tj$Lock down who needs your solution and exactly how to reach them$tj$,
   $tj$# Define Your Customer Persona

## Task Description
Create a detailed Customer Persona profile (CP) document that identifies who needs your solution and specifies how to reach them.

## Requirements
- Define at least 3 specific customer segments with demographics (age range, income level, job title, or company size)
- List 5+ specific problems or pain points your customer persona experiences
- Include 3+ concrete channels where you can reach these customers (e.g., "LinkedIn groups for SaaS founders," not just "social media")
- Specify what does NOT count: generic descriptions like "small businesses" or "young professionals" without further detail

## Evidence Required
- URL to your ICP document (Google Doc, Notion page, or PDF)
- Document must be viewable/accessible for verification$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** - Click the provided URL. Does it open a viewable Google Doc, Notion page, PDF, or similar document (not a login wall or broken link)?
2. **Are there 3+ specific customer segments with real details?** - Does each segment include concrete demographics like "SaaS founders with 5-10 employees" or "HR managers at 100-500 person companies" (not vague terms like "small businesses" or "young professionals")?
3. **Are there 5+ specific pain points listed?** - Can you count at least 5 distinct problems or frustrations the customer experiences? (e.g., "spending 10+ hours/week on manual data entry" vs just "inefficiency")
4. **Are there 3+ concrete outreach channels named?** - Does it specify exact places like "r/entrepreneur subreddit" or "Product Hunt community" (not generic answers like "social media" or "online forums")?
5. **Is this original work for their specific product?** - Does the CP clearly connect to a real product or business idea (not a generic template with placeholder text)?

**Reject if:**

- The document link is inaccessible, requires login credentials, or is broken
- Customer segments use only vague descriptions without specific demographics or characteristics
- The document lists fewer than 3 segments, 5 pain points, OR 3 channels
- Channels are generic (just "social media," "LinkedIn," "email") without specific communities, groups, or tactics
- The document appears to be an unmodified template, AI-generated placeholder content, or copied from another source without customization$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** - Click the provided URL. Does it open a viewable Google Doc, Notion page, PDF, or similar document (not a login wall or broken link)?","2. **Are there 3+ specific customer segments with real details?** - Does each segment include concrete demographics like \"SaaS founders with 5-10 employees\" or \"HR managers at 100-500 person companies\" (not vague terms like \"small businesses\" or \"young professionals\")?","3. **Are there 5+ specific pain points listed?** - Can you count at least 5 distinct problems or frustrations the customer experiences? (e.g., \"spending 10+ hours/week on manual data entry\" vs just \"inefficiency\")","4. **Are there 3+ concrete outreach channels named?** - Does it specify exact places like \"r/entrepreneur subreddit\" or \"Product Hunt community\" (not generic answers like \"social media\" or \"online forums\")?","5. **Is this original work for their specific product?** - Does the CP clearly connect to a real product or business idea (not a generic template with placeholder text)?"]},{"category":"Reject if","points":["- The document link is inaccessible, requires login credentials, or is broken","- Customer segments use only vague descriptions without specific demographics or characteristics","- The document lists fewer than 3 segments, 5 pain points, OR 3 channels","- Channels are generic (just \"social media,\" \"LinkedIn,\" \"email\") without specific communities, groups, or tactics","- The document appears to be an unmodified template, AI-generated placeholder content, or copied from another source without customization"]}]$tj$::jsonb,
   'idea-validation', 'urgent', 1, 6,
   260, 208, true, 'team', true,
   false, 7, true, 2,
   array['stage-1', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-03', $tj$Capture Your Value Proposition$tj$, $tj$Show customers exactly why they should choose you over alternatives.$tj$,
   $tj$# Capture Your Value Proposition

## Task Description
Create a clear value proposition document that explains why customers should choose your product over competitors.

## Requirements
- Must compare your solution against at least 2 specific alternatives (competitors, DIY solutions, or doing nothing)
- Must include at least 3 unique benefits of your product with concrete examples
- Must identify your target customer segment (who specifically this is for)
- Must be at least 300 words
- Generic statements like "better quality" or "great service" without specifics do NOT count

## Evidence Required
- Link to your value proposition document (Google Doc, Notion page, PDF, or similar)
- Document must be publicly accessible or have view permissions enabled$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the document accessible?** Open the provided link - can you view the full document without requesting access?
2. **Does it identify a specific target customer?** Is there a clear description of WHO this product is for (not just "everyone" or "businesses")?
3. **Does it compare against at least 2 specific alternatives?** Are there named competitors, specific DIY approaches, or "doing nothing" mentioned by name (not just "other products")?
4. **Are there at least 3 concrete benefits with examples?** Each benefit should explain HOW it helps with specific details (e.g., "Saves 5 hours per week by automating reports" NOT just "saves time").
5. **Is it at least 300 words?** Copy the text into a word counter (like wordcounter.net) - does it meet the minimum?

**Reject if:**

- The document link is broken, requires login, or asks for access permission
- Only vague competitors mentioned ("other apps", "traditional methods") without naming specific alternatives
- Benefits are generic without examples (like "better quality", "great service", "easy to use" with no explanation of HOW or WHY)
- Under 300 words or appears to be AI-generated filler text with no real product details
- The document is clearly about a fake/made-up product with no real thought put into the value proposition$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the document accessible?** Open the provided link - can you view the full document without requesting access?","2. **Does it identify a specific target customer?** Is there a clear description of WHO this product is for (not just \"everyone\" or \"businesses\")?","3. **Does it compare against at least 2 specific alternatives?** Are there named competitors, specific DIY approaches, or \"doing nothing\" mentioned by name (not just \"other products\")?","4. **Are there at least 3 concrete benefits with examples?** Each benefit should explain HOW it helps with specific details (e.g., \"Saves 5 hours per week by automating reports\" NOT just \"saves time\").","5. **Is it at least 300 words?** Copy the text into a word counter (like wordcounter.net) - does it meet the minimum?"]},{"category":"Reject if","points":["- The document link is broken, requires login, or asks for access permission","- Only vague competitors mentioned (\"other apps\", \"traditional methods\") without naming specific alternatives","- Benefits are generic without examples (like \"better quality\", \"great service\", \"easy to use\" with no explanation of HOW or WHY)","- Under 300 words or appears to be AI-generated filler text with no real product details","- The document is clearly about a fake/made-up product with no real thought put into the value proposition"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 4,
   190, 152, true, 'team', true,
   false, 7, false, 3,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-04', $tj$Assemble your MVP team with critical skills$tj$, $tj$Recruit the exact skills your MVP needs to launch$tj$,
   $tj$# Assemble your MVP team with critical skills

## Task Description
Recruit at least 1 team member with whom you can cover the core technical, design, and business skills required to build and launch your MVP.

## Requirements
- Minimum 2 StartSchool students committed to the project
- Must cover at least these 3 critical areas: technical development, product design, and business dev/marketing
- Friends or family members count ONLY if they have verifiable skills in the required areas
- All team members must have explicitly agreed to work on the MVP (verbal agreement does NOT count)

## Evidence Required
- Document listing each team member's name, role, and specific skills they bring
- Any relevant proof of their expertise (link to portfolio, LinkedIn, GitHub, previous projects, or credentials) or a description of how they will develop the skills needed for their role
- Written confirmation from each team member (email, signed agreement, or chat screenshot showing their commitment to the project)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document list at least 3 team members** (not including the submitter) with their names, roles, and specific skills clearly stated?

2. **Do the team members collectively cover all 3 critical areas:** technical development (coding/engineering), product design (UI/UX), and business/marketing?

3. **Is there proof of expertise for each team member?** Click the provided links - does each person have a portfolio, LinkedIn profile, GitHub account, previous work samples, or credentials that demonstrate their claimed skills?

4. **Is there written confirmation from each team member?** Check for emails, signed documents, or chat screenshots where each person explicitly agrees to work on this MVP project.

5. **Are the expertise proofs legitimate?** Check that LinkedIn profiles are real (have connections, work history), GitHub accounts show actual code, portfolios display real work (not just templates).

**Reject if:**

- Only 1-2 team members listed, or fewer than 3 people total (excluding submitter)
- Missing any of the 3 core skill areas (technical, design, OR business/marketing)
- No proof of expertise provided for one or more team members, or links are broken/lead to blank pages
- Missing written commitment from any team member - verbal agreements or "they said yes" doesn't count
- Team member "proof" appears fake (empty GitHub, LinkedIn with 0 connections, portfolio showing only stock images/templates)
- Document only shows the submitter's own skills without distinct team members
- Commitments are vague or don't specifically mention this MVP project$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document list at least 3 team members** (not including the submitter) with their names, roles, and specific skills clearly stated?","2. **Do the team members collectively cover all 3 critical areas:** technical development (coding/engineering), product design (UI/UX), and business/marketing?","3. **Is there proof of expertise for each team member?** Click the provided links - does each person have a portfolio, LinkedIn profile, GitHub account, previous work samples, or credentials that demonstrate their claimed skills?","4. **Is there written confirmation from each team member?** Check for emails, signed documents, or chat screenshots where each person explicitly agrees to work on this MVP project.","5. **Are the expertise proofs legitimate?** Check that LinkedIn profiles are real (have connections, work history), GitHub accounts show actual code, portfolios display real work (not just templates)."]},{"category":"Reject if","points":["- Only 1-2 team members listed, or fewer than 3 people total (excluding submitter)","- Missing any of the 3 core skill areas (technical, design, OR business/marketing)","- No proof of expertise provided for one or more team members, or links are broken/lead to blank pages","- Missing written commitment from any team member - verbal agreements or \"they said yes\" doesn't count","- Team member \"proof\" appears fake (empty GitHub, LinkedIn with 0 connections, portfolio showing only stock images/templates)","- Document only shows the submitter's own skills without distinct team members","- Commitments are vague or don't specifically mention this MVP project"]}]$tj$::jsonb,
   'team-growth', 'high', 1, 3,
   180, 144, true, 'team', true,
   false, 7, false, 4,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-05', $tj$Share Personal Why & 3-Year Business Vision$tj$, $tj$Record each teammate's personal motivation and 3-year business vision$tj$,
   $tj$# Share Personal Why & 3-Year Business Vision

## Task Description
Record a video or document where each team member shares their personal motivation for building this startup and their vision for where the business will be in 3 years.

## Requirements
- Must include every team member's personal "why" (their individual motivation for doing this startup)
- Must include a specific 3-year business vision with at least 3 measurable goals (e.g., revenue, users, market position, team size)
- Video must be at least 2 minutes total
- Generic statements like do NOT count
- AI-generated content without personal editing and authentic voice does NOT count

## Evidence Required
- Link to unlisted video (YouTube, Loom, etc.) OR shared Google Doc/Notion page
- Document must be accessible without requiring login permissions$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the content?** Open the link - does it load without asking you to request access or login?

2. **Does each team member share their personal "why"?** Check that every person explains their individual motivation with specific personal details (not just "to make money" or "to be successful")

3. **Is there a 3-year business vision with at least 3 specific, measurable goals?** Look for concrete numbers or milestones like "reach $500K revenue" or "acquire 10,000 users" (not vague goals like "be successful" or "grow the business")

4. **Does it meet the minimum length?** For video: Is it at least 2 minutes long? For document: Copy the text into a word counter - is it at least 300 words?

5. **Does it sound authentic and personal?** Read/watch at least 2 minutes - does it include personal stories, specific experiences, or individual perspectives (not generic business language that sounds AI-written)?

**Reject if:**

- Link requires access permission or doesn't load
- Any team member is missing or their "why" is just generic phrases without personal context
- The 3-year vision has fewer than 3 measurable goals OR goals are vague ("be big," "help people")
- Content is under 2 minutes (video) or 300 words (document)
- Content is clearly AI-generated without personal editing (overly formal, no specific personal details, uses generic business buzzwords throughout)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the content?** Open the link - does it load without asking you to request access or login?","2. **Does each team member share their personal \"why\"?** Check that every person explains their individual motivation with specific personal details (not just \"to make money\" or \"to be successful\")","3. **Is there a 3-year business vision with at least 3 specific, measurable goals?** Look for concrete numbers or milestones like \"reach $500K revenue\" or \"acquire 10,000 users\" (not vague goals like \"be successful\" or \"grow the business\")","4. **Does it meet the minimum length?** For video: Is it at least 2 minutes long? For document: Copy the text into a word counter - is it at least 300 words?","5. **Does it sound authentic and personal?** Read/watch at least 2 minutes - does it include personal stories, specific experiences, or individual perspectives (not generic business language that sounds AI-written)?"]},{"category":"Reject if","points":["- Link requires access permission or doesn't load","- Any team member is missing or their \"why\" is just generic phrases without personal context","- The 3-year vision has fewer than 3 measurable goals OR goals are vague (\"be big,\" \"help people\")","- Content is under 2 minutes (video) or 300 words (document)","- Content is clearly AI-generated without personal editing (overly formal, no specific personal details, uses generic business buzzwords throughout)"]}]$tj$::jsonb,
   'team-growth', 'low', 1, 2,
   70, 56, true, 'team', true,
   false, 7, false, 5,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-06', $tj$List team's core values$tj$, $tj$Agree on 3-5 core values that should guide how your team works together and write them down$tj$,
   $tj$# List team's core values

## Task Description
Define 3-5 core values that will guide decision-making and behavior in your startup.

## Requirements
- Must include between 3-5 distinct core values
- Each value must have a title (1-3 words) and explanation (at least 20 words)
- Values must be specific to how your team operates (generic values like "integrity" or "excellence" without context do NOT count)
- Each value must include at least one concrete example of how it influences team behavior or decisions
- Discuss the ways in which your team will try to resolve disagreements

## Evidence Required
- URL publicly accessible or viewable by reviewers$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document contain between 3-5 distinct core values?** Count them - there should be at least 3 and no more than 5 separate values listed.

2. **Does each value have a short title (1-3 words) AND a longer explanation (count to verify at least 20 words)?** Check every single value - all must have both parts.

3. **Are the values specific to this team/startup?** Each value must go beyond generic terms - look for context about HOW they work, not just "integrity" or "innovation" alone. If it could apply to any company without changes, it's too generic.

4. **Does each value include at least one concrete example?** Look for phrases like "For example...", "This means we...", or specific scenarios showing how the value affects decisions or behavior. Each of the 3-5 values needs its own example.

5. **Can you access and read the full document?** Click the link - if it asks for permission, requires login, or doesn't load, it fails.

**Reject if:**

- Fewer than 3 or more than 5 core values are listed
- Any value is missing either a title or an explanation, or the explanation is clearly under 20 words
- Values are generic corporate buzzwords without specific context (e.g., just "Excellence" or "Teamwork" with no explanation of what that means for THIS team)
- Any value lacks a concrete example of how it influences team behavior or decisions
- The document link is broken, requires access permission, or doesn't actually contain core values$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document contain between 3-5 distinct core values?** Count them - there should be at least 3 and no more than 5 separate values listed.","2. **Does each value have a short title (1-3 words) AND a longer explanation (count to verify at least 20 words)?** Check every single value - all must have both parts.","3. **Are the values specific to this team/startup?** Each value must go beyond generic terms - look for context about HOW they work, not just \"integrity\" or \"innovation\" alone. If it could apply to any company without changes, it's too generic.","4. **Does each value include at least one concrete example?** Look for phrases like \"For example...\", \"This means we...\", or specific scenarios showing how the value affects decisions or behavior. Each of the 3-5 values needs its own example.","5. **Can you access and read the full document?** Click the link - if it asks for permission, requires login, or doesn't load, it fails."]},{"category":"Reject if","points":["- Fewer than 3 or more than 5 core values are listed","- Any value is missing either a title or an explanation, or the explanation is clearly under 20 words","- Values are generic corporate buzzwords without specific context (e.g., just \"Excellence\" or \"Teamwork\" with no explanation of what that means for THIS team)","- Any value lacks a concrete example of how it influences team behavior or decisions","- The document link is broken, requires access permission, or doesn't actually contain core values"]}]$tj$::jsonb,
   'team-growth', 'high', 1, 2,
   170, 136, true, 'team', true,
   false, 7, false, 6,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-07', $tj$Define Team Roles, Responsibilities & Decision-Making$tj$, $tj$Create a shared agreement defining each team member's responsibilities, weekly time commitment, and decision-making.$tj$,
   $tj$# Define Team Roles, Responsibilities & Decision-Making

## Task Description
Create a shared agreement defining each team member's responsibilities, weekly time commitment, and decision-making authority.

## Requirements
 -Responsibilities: Define at least 2 specific responsibilities for each team member.
- Time Commitment: Specify each team member's weekly commitment (minimum 5 hours).
- Decision-Making: Assign one co-founder as the final decision-maker for each key area (Product, Customers/Sales, Technology, Hiring), ensure every co-founder owns at least one area, and define a conflict resolution process.

## Evidence Required
- Link to a completed, dated agreement listing all team members, accessible to reviewers without requesting permission.$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** Open the link - does it load without requesting access? (Google Docs should be "Anyone with the link can view", PDFs should open directly)

2. **Are all 4 key areas assigned?** Does the document clearly list WHO is the final decision-maker for: (a) Product decisions, (b) Customer/Sales decisions, (c) Technical decisions, and (d) Hiring decisions?

3. **Does each area have exactly ONE decision-maker?** Check that no area says "both of us" or "team decision" - each must have a single named person with final authority.

4. **Does each founder own at least one area?** If there are 2 founders, each should be the decision-maker for at least 1-2 areas. If there are 3+ founders, each should own at least 1 area.

5. **Is there a conflict resolution process?** Does the document explain what happens when founders disagree and can't reach consensus? (Look for a section about deadlocks, tie-breakers, or escalation)

**Reject if:**

- Document is not accessible (requires login, shows "Request Access", or link is broken)
- Any of the 4 key decision areas (product, customer/sales, tech, hiring) are missing
- Any area lists multiple people as "co-decision-makers" or says "we decide together"
- Non-founders (advisors, investors, friends, board members) are listed as decision-makers
- Document is just a brief note or outline with less than 4 clearly defined areas
- No conflict resolution or deadlock process is mentioned anywhere$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** Open the link - does it load without requesting access? (Google Docs should be \"Anyone with the link can view\", PDFs should open directly)","2. **Are all 4 key areas assigned?** Does the document clearly list WHO is the final decision-maker for: (a) Product decisions, (b) Customer/Sales decisions, (c) Technical decisions, and (d) Hiring decisions?","3. **Does each area have exactly ONE decision-maker?** Check that no area says \"both of us\" or \"team decision\" - each must have a single named person with final authority.","4. **Does each founder own at least one area?** If there are 2 founders, each should be the decision-maker for at least 1-2 areas. If there are 3+ founders, each should own at least 1 area.","5. **Is there a conflict resolution process?** Does the document explain what happens when founders disagree and can't reach consensus? (Look for a section about deadlocks, tie-breakers, or escalation)"]},{"category":"Reject if","points":["- Document is not accessible (requires login, shows \"Request Access\", or link is broken)","- Any of the 4 key decision areas (product, customer/sales, tech, hiring) are missing","- Any area lists multiple people as \"co-decision-makers\" or says \"we decide together\"","- Non-founders (advisors, investors, friends, board members) are listed as decision-makers","- Document is just a brief note or outline with less than 4 clearly defined areas","- No conflict resolution or deadlock process is mentioned anywhere"]}]$tj$::jsonb,
   'team-growth', 'high', 1, 3,
   180, 144, true, 'team', true,
   false, 7, false, 7,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-08', $tj$Establish Meeting Schedule & Documentation$tj$, $tj$Schedule team meetings your entire group has agreed to attend and agree on common procedures$tj$,
   $tj$# Establish Meeting Schedule & Documentation

## Task Description
Create and document a recurring meeting schedule that all team members have committed to attending. Set up an automatic system of documenting the meetings, so nothing falls through the cracks

## Requirements

Set up
- Must include at least 2 different types of recurring meetings (e.g., daily standup, weekly sync, sprint planning)
- Each meeting must specify: day/time, duration, attendees, and purpose
- All team members must confirm their agreement in writing (signatures, written confirmation, or chat screenshots)
- Include at least one policy for how you'll handle workspace challenges (e.g., scheduling conflicts)

Schedule
- Meetings scheduled must span at least 4 weeks into the future
- Personal calendar entries alone do NOT count - must be a centralized system

Tracking
- Create an automated note-taking system that will work every meeting without failure
- Agree on how meeting notes will be turned into tasks and updates and assign a person responsible

## Evidence Required
- A URL containing the complete meeting schedule, with at least 2 weeks of meetings that have already occured
- Confirmation from each team member agreeing to attend$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you open the document link?** Does it lead to a viewable shared document (Google Doc, Notion, calendar screenshot, or similar)?

2. **Are there at least 2 different recurring meetings listed?** Check that the document shows at least two distinct meeting types (e.g., "Daily Standup" and "Weekly Planning" - not just one meeting repeated).

3. **Does each meeting include all 4 details?** Verify every meeting lists: (1) day/time, (2) duration, (3) who attends, and (4) the meeting's purpose.

4. **Is there written agreement from all team members?** Look for signatures, typed confirmations, or screenshots showing each team member explicitly agreeing to attend these meetings.

5. **Do the meetings span at least 4 weeks?** Check the dates - the schedule should cover meetings happening over at least a 4-week period from the start date.

**Reject if:**

- The link is broken, requires special access you don't have, or doesn't open to a document
- Only 1 type of meeting is listed, or meetings are missing required details (day/time, duration, attendees, or purpose)
- There's only a calendar invite or meeting link without written confirmation from team members
- No team member confirmations exist, or not all team members have confirmed in writing
- The schedule covers less than 4 weeks, or dates are missing/unclear$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you open the document link?** Does it lead to a viewable shared document (Google Doc, Notion, calendar screenshot, or similar)?","2. **Are there at least 2 different recurring meetings listed?** Check that the document shows at least two distinct meeting types (e.g., \"Daily Standup\" and \"Weekly Planning\" - not just one meeting repeated).","3. **Does each meeting include all 4 details?** Verify every meeting lists: (1) day/time, (2) duration, (3) who attends, and (4) the meeting's purpose.","4. **Is there written agreement from all team members?** Look for signatures, typed confirmations, or screenshots showing each team member explicitly agreeing to attend these meetings.","5. **Do the meetings span at least 4 weeks?** Check the dates - the schedule should cover meetings happening over at least a 4-week period from the start date."]},{"category":"Reject if","points":["- The link is broken, requires special access you don't have, or doesn't open to a document","- Only 1 type of meeting is listed, or meetings are missing required details (day/time, duration, attendees, or purpose)","- There's only a calendar invite or meeting link without written confirmation from team members","- No team member confirmations exist, or not all team members have confirmed in writing","- The schedule covers less than 4 weeks, or dates are missing/unclear"]}]$tj$::jsonb,
   'team-growth', 'high', 1, 4,
   190, 152, true, 'team', true,
   false, 7, false, 8,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-09', $tj$Build Your Team's Workspace Model$tj$, $tj$Define how your team will work together—in-office, hybrid, or remote.$tj$,
   $tj$# Build Your Team's Workspace Model

## Task Description
Define and document your team's workspace arrangement by choosing between in-office, hybrid, or remote work and establishing clear operational guidelines.

## Requirements
- Select one workspace model: fully in-office, hybrid, or fully remote
- Define specific work hours or core collaboration times (including time zones if remote/hybrid)

## Evidence Required
- Link to a document (Google Doc, Notion, PDF, etc.) containing your complete workspace model
- Document must be viewable for the StartSchool team without login$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the document accessible?** Open the link without logging in - can you view the full content?

2. **Is a workspace model clearly chosen?** Does the document explicitly state whether the team is in-office, hybrid, or fully remote?

3. **Are work hours/collaboration times defined?** Does it specify when team members work or meet? (For remote/hybrid: are time zones mentioned?)

4. **Are communication protocols established?** Does it list which tools to use (like Slack, email, Zoom) and for what purposes OR expected response times?

5. **Is equipment/tools listed?** Does it mention what each team member needs to work (like laptop, software, headphones, desk setup)?

6. **Is there at least one workspace policy?** Does it include a rule or plan for handling a challenge like scheduling conflicts, timezone coordination, or office space sharing?

**Reject if:**

- The link requires login, password, or special access to view
- No workspace model is selected (must say in-office, hybrid, or remote)
- Document is mostly empty, placeholder text, or under 100 words of actual content
- It's a generic template copied from the internet without team-specific customization (check for placeholder text like "[Company Name]" or "Insert here")
- Missing 3 or more of the required elements (work hours, communication protocols, equipment, or policy)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the document accessible?** Open the link without logging in - can you view the full content?","2. **Is a workspace model clearly chosen?** Does the document explicitly state whether the team is in-office, hybrid, or fully remote?","3. **Are work hours/collaboration times defined?** Does it specify when team members work or meet? (For remote/hybrid: are time zones mentioned?)","4. **Are communication protocols established?** Does it list which tools to use (like Slack, email, Zoom) and for what purposes OR expected response times?","5. **Is equipment/tools listed?** Does it mention what each team member needs to work (like laptop, software, headphones, desk setup)?","6. **Is there at least one workspace policy?** Does it include a rule or plan for handling a challenge like scheduling conflicts, timezone coordination, or office space sharing?"]},{"category":"Reject if","points":["- The link requires login, password, or special access to view","- No workspace model is selected (must say in-office, hybrid, or remote)","- Document is mostly empty, placeholder text, or under 100 words of actual content","- It's a generic template copied from the internet without team-specific customization (check for placeholder text like \"[Company Name]\" or \"Insert here\")","- Missing 3 or more of the required elements (work hours, communication protocols, equipment, or policy)"]}]$tj$::jsonb,
   'team-growth', 'medium', 1, 1,
   110, 88, true, 'team', true,
   false, 7, false, 9,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-10', $tj$Set Up Shared Task Organization System$tj$, $tj$Create a shared space where all tasks are visible, organized, and accessible to your team.$tj$,
   $tj$# Set Up Shared Task Organization System

## Task Description
Create and configure a shared digital workspace where your team can view, organize, and track all information related to your project

## Requirements

It must document
- Team roles
- OKRs and tracking
- Decicion matrix
- Team meeting schedule with proof of everyone's agreement
- At least 10 real tasks distributed across different categories, stages, and team members

Techncial requirements
- All team members must have access to view and edit the workspace
- Must include clear labels (e.g., "To Do," "In Progress," "Done")

## Evidence Required
- URL to the shared task management workspace or screenshots$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is it a recognized task management tool?** Open the link and verify it's from Trello, Asana, Notion, ClickUp, Monday.com, Todoist, Jira, or a similar dedicated task management platform (NOT Google Docs, Excel, or a personal note-taking app).

2. **Can you access and view the workspace?** Click the provided URL - does it load without requiring login credentials or special permissions?

3. **Are there at least 10 distinct tasks visible?** Count the tasks in the workspace - can you clearly see 10 or more separate task items with titles or descriptions?

4. **Is there an organization system with multiple categories?** Can you see at least 2 different sections, columns, labels, or stages (like "To Do," "In Progress," "Done" or team member assignments)?

5. **Does it appear to be for team collaboration?** Look for evidence this is shared (multiple assignees, comments from different people, or tasks assigned to different team members) - not just a personal to-do list.

**Reject if:**

- The link is a personal document (Google Docs, Word, Excel spreadsheet, personal notes)
- The link requires login credentials or shows "Access Denied"
- There are fewer than 10 tasks visible in the workspace
- All tasks are in a single list with no categories, columns, or organizational structure
- It's clearly a fake workspace created only for this task (e.g., all tasks created in the last 5 minutes with generic placeholder text like "Task 1," "Task 2," "Task 3")
- The workspace is completely empty except for default template content$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is it a recognized task management tool?** Open the link and verify it's from Trello, Asana, Notion, ClickUp, Monday.com, Todoist, Jira, or a similar dedicated task management platform (NOT Google Docs, Excel, or a personal note-taking app).","2. **Can you access and view the workspace?** Click the provided URL - does it load without requiring login credentials or special permissions?","3. **Are there at least 10 distinct tasks visible?** Count the tasks in the workspace - can you clearly see 10 or more separate task items with titles or descriptions?","4. **Is there an organization system with multiple categories?** Can you see at least 2 different sections, columns, labels, or stages (like \"To Do,\" \"In Progress,\" \"Done\" or team member assignments)?","5. **Does it appear to be for team collaboration?** Look for evidence this is shared (multiple assignees, comments from different people, or tasks assigned to different team members) - not just a personal to-do list."]},{"category":"Reject if","points":["- The link is a personal document (Google Docs, Word, Excel spreadsheet, personal notes)","- The link requires login credentials or shows \"Access Denied\"","- There are fewer than 10 tasks visible in the workspace","- All tasks are in a single list with no categories, columns, or organizational structure","- It's clearly a fake workspace created only for this task (e.g., all tasks created in the last 5 minutes with generic placeholder text like \"Task 1,\" \"Task 2,\" \"Task 3\")","- The workspace is completely empty except for default template content"]}]$tj$::jsonb,
   'team-growth', 'medium', 1, 3,
   130, 104, true, 'team', true,
   false, 7, false, 10,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-01', $tj$1 team bonding session per month$tj$, $tj$Plan and run monthly activities that bring your team together outside work.$tj$,
   $tj$# 1 team bonding session per month

## Task Description
Plan and execute team bonding activity with documented participation from your team members.

## Requirements
- Must run a bonding session this month
- Activity has to have 3 team members participating
- Activities must be non-work related (regular meetings, standups, or work sessions do not count)
- Each activity must last at least 30 minutes

## Evidence Required
- Document containing: activity dates, type of activity, list of attendees for each session, and photos or screenshots
- Brief description (2-3 sentences) of what each activity involved$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. Does the document show 2 activities spread across 3 different months?

2. Does each activity list 3 team members by name (including the student)?

3. Does the document include photos or screenshots?

4. Is there a brief description (at least 1-2 sentences) explaining what happened in each activity?

5. Are the activities clearly non-work related (not regular meetings, standups, planning sessions, or work discussions)?

**Reject if:**

- Any activity lists fewer than 3 participants
- All 4 activities are the same type (e.g., all coffee chats, all lunches)
- Photos/screenshots are provided for fewer than 3 activities
- Activities are work-related (sprint planning, standups, project meetings, work presentations, etc.)
- The same photos are reused for multiple activities
- Document is missing key information (dates, attendee names, or descriptions)
- Photos appear to be from the internet rather than actual team events$tj$,
   $tj$[{"category":"What to evaluate","points":["1. Does the document show 2 activities spread across 3 different months?","2. Does each activity list 3 team members by name (including the student)?","3. Does the document include photos or screenshots?","4. Is there a brief description (at least 1-2 sentences) explaining what happened in each activity?","5. Are the activities clearly non-work related (not regular meetings, standups, planning sessions, or work discussions)?"]},{"category":"Reject if","points":["- Any activity lists fewer than 3 participants","- All 4 activities are the same type (e.g., all coffee chats, all lunches)","- Photos/screenshots are provided for fewer than 3 activities","- Activities are work-related (sprint planning, standups, project meetings, work presentations, etc.)","- The same photos are reused for multiple activities","- Document is missing key information (dates, attendee names, or descriptions)","- Photos appear to be from the internet rather than actual team events"]}]$tj$::jsonb,
   'repeatable-tasks', 'low', 1, 2,
   70, 56, true, 'team', true,
   true, 28, false, 11,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-02', $tj$Run a Team Retrospective After Each Sprint or Hackathon$tj$, $tj$After every sprint or hackathon, review as a team what worked, what didn't and what to change.$tj$,
   $tj$# Run a Team Retrospective After Each Sprint or Hackathon

## Task Description
Within 3 days after a sprint, hackathon or other intensive work period, hold a short team retrospective (30-45 minutes). Every member shares what went well, what didn't, and the team agrees on concrete changes for the next sprint.

## Requirements
- Held within 3 days after the sprint or hackathon
- All team members take part
- Cover 3 questions: What went well? What didn't work? What will we change?
- Agree on at least 2 concrete changes, each with an owner
- From the second retro on: check whether the changes from the last retro were made

## Evidence Required
- Retro notes with date, participants and answers to the 3 questions
- List of agreed changes with owners
- (From the second retro) status of the changes from the previous retro
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Was it held on time?** Is the retro date within 3 days after a sprint or hackathon?
2. **Did everyone take part?** Are all team members listed?
3. **Are the 3 questions answered?** Are there real answers about what went well, what didn't and what to change?
4. **Are there concrete changes with owners?** Are at least 2 changes listed, each with a person responsible?

**Reject if:**

- Not linked to a specific sprint or hackathon
- Team members missing without explanation
- Answers are generic ("communication could be better") with no concrete changes
- Changes have no owners$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Was it held on time?** Is the retro date within 3 days after a sprint or hackathon?","2. **Did everyone take part?** Are all team members listed?","3. **Are the 3 questions answered?** Are there real answers about what went well, what didn't and what to change?","4. **Are there concrete changes with owners?** Are at least 2 changes listed, each with a person responsible?"]},{"category":"Reject if","points":["- Not linked to a specific sprint or hackathon","- Team members missing without explanation","- Answers are generic (\"communication could be better\") with no concrete changes","- Changes have no owners"]}]$tj$::jsonb,
   'repeatable-tasks', 'medium', 1, 1,
   110, 88, true, 'team', true,
   true, 14, false, 12,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-11', $tj$Retro after january's hackathon$tj$, $tj$Look back at the January hackathon as a team: what you built, what you learned and what you do next.$tj$,
   $tj$# Retro after january's hackathon

## Task Description
Within 7 days after the January Building Hackathon, hold a quick team retro (about 60 minutes). Compare what you planned to build with what you actually built, talk honestly about how you worked together, and decide what to do with your MVP next.

## Requirements
- Held within 7 days after the last day of the hackathon
- All team members take part and each person adds at least one point of their own
- Compare plan and result: what you wanted to have ready by the end, what works now, and what is missing or broken
- Answer 3 questions about your teamwork: What went well? What slowed us down? What will we do differently next time?
- Write down at least 2 things you learned about your product, users or idea (e.g., from testing, mentor feedback or questions people asked)
- Agree on 2-3 next steps for the 2 weeks after the hackathon, each with an owner and a deadline
- This is a one-time task about the January hackathon. The same retro can NOT also be submitted for 'Run a Team Retrospective After Each Sprint or Hackathon'

## Evidence Required
- Retro notes with the date, participants and each person's points
- Short comparison of plan and result, with a link to or screenshot of what you built
- Your 2 or more learnings
- List of 2-3 next steps with owners and deadlines
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Was it held on time?** Is the retro date within 7 days after the last day of the January hackathon?
2. **Did everyone take part?** Are all team members listed, each with at least one point of their own?
3. **Are plan and result compared?** Is it clear what the team wanted to build, what works now and what is missing, with a link or screenshot?
4. **Are the 3 teamwork questions answered?** Are there specific answers about what went well, what slowed the team down and what they will do differently?
5. **Are there real learnings?** Are at least 2 specific learnings about the product, users or idea written down?
6. **Are there clear next steps?** Are there 2-3 next steps, each with an owner and a deadline?

**Note for reviewers:**
- **Do NOT reject because the MVP wasn't finished.** An honest look at what didn't work is a good result for this task.

**Reject if:**

- The retro is about a different event, or was held more than 7 days after the hackathon
- Team members are missing without explanation
- There is no comparison of plan and result, or nothing shows what was built
- Answers are generic ("communication could be better") with no examples from the hackathon
- Next steps have no owners or deadlines
- The same retro notes were already submitted for 'Run a Team Retrospective After Each Sprint or Hackathon'$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Was it held on time?** Is the retro date within 7 days after the last day of the January hackathon?","2. **Did everyone take part?** Are all team members listed, each with at least one point of their own?","3. **Are plan and result compared?** Is it clear what the team wanted to build, what works now and what is missing, with a link or screenshot?","4. **Are the 3 teamwork questions answered?** Are there specific answers about what went well, what slowed the team down and what they will do differently?","5. **Are there real learnings?** Are at least 2 specific learnings about the product, users or idea written down?","6. **Are there clear next steps?** Are there 2-3 next steps, each with an owner and a deadline?"]},{"category":"Note for reviewers","points":["- **Do NOT reject because the MVP wasn't finished.** An honest look at what didn't work is a good result for this task."]},{"category":"Reject if","points":["- The retro is about a different event, or was held more than 7 days after the hackathon","- Team members are missing without explanation","- There is no comparison of plan and result, or nothing shows what was built","- Answers are generic (\"communication could be better\") with no examples from the hackathon","- Next steps have no owners or deadlines","- The same retro notes were already submitted for 'Run a Team Retrospective After Each Sprint or Hackathon'"]}]$tj$::jsonb,
   'team-growth', 'medium', 1, 1,
   110, 88, true, 'team', true,
   false, 7, false, 13,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-03', $tj$Schedule monthly Advisory Call for Targeted Feedback$tj$, $tj$Get monthly feedback from mentors on your biggest business challenge$tj$,
   $tj$# Schedule monthly Advisory Call for Targeted Feedback

## Task Description
Schedule and complete at least one advisory call (every month) with a mentor or industry expert to get feedback on your current biggest business challenge.

## Requirements
- Must be a scheduled 1-on-1 call (not a group session or async message)
- Call must be at least 20 minutes long
- Must focus on a specific business challenge you're currently facing
- Mentor must have relevant experience in your industry or problem area
- Casual catch-ups or networking calls do NOT count

## Evidence Required
- Document containing: call date/time, mentor name and background, the challenge discussed, and 3+ key takeaways from the conversation
- Confirmation from mentor (email screenshot or calendar invite showing the completed meeting)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document include all 4 required elements:** call date/time, mentor name with their background/expertise, the specific business challenge discussed, and at least 3 key takeaways?

2. **Is there proof the call happened?** Check for a calendar invite showing "accepted" or "completed" status, OR an email from the mentor confirming the call took place.

3. **Does the mentor have relevant expertise?** Based on their background described, could they reasonably advise on the challenge discussed? (e.g., marketing expert for marketing challenge, technical founder for product challenge)

4. **Was it a real advisory call?** The challenge and takeaways should be specific and actionable - not generic networking advice like "keep pushing" or "stay focused."

5. **Does the evidence show a 1-on-1 call of 20+ minutes?** Check the calendar invite duration or that the document mentions call length. Group sessions or "quick chats" don't count.

**Reject if:**

- No proof of the call (missing calendar invite or mentor confirmation email)
- Document is missing key elements (no takeaways, no challenge described, no mentor background, or no date/time)
- The "mentor" is a friend, family member, or fellow student (not an industry expert)
- Call was clearly just networking/casual ("picked their brain" or "got coffee" without specific business focus)
- Evidence looks templated or AI-generated without specific details (generic advice that could apply to any business)
- Calendar shows the meeting was scheduled but there's no proof it actually happened (no "accepted" status or completion confirmation)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document include all 4 required elements:** call date/time, mentor name with their background/expertise, the specific business challenge discussed, and at least 3 key takeaways?","2. **Is there proof the call happened?** Check for a calendar invite showing \"accepted\" or \"completed\" status, OR an email from the mentor confirming the call took place.","3. **Does the mentor have relevant expertise?** Based on their background described, could they reasonably advise on the challenge discussed? (e.g., marketing expert for marketing challenge, technical founder for product challenge)","4. **Was it a real advisory call?** The challenge and takeaways should be specific and actionable - not generic networking advice like \"keep pushing\" or \"stay focused.\"","5. **Does the evidence show a 1-on-1 call of 20+ minutes?** Check the calendar invite duration or that the document mentions call length. Group sessions or \"quick chats\" don't count."]},{"category":"Reject if","points":["- No proof of the call (missing calendar invite or mentor confirmation email)","- Document is missing key elements (no takeaways, no challenge described, no mentor background, or no date/time)","- The \"mentor\" is a friend, family member, or fellow student (not an industry expert)","- Call was clearly just networking/casual (\"picked their brain\" or \"got coffee\" without specific business focus)","- Evidence looks templated or AI-generated without specific details (generic advice that could apply to any business)","- Calendar shows the meeting was scheduled but there's no proof it actually happened (no \"accepted\" status or completion confirmation)"]}]$tj$::jsonb,
   'repeatable-tasks', 'medium', 1, 3,
   130, 104, true, 'team', true,
   true, 28, false, 14,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-12', $tj$Identify Critical Assumptions for Viability$tj$, $tj$Validate that customers care, will pay, and face the problem often$tj$,
   $tj$# Identify Critical Assumptions for Viability

## Task Description
Document the key assumptions that must be true for your startup idea to succeed, focusing on customer demand, willingness to pay, and problem frequency.

## Requirements
- Identify at least 5 critical assumptions across these categories: customer pain point existence, willingness to pay, problem frequency, and solution viability
- Each assumption must be written as a testable statement (e.g., "Small business owners experience X problem at least weekly")
- Rank your assumptions by risk level (which assumptions, if false, would kill your business)
- Include at least one assumption specifically about customer willingness to pay your proposed price point
- Generic statements like "customers exist" or "people want solutions" do NOT count - assumptions must be specific to your business

## Evidence Required
- A document containing your ranked list of critical assumptions with explanations
- For each assumption, include: the assumption statement, why it's critical to your business, and how you could test it$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document list at least 5 specific, testable assumptions?** Each should be a clear statement that can be proven true or false (e.g., "Restaurant owners spend 5+ hours weekly on inventory management" NOT "customers have problems")
2. **Is there at least one assumption specifically about willingness to pay?** Look for statements mentioning a price point, payment frequency, or budget allocation (e.g., "Freelancers will pay $29/month for this tool")
3. **Are the assumptions ranked by risk level?** The document should clearly indicate which assumptions are most critical (e.g., numbered 1-5, labeled "high/medium/low risk", or explained in order of importance)
4. **Does each assumption include both why it's critical AND how to test it?** Check that every assumption has an explanation of business impact plus a testing method (survey, interview, experiment, etc.)
5. **Are the assumptions specific to their particular business?** The statements should include details about their target customer, their specific problem, or their unique solution—NOT generic statements like "people want to save time" or "customers need solutions"

**Reject if:**

- Fewer than 5 distinct assumptions are listed (combined or repeated assumptions only count once)
- No assumption addresses willingness to pay, pricing, or customer budget
- Assumptions are generic and could apply to any business (e.g., "customers exist", "marketing is important", "we need users")
- The document is just a link to an external template or AI-generated example without personalization to their specific startup
- No ranking/prioritization system is present or explained$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document list at least 5 specific, testable assumptions?** Each should be a clear statement that can be proven true or false (e.g., \"Restaurant owners spend 5+ hours weekly on inventory management\" NOT \"customers have problems\")","2. **Is there at least one assumption specifically about willingness to pay?** Look for statements mentioning a price point, payment frequency, or budget allocation (e.g., \"Freelancers will pay $29/month for this tool\")","3. **Are the assumptions ranked by risk level?** The document should clearly indicate which assumptions are most critical (e.g., numbered 1-5, labeled \"high/medium/low risk\", or explained in order of importance)","4. **Does each assumption include both why it's critical AND how to test it?** Check that every assumption has an explanation of business impact plus a testing method (survey, interview, experiment, etc.)","5. **Are the assumptions specific to their particular business?** The statements should include details about their target customer, their specific problem, or their unique solution—NOT generic statements like \"people want to save time\" or \"customers need solutions\""]},{"category":"Reject if","points":["- Fewer than 5 distinct assumptions are listed (combined or repeated assumptions only count once)","- No assumption addresses willingness to pay, pricing, or customer budget","- Assumptions are generic and could apply to any business (e.g., \"customers exist\", \"marketing is important\", \"we need users\")","- The document is just a link to an external template or AI-generated example without personalization to their specific startup","- No ranking/prioritization system is present or explained"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 4,
   190, 152, true, 'team', true,
   false, 7, true, 15,
   array['stage-1', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-13', $tj$Find 5 Alternatives to Your Problem Solution$tj$, $tj$Research and document 5 alternatives to solve your problem.$tj$,
   $tj$# Find 5 Alternatives to Your Problem Solution

## Task Description
Research and document 5 different existing solutions that address the same problem your startup aims to solve.

## Requirements
- Must identify exactly 5 different solutions (products, services, or methods currently available)
- Each solution must include: name, description of how it solves the problem, and target user
- Solutions must be real and currently available (no concepts or discontinued products)
- At least 3 must be direct competitors (solving the problem the same way)
- At least 2 must be indirect alternatives (solving the problem differently)

## Evidence Required
- A document URL containing all 5 solutions with their names, descriptions, and target users
- Document must be accessible without login/permission requirements$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document contain exactly 5 different solutions?** Count them - there should be 5 distinct products, services, or methods listed.
2. **Does each solution include all three required details?** Check that every solution has: (1) a name, (2) description of how it solves the problem, and (3) target user identified.
3. **Are the solutions real and currently available?** Quickly search 2-3 solution names - do they exist and are they still active (not shut down or "coming soon")?
4. **Can you access the document without logging in?** Open the link in a private/incognito browser window - does it load without requiring a password or access request?
5. **Are at least 3 solutions direct competitors?** Do at least 3 solutions solve the problem in a similar/same way to each other?
6. **Are at least 2 solutions different approaches?** Do at least 2 solutions take a notably different approach to solving the same problem?

**Reject if:**

- Document contains fewer or more than 5 solutions
- Any solution is missing the name, problem-solving description, or target user
- Document requires login, access request, or shows "permission denied"
- Solutions are clearly fictional, discontinued products, or just ideas/concepts (not real offerings)
- All 5 solutions are essentially the same type of approach (no diversity in solution methods)
- Student just listed 5 random products that don't actually solve the stated problem
- Document is mostly empty, placeholder text, or Lorem Ipsum filler$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document contain exactly 5 different solutions?** Count them - there should be 5 distinct products, services, or methods listed.","2. **Does each solution include all three required details?** Check that every solution has: (1) a name, (2) description of how it solves the problem, and (3) target user identified.","3. **Are the solutions real and currently available?** Quickly search 2-3 solution names - do they exist and are they still active (not shut down or \"coming soon\")?","4. **Can you access the document without logging in?** Open the link in a private/incognito browser window - does it load without requiring a password or access request?","5. **Are at least 3 solutions direct competitors?** Do at least 3 solutions solve the problem in a similar/same way to each other?","6. **Are at least 2 solutions different approaches?** Do at least 2 solutions take a notably different approach to solving the same problem?"]},{"category":"Reject if","points":["- Document contains fewer or more than 5 solutions","- Any solution is missing the name, problem-solving description, or target user","- Document requires login, access request, or shows \"permission denied\"","- Solutions are clearly fictional, discontinued products, or just ideas/concepts (not real offerings)","- All 5 solutions are essentially the same type of approach (no diversity in solution methods)","- Student just listed 5 random products that don't actually solve the stated problem","- Document is mostly empty, placeholder text, or Lorem Ipsum filler"]}]$tj$::jsonb,
   'idea-validation', 'low', 1, 8,
   130, 104, true, 'team', true,
   false, 7, false, 16,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-14', $tj$Analyze Market Demand & SEO with Ahrefs$tj$, $tj$Research market demand, keywords, competitors and plan your SEO growth strategy.$tj$,
   $tj$# Analyze Market Demand & SEO with Ahrefs

## Task Description
Use Ahrefs to research your market's demand, identify high-value keywords, analyze competitors, and create a documented SEO growth strategy.

## Requirements
- Must analyze at least 3 direct competitors using Ahrefs' Site Explorer
- Must identify and document at least 20 relevant keywords with search volume data from Ahrefs
- Must include specific traffic metrics (Domain Rating, organic traffic, top pages) for each competitor
- Must create an actionable SEO strategy with at least 3 specific tactics based on your research
- Generic keyword lists without Ahrefs data do NOT count

## Evidence Required
- Link to a document (Google Doc, Notion, PDF) containing your complete analysis
- Document must include screenshots from Ahrefs showing competitor metrics and keyword data
- Document must include your written SEO strategy with prioritized actions$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document contain Ahrefs screenshots?** Look for at least 3 screenshots showing Ahrefs interface (Site Explorer data, keyword data, or competitor metrics). The Ahrefs logo/branding should be visible.
2. **Are 3 competitors analyzed with specific metrics?** Check that the document lists 3 different competitor websites with numbers for: Domain Rating (DR), organic traffic estimates, and/or top performing pages from Ahrefs.
3. **Are 20+ keywords listed with search volume data?** Count the keywords in the document. Each keyword should have a search volume number next to it (e.g., "email marketing - 18,000"). Must total at least 20 keywords.
4. **Is there a written SEO strategy with 5+ specific tactics?** Look for a strategy section with at least 3 actionable items (e.g., "Target long-tail keywords in Q1", "Create content for X keyword cluster"). Generic advice like "do SEO" doesn't count.
5. **Can you access and view the document?** Click the provided link. Does it open without requiring special permissions? Can you read the full content?

**Reject if:**

- No Ahrefs screenshots are present, or screenshots are clearly from other tools (SEMrush, Ubersuggest, etc.)
- Fewer than 3 competitors analyzed OR competitors lack specific numerical metrics
- Fewer than 20 keywords listed OR keywords don't have search volume numbers attached
- The "strategy" is just a bullet list of generic SEO tips without connection to their specific research
- Document link is broken, requires access permission, or is empty/incomplete
- Document appears copied from a template or tutorial (check if competitor names match the student's actual market)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document contain Ahrefs screenshots?** Look for at least 3 screenshots showing Ahrefs interface (Site Explorer data, keyword data, or competitor metrics). The Ahrefs logo/branding should be visible.","2. **Are 3 competitors analyzed with specific metrics?** Check that the document lists 3 different competitor websites with numbers for: Domain Rating (DR), organic traffic estimates, and/or top performing pages from Ahrefs.","3. **Are 20+ keywords listed with search volume data?** Count the keywords in the document. Each keyword should have a search volume number next to it (e.g., \"email marketing - 18,000\"). Must total at least 20 keywords.","4. **Is there a written SEO strategy with 5+ specific tactics?** Look for a strategy section with at least 3 actionable items (e.g., \"Target long-tail keywords in Q1\", \"Create content for X keyword cluster\"). Generic advice like \"do SEO\" doesn't count.","5. **Can you access and view the document?** Click the provided link. Does it open without requiring special permissions? Can you read the full content?"]},{"category":"Reject if","points":["- No Ahrefs screenshots are present, or screenshots are clearly from other tools (SEMrush, Ubersuggest, etc.)","- Fewer than 3 competitors analyzed OR competitors lack specific numerical metrics","- Fewer than 20 keywords listed OR keywords don't have search volume numbers attached","- The \"strategy\" is just a bullet list of generic SEO tips without connection to their specific research","- Document link is broken, requires access permission, or is empty/incomplete","- Document appears copied from a template or tutorial (check if competitor names match the student's actual market)"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 12,
   270, 216, true, 'team', true,
   false, 7, false, 17,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-04', $tj$Learn From Real-World Business Cases$tj$, $tj$Study how successful businesses solved real problems and apply lessons to yours.$tj$,
   $tj$# Learn From Real-World Business Cases

## Task Description
Research and analyze a real business case study, then document specific lessons you can apply to your own startup.

## Requirements
- Must analyze a real, documented business case (not hypothetical scenarios or generic advice articles)
- Case study must be from the last 10 years and include verifiable details (company names, dates, outcomes)
- Must identify at least 3 specific, actionable lessons with clear explanations of how each applies to your startup
- Must include the problem the business faced, their solution, and measurable results
- Business blog posts, opinion pieces, and "listicles" do NOT count as case studies

## Questions to Answer
- What problem did the company face and why?
- What strategy did the company implement to solve it?
- What worked, what didn't, and what measurable results were achieved?
- What were the key factors behind its success or failure?
- What 3+ actionable lessons can you apply to your startup?
- What specific actions will you take based on these lessons, and how will you measure their impact?

## Evidence Required
- Link to a shared document (Google Doc, Notion, etc.) containing your case study analysis
- Document must include: the source/link to the original case study, answers to the questions above, and your 3+ actionable lessons with startup applications$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the shared document accessible?** Click the provided link - can you view the document without requesting access?

2. **Does it analyze a real, documented case study?** Verify that the original source includes specific company names, dates, and outcomes rather than generic business advice.

3. **Is the case study recent and verifiable?** Check whether the documented business situation occurred within the last 10 years.

4. **Are all required questions answered?** Verify that the analysis covers the business problem, strategy, what worked and what didn't, measurable results, and key factors behind success or failure.

5. **Are there 3+ specific, actionable lessons?** Check whether each lesson is supported by the case study and clearly explains how it applies to the student's own startup.

6. **Are specific actions and success metrics defined?** Verify that the student identifies concrete actions they will take based on the lessons and explains how they will measure their impact.

**Reject if:**

- The document link is private, broken, or requires access requests
- The case study is older than 10 years or cannot be verified
- The "case study" is a blog post, opinion piece, motivational article, hypothetical scenario, or generic business advice list
- No link to the original case study is provided
- Any of the required questions are unanswered
- The analysis lacks measurable business results
- There are fewer than 3 actionable lessons, or the lessons are generic without clear application to the student's startup
- The document only summarizes the case study without demonstrating critical analysis
- Specific actions or methods for measuring their impact are missing$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the shared document accessible?** Click the provided link - can you view the document without requesting access?","2. **Does it analyze a real, documented case study?** Verify that the original source includes specific company names, dates, and outcomes rather than generic business advice.","3. **Is the case study recent and verifiable?** Check whether the documented business situation occurred within the last 10 years.","4. **Are all required questions answered?** Verify that the analysis covers the business problem, strategy, what worked and what didn't, measurable results, and key factors behind success or failure.","5. **Are there 3+ specific, actionable lessons?** Check whether each lesson is supported by the case study and clearly explains how it applies to the student's own startup.","6. **Are specific actions and success metrics defined?** Verify that the student identifies concrete actions they will take based on the lessons and explains how they will measure their impact."]},{"category":"Reject if","points":["- The document link is private, broken, or requires access requests","- The case study is older than 10 years or cannot be verified","- The \"case study\" is a blog post, opinion piece, motivational article, hypothetical scenario, or generic business advice list","- No link to the original case study is provided","- Any of the required questions are unanswered","- The analysis lacks measurable business results","- There are fewer than 3 actionable lessons, or the lessons are generic without clear application to the student's startup","- The document only summarizes the case study without demonstrating critical analysis","- Specific actions or methods for measuring their impact are missing"]}]$tj$::jsonb,
   'repeatable-tasks', 'medium', 1, 4,
   140, 112, true, 'team', true,
   true, 14, false, 18,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-15', $tj$Join an Online Startup Community Event$tj$, $tj$Network with founders and learn what problems they're solving$tj$,
   $tj$# Join an Online Startup Community Event

## Task Description
Attend a live online event focused on startups or entrepreneurship and network with at least 3 founders to learn about the problems they're solving.

## Requirements
- Must be a live, real-time event (no pre-recorded webinars or YouTube videos)
- Event must focus on startups, entrepreneurship, or founder topics
- Must have conversations with at least 3 different founders or startup team members
- Must learn and document what specific problem each founder is working to solve
- Does NOT count: watching a recording, attending non-startup events, or talking only to other students

## Evidence Required
- URL to the event page or registration confirmation
- Written summary (minimum 200 words) that includes: event name, date attended, and the 3 founders you spoke with including their startup names and the problems they're solving
- Screenshot or photo showing proof of your attendance (e.g., participant list with your name, event chat, virtual background with event branding)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there a URL to a real event page?** Click the link - does it show an actual online startup/entrepreneurship event (not a random webpage, YouTube video, or pre-recorded webinar)?

2. **Does the summary include all required details?** Check that it mentions: event name, specific date attended, 3 different founder names, 3 different startup names, and 3 specific problems being solved (minimum 200 words total).

3. **Is there visual proof of attendance?** Look for a screenshot/photo showing they were actually there (participant list with their name visible, chat messages from them, or event interface with branding). Stock photos or generic event marketing images don't count.

4. **Did they attend LIVE?** Does the evidence show they joined in real-time? Red flags: they mention "watched the recording," past event dates with no proof, or times that don't match the event schedule.

5. **Are the 3 founders real and different people?** Do the startup names and problems sound specific and legitimate (not generic like "helping people" or obviously made up)? Each founder should be from a DIFFERENT startup.

**Reject if:**

- The URL is to a recorded video, YouTube, podcast, or non-live content
- The summary is under 200 words or missing required information (event name, date, or any of the 3 founders/startups/problems)
- No screenshot/photo provided, or the proof doesn't show their actual attendance (just event marketing material)
- The event is not startup/entrepreneurship focused (reject general business, marketing, or unrelated tech events)
- The 3 "founders" are clearly fake, all from the same company, or the problems described are too vague to be real (like "making the world better")
- Evidence shows they watched a recording instead of attending live$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there a URL to a real event page?** Click the link - does it show an actual online startup/entrepreneurship event (not a random webpage, YouTube video, or pre-recorded webinar)?","2. **Does the summary include all required details?** Check that it mentions: event name, specific date attended, 3 different founder names, 3 different startup names, and 3 specific problems being solved (minimum 200 words total).","3. **Is there visual proof of attendance?** Look for a screenshot/photo showing they were actually there (participant list with their name visible, chat messages from them, or event interface with branding). Stock photos or generic event marketing images don't count.","4. **Did they attend LIVE?** Does the evidence show they joined in real-time? Red flags: they mention \"watched the recording,\" past event dates with no proof, or times that don't match the event schedule.","5. **Are the 3 founders real and different people?** Do the startup names and problems sound specific and legitimate (not generic like \"helping people\" or obviously made up)? Each founder should be from a DIFFERENT startup."]},{"category":"Reject if","points":["- The URL is to a recorded video, YouTube, podcast, or non-live content","- The summary is under 200 words or missing required information (event name, date, or any of the 3 founders/startups/problems)","- No screenshot/photo provided, or the proof doesn't show their actual attendance (just event marketing material)","- The event is not startup/entrepreneurship focused (reject general business, marketing, or unrelated tech events)","- The 3 \"founders\" are clearly fake, all from the same company, or the problems described are too vague to be real (like \"making the world better\")","- Evidence shows they watched a recording instead of attending live"]}]$tj$::jsonb,
   'customer-acquisition', 'low', 1, 3,
   80, 64, true, 'team', true,
   false, 7, false, 19,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-16', $tj$Master Interview Techniques for Customer Discovery$tj$, $tj$Conduct customer interviews and write a discovery script based on what you learn$tj$,
   $tj$# Master Interview Techniques for Customer Discovery

## Task Description
Conduct at least 3 customer discovery interviews using a structured script and document your findings in a written report.

## Requirements
- Must interview at least 3 different people who match your target customer profile
- Must use a prepared script with minimum 8 open-ended questions (no yes/no questions)
- Each interview must be at least 15 minutes long
- Must document key insights, pain points, and quotes from each interview
- Friends and family do NOT count unless they are genuine target customers who would pay for the solution

## Evidence Required
- Link to discovery script document showing your 8+ interview questions
- Link to findings report with summary of each interview (min. 200 words per interview)
- List of interviewee names/titles and interview dates to verify 3+ were conducted$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Script completeness:** Does the discovery script document contain at least 8 questions, and are they all open-ended (not yes/no questions)?
2. **Interview count:** Does the findings report include summaries for at least 3 different interviews, each with an identifiable interviewee name/title and date?
3. **Interview depth:** Is each of the 3 interview summaries at least 200 words long? (Do a quick word count check on 2-3 summaries)
4. **Genuine insights:** Does each interview summary include at least one specific customer pain point or direct quote that shows a real conversation happened?
5. **Target customer relevance:** Based on the student's startup idea (check their profile if needed), do the interviewees appear to match a realistic customer profile? (Not just "friend" or "roommate" without context)

**Reject if:**

- The script contains fewer than 8 questions OR includes multiple yes/no questions instead of open-ended ones
- Fewer than 5 interview summaries are provided, or any summary is under 200 words
- Interview summaries are generic/templated (same structure repeated, no specific details or quotes)
- All interviewees are obviously friends/family with no explanation of why they're target customers (e.g., "My mom, my roommate, my friend Jake")
- Documents are inaccessible, password-protected, or require special permissions to view$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Script completeness:** Does the discovery script document contain at least 8 questions, and are they all open-ended (not yes/no questions)?","2. **Interview count:** Does the findings report include summaries for at least 3 different interviews, each with an identifiable interviewee name/title and date?","3. **Interview depth:** Is each of the 3 interview summaries at least 200 words long? (Do a quick word count check on 2-3 summaries)","4. **Genuine insights:** Does each interview summary include at least one specific customer pain point or direct quote that shows a real conversation happened?","5. **Target customer relevance:** Based on the student's startup idea (check their profile if needed), do the interviewees appear to match a realistic customer profile? (Not just \"friend\" or \"roommate\" without context)"]},{"category":"Reject if","points":["- The script contains fewer than 8 questions OR includes multiple yes/no questions instead of open-ended ones","- Fewer than 5 interview summaries are provided, or any summary is under 200 words","- Interview summaries are generic/templated (same structure repeated, no specific details or quotes)","- All interviewees are obviously friends/family with no explanation of why they're target customers (e.g., \"My mom, my roommate, my friend Jake\")","- Documents are inaccessible, password-protected, or require special permissions to view"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 6,
   210, 168, true, 'team', true,
   false, 7, false, 20,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-17', $tj$Verify Problem: Who, Current Solutions, Costs$tj$, $tj$Identify who has the problem, how they solve it now, and what it costs them.$tj$,
   $tj$# Verify Problem: Who, Current Solutions, Costs

## Task Description
Conduct and document interviews with at least 3 people who experience your target problem to understand who they are, how they currently solve it, and what it costs them.

## Requirements
- Interview at least 3 different people who actively experience the problem
- Document who each person is (role, context, demographics relevant to the problem)
- Identify the current solution each person uses (including doing nothing)
- Quantify the cost for each person (time, money, effort, or pain points)
- Friends and family do NOT count unless they genuinely experience the problem in a professional/real context

## Evidence Required
- A document containing interview notes or summary for all 3+ interviews
- Each interview must clearly show: interviewee background, current solution being used, and specific costs/pain points
- Document must be accessible via shareable URL (Google Doc, Notion, PDF, etc.)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there 3+ distinct interviews?** - Open the document and count. Each interview should have a separate section or clear delimiter showing different people were interviewed.
2. **Is each interviewee described?** - Does each interview include who the person is (their role, job, situation, or relevant background)? Should be more than just a name.
3. **Is a current solution documented for each person?** - Does each interview clearly state how that person currently handles the problem today? (This can be a workaround, another tool, manual process, or "doing nothing")
4. **Are specific costs/impacts mentioned for each person?** - Does each interview include concrete costs like "spends 5 hours/week", "pays $X/month", "loses Y customers", or specific pain points? Not just "it's frustrating."
5. **Do the interviewees seem real and relevant?** - Based on their descriptions and answers, do they appear to genuinely experience this problem? (Not just agreeing hypothetically)

**Reject if:**

- Fewer than 3 separate interviews are documented
- Interviews appear fabricated (identical responses, suspiciously perfect answers, no real details about the person)
- Interviewees clearly don't experience the problem (e.g., interviewing random friends about a B2B enterprise software problem they've never encountered)
- Current solutions are missing or vague (e.g., "they don't have one" without explanation)
- No specific costs are mentioned - only general statements like "it's annoying" or "it's expensive" without numbers or concrete examples
- Document link is broken or requires special access permissions$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there 3+ distinct interviews?** - Open the document and count. Each interview should have a separate section or clear delimiter showing different people were interviewed.","2. **Is each interviewee described?** - Does each interview include who the person is (their role, job, situation, or relevant background)? Should be more than just a name.","3. **Is a current solution documented for each person?** - Does each interview clearly state how that person currently handles the problem today? (This can be a workaround, another tool, manual process, or \"doing nothing\")","4. **Are specific costs/impacts mentioned for each person?** - Does each interview include concrete costs like \"spends 5 hours/week\", \"pays $X/month\", \"loses Y customers\", or specific pain points? Not just \"it's frustrating.\"","5. **Do the interviewees seem real and relevant?** - Based on their descriptions and answers, do they appear to genuinely experience this problem? (Not just agreeing hypothetically)"]},{"category":"Reject if","points":["- Fewer than 3 separate interviews are documented","- Interviews appear fabricated (identical responses, suspiciously perfect answers, no real details about the person)","- Interviewees clearly don't experience the problem (e.g., interviewing random friends about a B2B enterprise software problem they've never encountered)","- Current solutions are missing or vague (e.g., \"they don't have one\" without explanation)","- No specific costs are mentioned - only general statements like \"it's annoying\" or \"it's expensive\" without numbers or concrete examples","- Document link is broken or requires special access permissions"]}]$tj$::jsonb,
   'idea-validation', 'urgent', 1, 9,
   290, 232, true, 'team', true,
   false, 7, false, 21,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-05', $tj$Talk to 5 users weekly about recent struggles$tj$, $tj$Interview 5 customers weekly about their current problems and needs.$tj$,
   $tj$# Talk to 5 users weekly about recent struggles

## Task Description
Conduct interviews with 5 different customers this week to understand their current problems and needs.

## Requirements
- Must interview exactly 5 different people (not the same person multiple times)
- Each interview must be at least 10 minutes long
- Must focus on problems they experienced in the last 30 days
- Interviews with friends, family, or classmates do NOT count unless they fit your target customer profile
- Must document at least 2 specific problems or needs per person

## Evidence Required
- A single document (Google Doc, Notion page, or PDF) containing:
  - Date and duration of each interview
  - Name/role of each person interviewed (or anonymous identifier if needed)
  - Key problems and needs discovered from each conversation$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show exactly 5 different people interviewed?** Check that there are 5 distinct names, roles, or identifiers listed (e.g., "Sarah - Marketing Manager", "Anonymous User #1", etc.)

2. **Is each interview at least 10 minutes long?** Verify that duration is explicitly stated for each interview (e.g., "15 mins", "10-25 minutes") and none are under 10 minutes.

3. **Are there at least 2 specific problems/needs documented per person?** Count the problems or needs listed for each interviewee - each person should have minimum 2 distinct items mentioned.

4. **Do the problems relate to recent struggles (last 30 days)?** Check if the problems reference recent timeframes, current situations, or ongoing issues (not hypothetical future needs or problems from months/years ago).

5. **Does the document include dates for when interviews were conducted?** Verify that each interview has a date listed and all dates fall within the current or previous week.

**Reject if:**

- Only 3-4 people are listed (trying to pass with fewer interviews)
- Interview durations are missing or suspiciously vague ("quick chat", "brief discussion")
- The problems listed are extremely generic and identical across all 5 people (copy-paste gaming, e.g., all saying "needs more time")
- All 5 interviews happened on the same day at the same time (likely fabricated)
- The document is just a bulleted list with no context or appears to be AI-generated template responses$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show exactly 5 different people interviewed?** Check that there are 5 distinct names, roles, or identifiers listed (e.g., \"Sarah - Marketing Manager\", \"Anonymous User #1\", etc.)","2. **Is each interview at least 10 minutes long?** Verify that duration is explicitly stated for each interview (e.g., \"15 mins\", \"10-25 minutes\") and none are under 10 minutes.","3. **Are there at least 2 specific problems/needs documented per person?** Count the problems or needs listed for each interviewee - each person should have minimum 2 distinct items mentioned.","4. **Do the problems relate to recent struggles (last 30 days)?** Check if the problems reference recent timeframes, current situations, or ongoing issues (not hypothetical future needs or problems from months/years ago).","5. **Does the document include dates for when interviews were conducted?** Verify that each interview has a date listed and all dates fall within the current or previous week."]},{"category":"Reject if","points":["- Only 3-4 people are listed (trying to pass with fewer interviews)","- Interview durations are missing or suspiciously vague (\"quick chat\", \"brief discussion\")","- The problems listed are extremely generic and identical across all 5 people (copy-paste gaming, e.g., all saying \"needs more time\")","- All 5 interviews happened on the same day at the same time (likely fabricated)","- The document is just a bulleted list with no context or appears to be AI-generated template responses"]}]$tj$::jsonb,
   'repeatable-tasks', 'high', 1, 5,
   200, 160, true, 'team', true,
   true, 7, false, 22,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-18', $tj$Validate Your Problem With 20 Interviews$tj$, $tj$Talk to 20 people struggling with your problem. Listen only.$tj$,
   $tj$# Validate Your Problem With 20 Interviews

## Task Description
Conduct 20 interviews with people who experience the problem you're solving to validate that it's worth solving.

## Requirements
- Must complete exactly 20 interviews with people who have the problem (not friends/family)
- Each interview must be at least 15 minutes long
- Must focus on understanding their problem, not pitching your solution
- Interviews must be 1-on-1 (group sessions don't count)
- Must document key insights from each conversation

## Evidence Required
- Link to a document containing notes from all 20 interviews
- Each interview entry must include: interviewee role/context, date, key pain points discovered, and direct quotes
- Summary section highlighting the top 3 problems discovered across all interviews$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document contain exactly 20 separate interview entries?** Count them - each should be clearly numbered or separated.
2. **Does each interview entry include all 4 required elements:** interviewee role/context (e.g., "Marketing Manager at tech startup"), date of interview, key pain points they mentioned, and at least one direct quote from the interviewee?
3. **Are the interviews with people who actually experience the problem?** Check that interviewee descriptions show they have the problem (not just "friend" or "family member" with no context).
4. **Is there a summary section that lists the top 3 problems discovered?** This should be separate from the interview notes and synthesize findings across all conversations.
5. **Do the interviews focus on the problem, not pitching a solution?** Read 3-5 random interviews - the quotes and insights should be about their current struggles, not feedback on a product pitch.

**Reject if:**

- Fewer than 20 interviews documented, or interviews are clearly duplicated/copy-pasted with minor changes
- Multiple interviews have identical or suspiciously similar quotes (sign of fabrication)
- Interviewees are only described as "friend," "family," or generic labels with no role/context showing they have the problem
- Missing required elements: no dates, no quotes, no pain points, or no summary section
- Document is clearly an AI-generated template filled with generic responses rather than real conversation notes
- Interviews are less than a few sentences each (impossible to capture a 15-minute conversation that briefly)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document contain exactly 20 separate interview entries?** Count them - each should be clearly numbered or separated.","2. **Does each interview entry include all 4 required elements:** interviewee role/context (e.g., \"Marketing Manager at tech startup\"), date of interview, key pain points they mentioned, and at least one direct quote from the interviewee?","3. **Are the interviews with people who actually experience the problem?** Check that interviewee descriptions show they have the problem (not just \"friend\" or \"family member\" with no context).","4. **Is there a summary section that lists the top 3 problems discovered?** This should be separate from the interview notes and synthesize findings across all conversations.","5. **Do the interviews focus on the problem, not pitching a solution?** Read 3-5 random interviews - the quotes and insights should be about their current struggles, not feedback on a product pitch."]},{"category":"Reject if","points":["- Fewer than 20 interviews documented, or interviews are clearly duplicated/copy-pasted with minor changes","- Multiple interviews have identical or suspiciously similar quotes (sign of fabrication)","- Interviewees are only described as \"friend,\" \"family,\" or generic labels with no role/context showing they have the problem","- Missing required elements: no dates, no quotes, no pain points, or no summary section","- Document is clearly an AI-generated template filled with generic responses rather than real conversation notes","- Interviews are less than a few sentences each (impossible to capture a 15-minute conversation that briefly)"]}]$tj$::jsonb,
   'idea-validation', 'urgent', 1, 20,
   400, 320, true, 'team', true,
   false, 7, false, 23,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-19', $tj$Map User's Current Problem-Solving Journey$tj$, $tj$Visualize how customers currently solve your target problem$tj$,
   $tj$# Map User's Current Problem-Solving Journey

## Task Description
Create a visual diagram that shows step-by-step how your target customers currently solve the problem your startup addresses, without your solution.

## Requirements
- Must map steps in the current problem-solving process
- Each step must include the tools, methods, or workarounds users currently employ
- Must identify pain points, frustrations, or inefficiencies in the current journey
- Must be based on actual user research (interviews, observations, or surveys with real potential customers)
- Generic assumptions or hypothetical journeys do NOT count

## Evidence Required
- URL to a document containing your journey map (diagram, flowchart, or visual representation)
- Brief note (2-3 sentences) explaining your research method and number of users you studied$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document open and contain a visual diagram?** - Click the provided URL and verify it shows a journey map, flowchart, or visual representation (not just text)
2. **Are there steps shown?** - Count the steps in the current problem-solving process - must be 5 or more clearly labeled stages
3. **Does each step show current tools/methods/workarounds?** - Check that steps aren't empty boxes - each should mention what users currently do or use
4. **Are pain points or frustrations marked?** - Look for callouts, highlights, or annotations identifying problems, inefficiencies, or frustrations in the journey
5. **Is there a research method note?** - Verify the document includes 2-3 sentences explaining how they studied users (interviews/observations/surveys) and mentions a specific number of users

**Reject if:**

- URL doesn't work or requires special access/login you don't have
- No visual diagram present - only text descriptions or bullet points
- Fewer than 5 steps OR fewer than 3 pain points identified
- Generic/hypothetical journey (red flags: "users probably do...", "customers might...", no specific user count mentioned)
- No mention of research method or claims like "based on assumptions" or "estimated journey"
- Diagram is clearly AI-generated template with placeholder text unchanged$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document open and contain a visual diagram?** - Click the provided URL and verify it shows a journey map, flowchart, or visual representation (not just text)","2. **Are there steps shown?** - Count the steps in the current problem-solving process - must be 5 or more clearly labeled stages","3. **Does each step show current tools/methods/workarounds?** - Check that steps aren't empty boxes - each should mention what users currently do or use","4. **Are pain points or frustrations marked?** - Look for callouts, highlights, or annotations identifying problems, inefficiencies, or frustrations in the journey","5. **Is there a research method note?** - Verify the document includes 2-3 sentences explaining how they studied users (interviews/observations/surveys) and mentions a specific number of users"]},{"category":"Reject if","points":["- URL doesn't work or requires special access/login you don't have","- No visual diagram present - only text descriptions or bullet points","- Fewer than 5 steps OR fewer than 3 pain points identified","- Generic/hypothetical journey (red flags: \"users probably do...\", \"customers might...\", no specific user count mentioned)","- No mention of research method or claims like \"based on assumptions\" or \"estimated journey\"","- Diagram is clearly AI-generated template with placeholder text unchanged"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 12,
   270, 216, true, 'team', true,
   false, 7, false, 24,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-20', $tj$Analyze Competitor Business Models & Pricing$tj$, $tj$Identify 3-5 competitors and document their pricing and business models$tj$,
   $tj$# Analyze Competitor Business Models & Pricing

## Task Description
Research 3-5 direct competitors in your industry and document their pricing strategies and business models in a structured comparison.

## Requirements
- Must analyze exactly 3-5 competitors that offer similar products/services to your startup
- For each competitor, must document: business model type (B2B/B2C/marketplace/etc.), pricing tiers or structure, and key revenue streams
- Must identify at least one strategic insight or pattern across competitors (e.g., common price points, freemium adoption, target segments)
- Generic/indirect competitors do not count (e.g., analyzing Netflix when building a SaaS tool)
- AI-only summaries without source verification do not count

## Evidence Required
- Link to a document (Google Doc, Notion, PDF, or spreadsheet) containing your competitor analysis
- Document must include company names, their pricing details, and business model breakdown for each competitor$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there 3-5 direct competitors analyzed?** Count the competitors listed. Each must offer similar products/services (not just "in the same industry"). Generic platforms like Amazon, Netflix, or Google don't count unless the student is building a direct alternative.
2. **Does each competitor have all three required elements documented?** Check that EACH competitor includes: (a) business model type clearly stated (B2B, B2C, marketplace, SaaS, etc.), (b) specific pricing information (actual numbers, tiers, or pricing structure), and (c) revenue streams identified.
3. **Can you verify at least 2 competitors' pricing yourself?** Pick 2 random competitors from the list. Search for their website and pricing page. Does the documented pricing match what you find? (Exact match not required, but should be reasonably current)
4. **Is there at least one strategic insight about patterns?** Look for a section that compares across competitors (e.g., "all use freemium models," "enterprise pricing starts at $X range," "target SMBs vs enterprises"). This should be the student's own observation, not just a list.
5. **Is the document actually accessible and formatted?** Click the provided link. Does it open without requesting access? Is the information organized in a readable way (table, sections, or clear structure)?

**Reject if:**

- Only 1-2 competitors analyzed, or includes more than 5
- Competitors are not direct (e.g., analyzing Uber when building accounting software, or including giant tech companies as generic examples)
- Missing pricing numbers/structure for any competitor, or just says "freemium" without details
- Document is clearly AI-generated summary with no source verification or personal analysis (look for generic descriptions without specific pricing figures)
- Link is broken, requires access permission, or document is essentially empty$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there 3-5 direct competitors analyzed?** Count the competitors listed. Each must offer similar products/services (not just \"in the same industry\"). Generic platforms like Amazon, Netflix, or Google don't count unless the student is building a direct alternative.","2. **Does each competitor have all three required elements documented?** Check that EACH competitor includes: (a) business model type clearly stated (B2B, B2C, marketplace, SaaS, etc.), (b) specific pricing information (actual numbers, tiers, or pricing structure), and (c) revenue streams identified.","3. **Can you verify at least 2 competitors' pricing yourself?** Pick 2 random competitors from the list. Search for their website and pricing page. Does the documented pricing match what you find? (Exact match not required, but should be reasonably current)","4. **Is there at least one strategic insight about patterns?** Look for a section that compares across competitors (e.g., \"all use freemium models,\" \"enterprise pricing starts at $X range,\" \"target SMBs vs enterprises\"). This should be the student's own observation, not just a list.","5. **Is the document actually accessible and formatted?** Click the provided link. Does it open without requesting access? Is the information organized in a readable way (table, sections, or clear structure)?"]},{"category":"Reject if","points":["- Only 1-2 competitors analyzed, or includes more than 5","- Competitors are not direct (e.g., analyzing Uber when building accounting software, or including giant tech companies as generic examples)","- Missing pricing numbers/structure for any competitor, or just says \"freemium\" without details","- Document is clearly AI-generated summary with no source verification or personal analysis (look for generic descriptions without specific pricing figures)","- Link is broken, requires access permission, or document is essentially empty"]}]$tj$::jsonb,
   'legal-finance', 'medium', 1, 8,
   180, 144, true, 'team', true,
   false, 7, false, 25,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-21', $tj$Research & Analyze Competitor Pricing Tiers$tj$, $tj$Identify what customers will pay and where competitors price their offerings$tj$,
   $tj$# Research & Analyze Competitor Pricing Tiers

## Task Description
Create a competitor pricing analysis document that identifies at least 5 direct competitors' pricing structures and recommends a pricing strategy for your product.

## Requirements
- Analyze minimum 5 direct competitors in your industry/niche
- Document each competitor's pricing tiers (names, prices, features included per tier)
- Include at least 3 data points per competitor: starting price, highest tier price, and number of pricing tiers
- Identify pricing patterns across competitors (e.g., average entry price, common tier structure, feature differentiation)
- Provide a specific pricing recommendation for your product with justification based on your analysis
- Indirect competitors or unrelated products do NOT count toward the 5 competitor minimum

## Evidence Required
- Link to your competitor pricing analysis document (Google Doc, Notion, or PDF)
- Document must be publicly viewable or accessible via the link provided$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** Open the provided link - does it load without requiring login or special permissions?

2. **Does it analyze 5+ direct competitors?** Count the competitors listed - are there at least 5 companies that offer similar products/services (not just random businesses)?

3. **Does each competitor have the required 3 data points?** Check each competitor entry - can you find (a) starting/lowest price, (b) highest tier price, and (c) number of pricing tiers for at least 5 competitors?

4. **Is there pricing pattern analysis?** Does the document identify trends across competitors (like "most start at $X" or "common 3-tier structure")?

5. **Is there a specific pricing recommendation?** Does the student recommend actual prices for their own product with reasoning based on the competitor data?

**Reject if:**

- The link is broken, private, or requires login/access request
- Fewer than 5 competitors are analyzed, or competitors are clearly indirect/unrelated (e.g., analyzing Netflix pricing for a project management tool)
- Any competitor is missing the 3 required data points (starting price, highest price, number of tiers)
- The document is just a list of competitors with no pattern analysis or personal pricing recommendation
- The analysis is AI-generated with no evidence of actual research (generic statements, no specific prices, fictional competitors)
- Document is clearly plagiarized from another source or pre-existing template with no original analysis$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** Open the provided link - does it load without requiring login or special permissions?","2. **Does it analyze 5+ direct competitors?** Count the competitors listed - are there at least 5 companies that offer similar products/services (not just random businesses)?","3. **Does each competitor have the required 3 data points?** Check each competitor entry - can you find (a) starting/lowest price, (b) highest tier price, and (c) number of pricing tiers for at least 5 competitors?","4. **Is there pricing pattern analysis?** Does the document identify trends across competitors (like \"most start at $X\" or \"common 3-tier structure\")?","5. **Is there a specific pricing recommendation?** Does the student recommend actual prices for their own product with reasoning based on the competitor data?"]},{"category":"Reject if","points":["- The link is broken, private, or requires login/access request","- Fewer than 5 competitors are analyzed, or competitors are clearly indirect/unrelated (e.g., analyzing Netflix pricing for a project management tool)","- Any competitor is missing the 3 required data points (starting price, highest price, number of tiers)","- The document is just a list of competitors with no pattern analysis or personal pricing recommendation","- The analysis is AI-generated with no evidence of actual research (generic statements, no specific prices, fictional competitors)","- Document is clearly plagiarized from another source or pre-existing template with no original analysis"]}]$tj$::jsonb,
   'customer-acquisition', 'high', 1, 6,
   210, 168, true, 'team', true,
   false, 7, false, 26,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-22', $tj$Estimate Your Market Size Bottom-Up (TAM / SAM / SOM)$tj$, $tj$Calculate how big your market really is, starting from real customer numbers and prices.$tj$,
   $tj$# Estimate Your Market Size Bottom-Up (TAM / SAM / SOM)

## Task Description
Estimate the size of your market by counting customers and multiplying by what they would pay, instead of quoting large industry reports. Calculate TAM (everyone who has the problem), SAM (the part you can reach with your product and channels) and SOM (what you could realistically win in the next 1-2 years).

## Requirements
- Use the bottom-up method: number of customers x price per year
- Every number must have a source (statistics office, industry data, LinkedIn search, competitor data, your interviews)
- Clearly separate TAM, SAM and SOM with one sentence explaining each limit
- SOM must be based on your real channels and capacity, not a random % of TAM
- Write 2-3 sentences on whether this market is big enough for your goals

## Evidence Required
- Calculation table for TAM, SAM and SOM with numbers, prices and sources
- Short conclusion on whether the market is big enough
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is it bottom-up?** Is the calculation number of customers x price, not a quoted report number?
2. **Are numbers sourced?** Does every key number have a source?
3. **Are TAM, SAM and SOM clearly different?** Is each limit explained?
4. **Is SOM realistic?** Is SOM based on the team's channels and capacity?
5. **Is there a conclusion?** Does the team say whether the market is big enough?

**Reject if:**

- Only a top-down number ("the market is worth 5 billion")
- Key numbers have no sources
- SOM is just "1% of TAM" without reasoning
- No conclusion$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is it bottom-up?** Is the calculation number of customers x price, not a quoted report number?","2. **Are numbers sourced?** Does every key number have a source?","3. **Are TAM, SAM and SOM clearly different?** Is each limit explained?","4. **Is SOM realistic?** Is SOM based on the team's channels and capacity?","5. **Is there a conclusion?** Does the team say whether the market is big enough?"]},{"category":"Reject if","points":["- Only a top-down number (\"the market is worth 5 billion\")","- Key numbers have no sources","- SOM is just \"1% of TAM\" without reasoning","- No conclusion"]}]$tj$::jsonb,
   'idea-validation', 'medium', 1, 5,
   150, 120, true, 'team', true,
   false, 7, false, 27,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-23', $tj$Register and Configure Your Domain Name$tj$, $tj$Get your business a home on the internet with your own domain$tj$,
   $tj$# Register and Configure Your Domain Name

## Task Description
Purchase and set up a custom domain name for your business that is publicly accessible on the internet.

## Requirements
- Domain must be registered through any legitimate domain registrar (e.g., Namecheap, GoDaddy ect.)
- Domain name must be related to your business/project name
- Domain must be active and resolve to a live webpage or landing page (not a parked page)
- Free subdomains do NOT count (e.g., yourname.github.io, yourname.wixsite.com)
- Domain must be under your control (registered to you or your organization)

## Evidence Required
- URL to a publicly accessible document/screenshot showing proof of domain ownership (registrar dashboard, DNS settings page, or registration confirmation email with visible domain name and registration date)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is a custom domain shown?** Does the evidence display a legitimate domain name (like example.com or example.net) - NOT a subdomain like yourname.github.io or yourname.wixsite.com?

2. **Does the evidence prove ownership?** Can you see a registrar dashboard, DNS settings page, or registration confirmation email that shows the student controls this domain?

3. **Is the domain name visible and related to their business?** Can you clearly read the domain name, and does it reasonably connect to their business/project?

4. **Is the domain actually live?** Type the domain into your browser - does it load a real webpage or landing page (not just a "parked domain" page from the registrar)?

5. **Is the evidence legitimate?** Does it look like a real registrar interface (Namecheap, GoDaddy, Google Domains, etc.) or official email - not just text typed in a document?

**Reject if:**

- The domain is a free subdomain (contains patterns like: username.github.io, username.wixsite.com, username.wordpress.com, username.weebly.com)
- The domain doesn't load anything when you visit it, or shows only a registrar's "parked domain" page
- The evidence is just a screenshot of the domain URL in a browser (must show proof of registration/ownership)
- The evidence appears fake or photoshopped (mismatched fonts, suspicious layout, obviously edited text)
- No clear domain name is visible in the evidence provided$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is a custom domain shown?** Does the evidence display a legitimate domain name (like example.com or example.net) - NOT a subdomain like yourname.github.io or yourname.wixsite.com?","2. **Does the evidence prove ownership?** Can you see a registrar dashboard, DNS settings page, or registration confirmation email that shows the student controls this domain?","3. **Is the domain name visible and related to their business?** Can you clearly read the domain name, and does it reasonably connect to their business/project?","4. **Is the domain actually live?** Type the domain into your browser - does it load a real webpage or landing page (not just a \"parked domain\" page from the registrar)?","5. **Is the evidence legitimate?** Does it look like a real registrar interface (Namecheap, GoDaddy, Google Domains, etc.) or official email - not just text typed in a document?"]},{"category":"Reject if","points":["- The domain is a free subdomain (contains patterns like: username.github.io, username.wixsite.com, username.wordpress.com, username.weebly.com)","- The domain doesn't load anything when you visit it, or shows only a registrar's \"parked domain\" page","- The evidence is just a screenshot of the domain URL in a browser (must show proof of registration/ownership)","- The evidence appears fake or photoshopped (mismatched fonts, suspicious layout, obviously edited text)","- No clear domain name is visible in the evidence provided"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 1,
   110, 88, true, 'team', true,
   false, 7, false, 28,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-24', $tj$Create Waitlist Page to Test Market Demand$tj$, $tj$Test if customers want your product before building it$tj$,
   $tj$# Create Waitlist Page to Test Market Demand

## Task Description
Launch a public waitlist landing page that collects email addresses from potential customers interested in your product idea.

## Requirements
- Page must be publicly accessible via a live URL (not localhost or password-protected)
- Must include a clear value proposition explaining what product/service you're building
- Must have a functional email collection form that actually saves submissions
- Must collect at least 25 unique email signups from real people (not yourself, friends, or family members you directly asked)
- Pages created with AI builders (like v0, Lovable, etc.) without any customization do NOT count

## Evidence Required
- Public URL to your live waitlist page
- Screenshot or dashboard export showing 25+ email submissions with timestamps
- Brief explanation (2-3 sentences) of how you promoted the page to get signups$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the page publicly accessible?** - Click the provided URL. Does it load without requiring a password, login, or special access?
2. **Does it have a clear value proposition?** - Can you understand what product/service is being offered within 10 seconds of viewing the page?
3. **Is there a functional email collection form?** - Can you see an email input field and submit button on the page? (Don't actually submit)
4. **Does evidence show 25+ email signups?** - Check the screenshot/dashboard. Are there at least 25 different email addresses with timestamps visible?
5. **Did they explain their promotion method?** - Is there a 2-3 sentence explanation of how they got signups (beyond just sharing with friends/family)?

**Reject if:**

- The URL doesn't work, requires login/password, or shows "localhost" in the address
- The page is clearly a default template with zero customization (generic placeholder text like "Product Name" or "Your startup here")
- Evidence shows fewer than 20 signups OR all emails are obviously fake (like test1@test.com, test2@test.com)
- All signups happened within the same 5-minute window (suggests bulk fake entries)
- No promotion explanation provided, or they only mention "shared with friends and family"
- The page has no actual email form (just contact info or social links instead)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the page publicly accessible?** - Click the provided URL. Does it load without requiring a password, login, or special access?","2. **Does it have a clear value proposition?** - Can you understand what product/service is being offered within 10 seconds of viewing the page?","3. **Is there a functional email collection form?** - Can you see an email input field and submit button on the page? (Don't actually submit)","4. **Does evidence show 25+ email signups?** - Check the screenshot/dashboard. Are there at least 25 different email addresses with timestamps visible?","5. **Did they explain their promotion method?** - Is there a 2-3 sentence explanation of how they got signups (beyond just sharing with friends/family)?"]},{"category":"Reject if","points":["- The URL doesn't work, requires login/password, or shows \"localhost\" in the address","- The page is clearly a default template with zero customization (generic placeholder text like \"Product Name\" or \"Your startup here\")","- Evidence shows fewer than 20 signups OR all emails are obviously fake (like test1@test.com, test2@test.com)","- All signups happened within the same 5-minute window (suggests bulk fake entries)","- No promotion explanation provided, or they only mention \"shared with friends and family\"","- The page has no actual email form (just contact info or social links instead)"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 29,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-25', $tj$Set Up a Pre-order Pricing Page$tj$, $tj$Test demand for your product with a simple pricing page$tj$,
   $tj$# Set Up a Pre-order Pricing Page

## Task Description
Create and publish a live pricing page that allows visitors to pre-order your product before it's fully built.

## Requirements
- Page must be publicly accessible via a custom URL (not localhost)
- Must display at least 3 pricing tiers or product options with specific prices
- Must include a clear call-to-action button (e.g., "Pre-order Now", "Reserve Your Spot")
- Must have a functional way to collect customer information (email at minimum)
- Free plans, "Contact Us" pricing, or "Coming Soon" pages do NOT count

## Evidence Required
- Public URL to your live pricing page
- Screenshot showing the full page including pricing tiers and pre-order mechanism$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the page publicly accessible?** - Click the provided URL. Does it load without requiring a login or password? (localhost URLs should be rejected)
2. **Does the page show at least 3 specific pricing options?** - Can you see 3 or more tiers/products with actual dollar amounts (e.g., "$29", "€50", "£99")? Generic labels like "Free", "Contact Us", or "TBD" don't count.
3. **Is there a clear pre-order button?** - Do you see a button that says something like "Pre-order Now", "Reserve Your Spot", "Buy Now", or "Get Early Access"? (Not just "Learn More" or "Contact Us")
4. **Can you actually submit your information?** - Click the pre-order button. Does it open a form, payment page, or email collection field where you could enter at least an email address?
5. **Is this a real pricing page for their product?** - Does the page describe a specific product or service (not a generic template or example product)? Are there product details, features, or descriptions that make sense together?

**Reject if:**

- The URL doesn't work or requires special access/login credentials
- It's a localhost URL (127.0.0.1 or localhost in the address)
- Fewer than 3 pricing options are shown with actual numbers
- All tiers say "Free", "Contact Us", "$0", or "Price TBD"
- There's no way to pre-order or collect customer info (just informational text)
- The page is clearly a template example (Lorem ipsum text, "Your Product Name", stock photos with watermarks)
- It's just a "Coming Soon" landing page without pricing
- The pre-order button doesn't do anything when clicked (broken link/no form appears)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the page publicly accessible?** - Click the provided URL. Does it load without requiring a login or password? (localhost URLs should be rejected)","2. **Does the page show at least 3 specific pricing options?** - Can you see 3 or more tiers/products with actual dollar amounts (e.g., \"$29\", \"€50\", \"£99\")? Generic labels like \"Free\", \"Contact Us\", or \"TBD\" don't count.","3. **Is there a clear pre-order button?** - Do you see a button that says something like \"Pre-order Now\", \"Reserve Your Spot\", \"Buy Now\", or \"Get Early Access\"? (Not just \"Learn More\" or \"Contact Us\")","4. **Can you actually submit your information?** - Click the pre-order button. Does it open a form, payment page, or email collection field where you could enter at least an email address?","5. **Is this a real pricing page for their product?** - Does the page describe a specific product or service (not a generic template or example product)? Are there product details, features, or descriptions that make sense together?"]},{"category":"Reject if","points":["- The URL doesn't work or requires special access/login credentials","- It's a localhost URL (127.0.0.1 or localhost in the address)","- Fewer than 3 pricing options are shown with actual numbers","- All tiers say \"Free\", \"Contact Us\", \"$0\", or \"Price TBD\"","- There's no way to pre-order or collect customer info (just informational text)","- The page is clearly a template example (Lorem ipsum text, \"Your Product Name\", stock photos with watermarks)","- It's just a \"Coming Soon\" landing page without pricing","- The pre-order button doesn't do anything when clicked (broken link/no form appears)"]}]$tj$::jsonb,
   'idea-validation', 'medium', 1, 8,
   180, 144, true, 'team', true,
   false, 7, false, 30,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-26', $tj$Make Your Landing Page Mobile-Ready$tj$, $tj$Test your landing page on phones and tablets to ensure it works well.$tj$,
   $tj$# Make Your Landing Page Mobile-Ready

## Task Description
Test your landing page on at least 3 different mobile devices or screen sizes and fix any display or functionality issues.

## Requirements
- Must test on at least 3 different screen sizes (e.g., phone, tablet, desktop mobile view)
- All text must be readable without horizontal scrolling
- All buttons and links must be clickable and functional on mobile
- Images must load and display properly without breaking the layout
- Page must load in under 5 seconds on mobile connection

## Evidence Required
- Document (PDF or Google Doc) containing:
  - Screenshots of your landing page on 3 different mobile screen sizes
  - List of issues found and how you fixed them (or confirmation that no issues were found)
  - Device names or screen dimensions used for testing$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. Does the document contain screenshots from exactly 3 or more different screen sizes/devices?
2. Are the screen dimensions or device names clearly labeled for each screenshot (e.g., "iPhone 12 - 390x844", "iPad - 768x1024", "Android tablet")?
3. Can you see the full landing page in each screenshot showing that text is readable without horizontal scrolling?
4. Does the document include a written list of either: issues found + fixes applied, OR a clear statement that no issues were found?
5. Are all buttons/clickable elements visible and properly displayed in the screenshots (not cut off or overlapping)?

**Reject if:**

- Only 1-2 screenshots provided (must be 3+ different screen sizes)
- Screenshots are identical or show the same screen size with minor variations
- Screenshots are clearly from desktop view only (not actual mobile/tablet views)
- No device names or dimensions provided - you can't tell what sizes were tested
- Document is just screenshots with no written explanation of issues/fixes or "no issues" statement
- Screenshots show a completely broken page that clearly wasn't tested or fixed
- The submission is a screenshot of a mobile testing tool without showing actual results$tj$,
   $tj$[{"category":"What to evaluate","points":["1. Does the document contain screenshots from exactly 3 or more different screen sizes/devices?","2. Are the screen dimensions or device names clearly labeled for each screenshot (e.g., \"iPhone 12 - 390x844\", \"iPad - 768x1024\", \"Android tablet\")?","3. Can you see the full landing page in each screenshot showing that text is readable without horizontal scrolling?","4. Does the document include a written list of either: issues found + fixes applied, OR a clear statement that no issues were found?","5. Are all buttons/clickable elements visible and properly displayed in the screenshots (not cut off or overlapping)?"]},{"category":"Reject if","points":["- Only 1-2 screenshots provided (must be 3+ different screen sizes)","- Screenshots are identical or show the same screen size with minor variations","- Screenshots are clearly from desktop view only (not actual mobile/tablet views)","- No device names or dimensions provided - you can't tell what sizes were tested","- Document is just screenshots with no written explanation of issues/fixes or \"no issues\" statement","- Screenshots show a completely broken page that clearly wasn't tested or fixed","- The submission is a screenshot of a mobile testing tool without showing actual results"]}]$tj$::jsonb,
   'product-foundation', 'urgent', 1, 12,
   320, 256, true, 'team', true,
   false, 7, false, 31,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-27', $tj$Drive Visitors to Your Product From Social Profiles$tj$, $tj$Link your social profiles to direct people to your product$tj$,
   $tj$# Drive Visitors to Your Product From Social Profiles

## Task Description
Add a direct link to your product on at least 3 of your social media profiles to drive traffic from your audience.

## Requirements
- Must link to your actual product (landing page, app, or website) on at least 3 different social media platforms
- Links must be placed in profile bio/about sections (not just in posts)
- Accepted platforms: Twitter/X, LinkedIn, Instagram, Facebook, TikTok, YouTube
- Link must be live and clickable at time of submission
- Links in comments or temporary posts do NOT count

## Evidence Required
- Submit a document (PDF, Google Doc, or Notion page) containing screenshots of all 3+ profile bios showing the product link clearly visible
- Each screenshot must show the platform name/logo and your profile username$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document contain screenshots from at least 3 different social media platforms?** (Must be from: Twitter/X, LinkedIn, Instagram, Facebook, TikTok, or YouTube)
2. **Is the product link visible in the bio/about section of each profile screenshot?** (Check the profile header area, not posts or comments)
3. **Can you see the platform name/logo AND the user's profile name/username in each screenshot?** (This proves it's their actual profile)
4. **Do all 3+ screenshots show the SAME product link or domain?** (e.g., all linking to "myproduct.com" or the same landing page)
5. **Are the links clickable/properly formatted?** (Look for "http://", "https://", or clearly visible hyperlinked text - not just plain text that says "mysite.com")

**Reject if:**

- Screenshots show links only in posts, comments, or stories (must be in permanent bio/about section)
- Fewer than 3 different social media platforms are shown
- Screenshots are missing platform logos/names or usernames (can't verify it's their profile)
- Links point to different products/websites across profiles (suspicious - likely stock images)
- Screenshots appear to be from someone else's profile or are obviously fake/edited
- Document is empty, corrupted, or link doesn't work$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document contain screenshots from at least 3 different social media platforms?** (Must be from: Twitter/X, LinkedIn, Instagram, Facebook, TikTok, or YouTube)","2. **Is the product link visible in the bio/about section of each profile screenshot?** (Check the profile header area, not posts or comments)","3. **Can you see the platform name/logo AND the user's profile name/username in each screenshot?** (This proves it's their actual profile)","4. **Do all 3+ screenshots show the SAME product link or domain?** (e.g., all linking to \"myproduct.com\" or the same landing page)","5. **Are the links clickable/properly formatted?** (Look for \"http://\", \"https://\", or clearly visible hyperlinked text - not just plain text that says \"mysite.com\")"]},{"category":"Reject if","points":["- Screenshots show links only in posts, comments, or stories (must be in permanent bio/about section)","- Fewer than 3 different social media platforms are shown","- Screenshots are missing platform logos/names or usernames (can't verify it's their profile)","- Links point to different products/websites across profiles (suspicious - likely stock images)","- Screenshots appear to be from someone else's profile or are obviously fake/edited","- Document is empty, corrupted, or link doesn't work"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 6,
   210, 168, true, 'team', true,
   false, 7, false, 32,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-06', $tj$Establish Weekly Credibility Proof$tj$, $tj$Share a public update this week that shows real progress your startup made.$tj$,
   $tj$# Establish Weekly Credibility Proof

## Task Description
Post one customer win or progress update publicly on social media this week and get measurable engagement. This can be a customer win, a new metric, a feature you shipped, or any measurable step forward.

## Requirements
- Must be posted on LinkedIn, Twitter/X, or a public blog
- Must contain specific metrics, results, or customer feedback (not vague claims)
- Must be posted within the last 7 days from submission date
- Must receive at least 10 genuine engagements (likes, comments, shares, or retweets)
- Self-likes, bot interactions, and engagement pods do NOT count

## Evidence Required
- Public URL to the post showing the content and engagement metrics
- Screenshot showing the post date and current engagement count$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the post public and recent?** Click the provided URL - does it open without requiring login? Is the post date within the last 7 days from today?

2. **Does it contain specific credibility proof?** Does the post include at least ONE of: customer testimonial/quote, specific metrics (numbers, percentages, growth stats), or concrete results achieved?

3. **Is it on an approved platform?** Is the post on LinkedIn, Twitter/X, or a public blog (not Facebook, Instagram, or private communities)?

4. **Does it have 10+ genuine engagements?** Check the post yourself - are there at least 10 total likes/reactions, comments, shares, or retweets combined? Do the engaging accounts look like real people (profile pictures, post history)?

5. **Is it about their business/product?** Does the post clearly relate to the student's startup, product, or customer (not personal life, reposted content, or someone else's win)?

**Reject if:**

- Post is older than 7 days from submission date
- Post is private, deleted, or requires login to view
- Contains only vague claims without specific numbers, quotes, or results (e.g., "Great progress this week!" or "Customers love us!")
- Has fewer than 10 engagements OR engagements look fake (accounts with no profiles, same people commenting repeatedly, generic "Great!" comments)
- Post is not about the student's own startup/customer progress (shared articles, motivational quotes, personal updates don't count)
- Student has tagged/asked friends to engage in comments ("Help me out guys!" or visible engagement pod coordination)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the post public and recent?** Click the provided URL - does it open without requiring login? Is the post date within the last 7 days from today?","2. **Does it contain specific credibility proof?** Does the post include at least ONE of: customer testimonial/quote, specific metrics (numbers, percentages, growth stats), or concrete results achieved?","3. **Is it on an approved platform?** Is the post on LinkedIn, Twitter/X, or a public blog (not Facebook, Instagram, or private communities)?","4. **Does it have 10+ genuine engagements?** Check the post yourself - are there at least 10 total likes/reactions, comments, shares, or retweets combined? Do the engaging accounts look like real people (profile pictures, post history)?","5. **Is it about their business/product?** Does the post clearly relate to the student's startup, product, or customer (not personal life, reposted content, or someone else's win)?"]},{"category":"Reject if","points":["- Post is older than 7 days from submission date","- Post is private, deleted, or requires login to view","- Contains only vague claims without specific numbers, quotes, or results (e.g., \"Great progress this week!\" or \"Customers love us!\")","- Has fewer than 10 engagements OR engagements look fake (accounts with no profiles, same people commenting repeatedly, generic \"Great!\" comments)","- Post is not about the student's own startup/customer progress (shared articles, motivational quotes, personal updates don't count)","- Student has tagged/asked friends to engage in comments (\"Help me out guys!\" or visible engagement pod coordination)"]}]$tj$::jsonb,
   'repeatable-tasks', 'high', 1, 2,
   170, 136, true, 'team', true,
   true, 7, false, 33,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-28', $tj$Create Mini-Campaign with Clear Sign-up CTA$tj$, $tj$Run a focused campaign push to convert interest into pilot sign-ups$tj$,
   $tj$# Create Mini-Campaign with Clear Sign-up CTA

## Task Description
Launch a targeted marketing campaign that drives potential customers to sign up for your pilot program.

## Requirements
- Campaign must run for at least 3 consecutive days
- Must include a clear, visible call-to-action (CTA) button or link directing to a sign-up form
- Must result in at least 5 completed pilot program sign-ups
- Sign-ups must include minimum contact information (name + email or phone)
- Social media posts, personal requests to friends/family without public campaign material, or sign-ups without working CTA link do NOT count

## Evidence Required
- Link to document showing campaign materials (landing page, ads, emails, or posts) with visible CTA
- Screenshot or data export showing at least 5 sign-ups with timestamps during campaign period
- URL or screenshot of the actual sign-up form used in the campaign$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Campaign materials present?** - Does the document show campaign content (landing page, ads, emails, or posts) that clearly promotes a pilot program?

2. **Clear CTA visible?** - Is there a visible call-to-action button or link in the campaign materials that directs people to sign up? (Look for "Sign Up", "Join Pilot", "Register Now", or similar)

3. **Sign-up form shown?** - Can you see the actual sign-up form (via URL or screenshot) that collects at least name + email OR name + phone?

4. **5+ sign-ups with timestamps?** - Does the evidence show at least 5 completed sign-ups with dates/times that span at least 3 consecutive days?

5. **Campaign ran 3+ days?** - Based on the timestamps of sign-ups or campaign launch date, did the campaign run for at least 3 consecutive days?

**Reject if:**

- Only social media posts shown without a linked sign-up form or landing page
- Sign-ups are just a list of names without timestamps or proof they came from the campaign
- Campaign materials don't include any CTA button/link to sign up
- Fewer than 5 sign-ups shown, or sign-ups don't include both name and contact info (email/phone)
- Evidence suggests sign-ups are just friends/family added to a list (not actual form submissions from a campaign)
- The sign-up form link is broken or not provided for verification
- Timestamps show all sign-ups happened on the same day (doesn't meet 3-day requirement)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Campaign materials present?** - Does the document show campaign content (landing page, ads, emails, or posts) that clearly promotes a pilot program?","2. **Clear CTA visible?** - Is there a visible call-to-action button or link in the campaign materials that directs people to sign up? (Look for \"Sign Up\", \"Join Pilot\", \"Register Now\", or similar)","3. **Sign-up form shown?** - Can you see the actual sign-up form (via URL or screenshot) that collects at least name + email OR name + phone?","4. **5+ sign-ups with timestamps?** - Does the evidence show at least 5 completed sign-ups with dates/times that span at least 3 consecutive days?","5. **Campaign ran 3+ days?** - Based on the timestamps of sign-ups or campaign launch date, did the campaign run for at least 3 consecutive days?"]},{"category":"Reject if","points":["- Only social media posts shown without a linked sign-up form or landing page","- Sign-ups are just a list of names without timestamps or proof they came from the campaign","- Campaign materials don't include any CTA button/link to sign up","- Fewer than 5 sign-ups shown, or sign-ups don't include both name and contact info (email/phone)","- Evidence suggests sign-ups are just friends/family added to a list (not actual form submissions from a campaign)","- The sign-up form link is broken or not provided for verification","- Timestamps show all sign-ups happened on the same day (doesn't meet 3-day requirement)"]}]$tj$::jsonb,
   'customer-acquisition', 'low', 1, 8,
   130, 104, true, 'team', true,
   false, 7, false, 34,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-29', $tj$Run a Paid Ads Validation Campaign$tj$, $tj$Spend a small ad budget to test whether strangers click and sign up, measured against a target set in advance.$tj$,
   $tj$# Run a Paid Ads Validation Campaign

## Task Description
Run a small paid ad campaign (Meta, Google, LinkedIn, TikTok or similar) that sends traffic to your landing or waitlist page. Before you launch, decide what result counts as success. When the campaign ends, compare the real numbers with that target and decide your next step.

## Requirements
- Write down your success benchmarks BEFORE launch (e.g. CTR at least 1%, cost per sign-up at most 5 EUR, landing page conversion at least 10%)
- Spend at least 20 EUR in total (you decide the maximum)
- The campaign must run for at least 3 consecutive days
- Ads must target your defined customer persona, not your friends or existing followers
- Ads must lead to a live landing or waitlist page with a clear call-to-action and working sign-up tracking
- Boosting a post only to your existing followers does NOT count

## Evidence Required
- Benchmarks document dated before the campaign started
- Screenshots from the ads manager showing spend, impressions, clicks, CTR, cost per result and campaign dates
- Landing page analytics showing visits and sign-ups in the same period
- A short results summary: benchmark vs. actual result, and your decision (continue / adjust / pivot)
- Document URL uploaded with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Were benchmarks set before launch?** Is there a dated document with target numbers (CTR, cost per sign-up, conversion rate) created before the campaign start date?
2. **Did the campaign really run?** Do the ads manager screenshots show real spend (at least 20 EUR), impressions, clicks and dates covering at least 3 consecutive days?
3. **Was it targeted at the customer persona?** Do the targeting settings or the ad copy match the team's defined customer, rather than friends or existing followers?
4. **Do the ads lead to a real page?** Is there a live landing/waitlist page with a clear CTA, and analytics showing visits and sign-ups in the campaign period?
5. **Is there an honest conclusion?** Does the summary compare benchmark vs. actual results and state a clear decision (continue / adjust / pivot)?

**Reject if:**

- No benchmarks, or benchmarks were clearly written after the results were known
- Ads manager screenshots are missing, show less than 20 EUR spend, or cover fewer than 3 days
- It is only a boosted post shown to existing followers
- No landing page analytics or sign-up data is provided
- The summary is missing or does not compare results with the benchmark
- Screenshots look edited or fabricated, or the URL is broken$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Were benchmarks set before launch?** Is there a dated document with target numbers (CTR, cost per sign-up, conversion rate) created before the campaign start date?","2. **Did the campaign really run?** Do the ads manager screenshots show real spend (at least 20 EUR), impressions, clicks and dates covering at least 3 consecutive days?","3. **Was it targeted at the customer persona?** Do the targeting settings or the ad copy match the team's defined customer, rather than friends or existing followers?","4. **Do the ads lead to a real page?** Is there a live landing/waitlist page with a clear CTA, and analytics showing visits and sign-ups in the campaign period?","5. **Is there an honest conclusion?** Does the summary compare benchmark vs. actual results and state a clear decision (continue / adjust / pivot)?"]},{"category":"Reject if","points":["- No benchmarks, or benchmarks were clearly written after the results were known","- Ads manager screenshots are missing, show less than 20 EUR spend, or cover fewer than 3 days","- It is only a boosted post shown to existing followers","- No landing page analytics or sign-up data is provided","- The summary is missing or does not compare results with the benchmark","- Screenshots look edited or fabricated, or the URL is broken"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 12,
   270, 216, true, 'team', true,
   false, 7, false, 35,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-30', $tj$Get a Signed Letter of Intent from a B2B Client$tj$, $tj$For B2B businesses. Get a real business to sign a letter saying it intends to buy or pilot your product.$tj$,
   $tj$# Get a Signed Letter of Intent from a B2B Client

## Task Description
Find a business that has the problem you are solving, run a discovery conversation with them, and ask them to sign a short letter of intent (LOI) stating that they intend to buy, pilot or partner with you once the product is ready. An LOI is not a contract, but a signature from a real decision-maker is strong proof of B2B demand.

## Requirements
- The LOI must come from a real, registered business (not your own company or a friend's side project)
- Must be signed by someone with authority to buy (owner, manager, department head or procurement)
- Must state: the problem it addresses, what the company intends to do (buy / pilot / partner) and the expected timeline
- Should include an indicative price, volume or budget if possible
- Must follow at least one discovery conversation or meeting with the company
- Verbal promises, "sounds interesting" emails, LinkedIn likes or letters from friends'/family businesses do NOT count

## Evidence Required
- The signed LOI (scanned, PDF or e-signed) showing company name, signer name, role and date
- A short note (3-5 sentences): who the company is, how you found them and what convinced them to sign
- Document URL uploaded with both items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there a signed LOI?** Check for a document with a visible signature (handwritten, scanned or e-signature) and a date.
2. **Is it a real business?** Is the company name clearly stated and does it look like a real, operating business (website, registration, professional email domain)?
3. **Is the signer a decision-maker?** Does the signer's role suggest they can approve a purchase or pilot (owner, CEO, manager, head of department, procurement)?
4. **Does it state intent?** Does the letter say what the company intends to do (buy, pilot or partner), for which problem, and roughly when?
5. **Is the context explained?** Does the team's note explain who the company is and how the LOI was obtained after a discovery conversation?

**Reject if:**

- No signature or no date on the letter
- The signer is the team itself, a team member's own company, or clearly a friend/family business
- The document is only an email saying "interested" or "sounds good" with no stated intent
- The letter does not name the product/problem or what the company intends to do
- The note explaining how the LOI was obtained is missing
- The document looks edited or fabricated, or the URL is broken$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there a signed LOI?** Check for a document with a visible signature (handwritten, scanned or e-signature) and a date.","2. **Is it a real business?** Is the company name clearly stated and does it look like a real, operating business (website, registration, professional email domain)?","3. **Is the signer a decision-maker?** Does the signer's role suggest they can approve a purchase or pilot (owner, CEO, manager, head of department, procurement)?","4. **Does it state intent?** Does the letter say what the company intends to do (buy, pilot or partner), for which problem, and roughly when?","5. **Is the context explained?** Does the team's note explain who the company is and how the LOI was obtained after a discovery conversation?"]},{"category":"Reject if","points":["- No signature or no date on the letter","- The signer is the team itself, a team member's own company, or clearly a friend/family business","- The document is only an email saying \"interested\" or \"sounds good\" with no stated intent","- The letter does not name the product/problem or what the company intends to do","- The note explaining how the LOI was obtained is missing","- The document looks edited or fabricated, or the URL is broken"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 10,
   250, 200, true, 'team', true,
   false, 7, false, 36,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-31', $tj$Get One Pre-Paid Customer Commitment$tj$, $tj$Secure your first paying customer before you write any code.$tj$,
   $tj$# Get One Pre-Paid Customer Commitment

## Task Description
Secure a customer who pays you money upfront before you build your product.

## Requirements
- Must receive actual payment (minimum $1 USD or equivalent)
- Payment must be received before writing any product code
- Customer must understand they are pre-paying for a product that doesn't exist yet
- Friends and family DO NOT count as valid customers
- Payment must be for your actual product/service, not a donation or loan

## Evidence Required
- Screenshot or receipt showing payment received with date and amount
- Written statement from customer (email, message, or signed document) confirming what they paid for
- Document URL uploaded showing both pieces of evidence above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there proof of actual payment?** Check for a screenshot, receipt, or bank statement showing money received (minimum $1 USD) with a visible date and amount.
2. **Was payment received BEFORE building?** Does the date on the payment receipt predate any product development? (Reject if there's evidence the product already exists)
3. **Does the customer know they're pre-paying?** Is there written communication (email, message, or agreement) where the customer acknowledges they're paying upfront for a product that will be built?
4. **Is this a real customer?** Check the evidence - does the communication or payment suggest this is someone outside friends/family? (Look for formal business tone, discovery conversation, or arm's-length transaction)
5. **Is payment for the actual product?** Does the evidence clearly show payment is for the student's product/service (not labeled as a gift, loan, donation, or investment)?

**Reject if:**

- No payment proof shown, or amount is $0
- Evidence shows the product already exists (screenshots of working app, website already live, etc.)
- Customer is obviously a friend/family member (casual tone like "here's money to support you bro", payment from someone with same last name, mentions of personal relationship)
- Payment is labeled as donation, gift, loan, investment, or "to help you out"
- Only one piece of evidence provided (need BOTH payment proof AND customer statement)
- Screenshots are clearly edited or fabricated (mismatched fonts, incorrect date formats, obviously photoshopped)
- Document URL is broken or doesn't contain the required evidence$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there proof of actual payment?** Check for a screenshot, receipt, or bank statement showing money received (minimum $1 USD) with a visible date and amount.","2. **Was payment received BEFORE building?** Does the date on the payment receipt predate any product development? (Reject if there's evidence the product already exists)","3. **Does the customer know they're pre-paying?** Is there written communication (email, message, or agreement) where the customer acknowledges they're paying upfront for a product that will be built?","4. **Is this a real customer?** Check the evidence - does the communication or payment suggest this is someone outside friends/family? (Look for formal business tone, discovery conversation, or arm's-length transaction)","5. **Is payment for the actual product?** Does the evidence clearly show payment is for the student's product/service (not labeled as a gift, loan, donation, or investment)?"]},{"category":"Reject if","points":["- No payment proof shown, or amount is $0","- Evidence shows the product already exists (screenshots of working app, website already live, etc.)","- Customer is obviously a friend/family member (casual tone like \"here's money to support you bro\", payment from someone with same last name, mentions of personal relationship)","- Payment is labeled as donation, gift, loan, investment, or \"to help you out\"","- Only one piece of evidence provided (need BOTH payment proof AND customer statement)","- Screenshots are clearly edited or fabricated (mismatched fonts, incorrect date formats, obviously photoshopped)","- Document URL is broken or doesn't contain the required evidence"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 40,
   550, 440, true, 'team', true,
   false, 7, false, 37,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-32', $tj$Showcase Team Member Strengths$tj$, $tj$Identify each team member's key strength and create a jury-ready slide$tj$,
   $tj$# Showcase Team Member Strengths

## Task Description
Create a single slide that identifies one specific strength for each team member with evidence of how that strength benefits the startup.

## Requirements
- Must include ALL team members (minimum 2, maximum 4)
- Each team member must have exactly ONE clearly defined strength (e.g., "Technical Architecture", "User Research", "Sales", not vague terms like "leadership" or "hardworking")
- Each strength must include one concrete example or metric (e.g., "Built API handling 10K requests/day" or "Closed 5 enterprise deals")
- Slide must be presentation-ready (readable text, professional format)

## Evidence Required
- URL to slide (Google Slides, PDF, PNG, or similar viewable format)
- Slide must be publicly accessible or have view permissions enabled$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you open the link?** Does the URL work and show a viewable slide (Google Slides, PDF, image, etc.) without requiring login or special permissions?

2. **Are ALL team members included?** Count the team members listed - are there at least 2 or more people shown?

3. **Does each person have exactly ONE specific strength?** Check that each team member has one clear, job-related strength (like "Backend Development", "Customer Success", "Financial Modeling") - NOT generic traits like "passionate", "hardworking", "team player", or "leadership"

4. **Is there concrete evidence for each strength?** Verify that each person's strength includes at least one specific example, number, or outcome (e.g., "Reduced load time by 40%", "Managed $50K budget", "Interviewed 20 users")

5. **Is the slide presentation-ready?** Can you read all text clearly? Does it look professional enough to show investors or a jury?

**Reject if:**

- Link doesn't work or requires login/access request
- Fewer than 2 team members
- Any team member has generic personality traits without evidence ("enthusiastic", "great communicator", "motivated")
- Any team member is missing a concrete example, metric, or specific outcome for their strength
- Multiple team members listed with the same strength (suggests copy-paste or lack of thought)
- Slide is illegible, unprofessional (memes, joke content), or appears to be a rough draft with placeholder text$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you open the link?** Does the URL work and show a viewable slide (Google Slides, PDF, image, etc.) without requiring login or special permissions?","2. **Are ALL team members included?** Count the team members listed - are there at least 2 or more people shown?","3. **Does each person have exactly ONE specific strength?** Check that each team member has one clear, job-related strength (like \"Backend Development\", \"Customer Success\", \"Financial Modeling\") - NOT generic traits like \"passionate\", \"hardworking\", \"team player\", or \"leadership\"","4. **Is there concrete evidence for each strength?** Verify that each person's strength includes at least one specific example, number, or outcome (e.g., \"Reduced load time by 40%\", \"Managed $50K budget\", \"Interviewed 20 users\")","5. **Is the slide presentation-ready?** Can you read all text clearly? Does it look professional enough to show investors or a jury?"]},{"category":"Reject if","points":["- Link doesn't work or requires login/access request","- Fewer than 2 team members","- Any team member has generic personality traits without evidence (\"enthusiastic\", \"great communicator\", \"motivated\")","- Any team member is missing a concrete example, metric, or specific outcome for their strength","- Multiple team members listed with the same strength (suggests copy-paste or lack of thought)","- Slide is illegible, unprofessional (memes, joke content), or appears to be a rough draft with placeholder text"]}]$tj$::jsonb,
   'pitch', 'high', 1, 3,
   180, 144, true, 'team', true,
   false, 7, false, 38,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-33', $tj$Increase Team's Public Speaking Competence$tj$, $tj$Practice presenting to real audiences and document what works$tj$,
   $tj$# Increase Team's Public Speaking Competence

## Task Description
Everyone in the team needs to have at least one well documented public speaking experience. It doesn't have to be related to startups

## Requirements
- audience of 10+ people that you are not familiar with
- StartSchool presentations only count if the audience is 25+ people
- solo speech, presentation, or a poetry reading
- must last 3+ minutes
- singing does not count
- experiences older than a month from when you register for this task do not count

## Evidence Required
- Document containing date, location, and audience size for presentation
- Photo evidence
- Any feedback received from the audience
- Description of the 2+ specific changes each team member will make next time they present to the public$tj$,
   $tj$## Review Instructions

**Event Criteria:**
- Was the audience 10+ people (25+ for StartSchool presentations)?
- Were the audience members unfamiliar to the speaker (or 25+ people for StartSchool presentations)?
- Was it a solo presentation (not group)?
- Was the format suitable to the task description?
- Did it last 3+ minutes?

**Required Documentation:**
- Are date, location, and audience size documented?
- Is there a photo of the speaker presenting?
- Is any audience feedback included?
- Are there 2+ specific, actionable improvements listed?

## Review Process

**PASS if:**
- All questions above = YES

**REQUEST REVISION if any:**
- Are any questions above = NO?
- Are the improvements vague rather than specific?
- Does the photo fail to show the presentation?

**Key Red Flags:**
- Presenting to familiar audiences (coworkers, classmates)
- Generic improvement statements without concrete actions
- Missing photo evidence
- Singing performances

**Note for reviewers:**
- When requesting revisions, specify exactly what's missing or needs clarification.$tj$,
   $tj$[{"category":"Event Criteria","points":["- Was the audience 10+ people (25+ for StartSchool presentations)?","- Were the audience members unfamiliar to the speaker (or 25+ people for StartSchool presentations)?","- Was it a solo presentation (not group)?","- Was the format suitable to the task description?","- Did it last 3+ minutes?"]},{"category":"Required Documentation","points":["- Are date, location, and audience size documented?","- Is there a photo of the speaker presenting?","- Is any audience feedback included?","- Are there 2+ specific, actionable improvements listed?"]},{"category":"PASS if","points":["- All questions above = YES"]},{"category":"REQUEST REVISION if any","points":["- Are any questions above = NO?","- Are the improvements vague rather than specific?","- Does the photo fail to show the presentation?"]},{"category":"Key Red Flags","points":["- Presenting to familiar audiences (coworkers, classmates)","- Generic improvement statements without concrete actions","- Missing photo evidence","- Singing performances"]},{"category":"Note for reviewers","points":["- When requesting revisions, specify exactly what's missing or needs clarification."]}]$tj$::jsonb,
   'pitch', 'medium', 1, 6,
   160, 128, true, 'team', true,
   false, 7, false, 39,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-34', $tj$Record 3 Pitches, Review, and Reflect$tj$, $tj$Record yourself pitching your business idea three times and review with your team$tj$,
   $tj$# Record 3 Pitches, Review, and Reflect

## Task Description
Record yourself delivering your business pitch three separate times. Try to slightly adjust your delivery each time. Watch the recordings with your team and have a joined reflection in quick retrospective format.

## Requirements
- Videos must show you speaking on camera (audio-only recordings do NOT count)
- All 3 pitches must present the same business idea but cannot be identical word-for-word
- Use a visual board for a quick retrospective
- Identify at least 2 specific improvements you made between versions and 1 area that still needs work

## Evidence Required
  - Links to all 3 pitch video recordings, board used for quick retrospective, 2 specific improvements you made and 1 you need to work on$tj$,
   $tj$## Review Instructions

**Recording Criteria:**

- Are there 3 separate video recordings?
- Is the speaker visible on camera in all 3 videos?
- Do all 3 pitches present the same business idea?
- Are the 3 pitches NOT word-for-word identical?

**Team Review:**

- Was a visual board used for the retrospective?
- Did the team conduct the retrospective together?

**Reflection Quality:**

- Are there 2+ specific improvements identified between versions?
- Is there 1+ area for future work identified?
- Are the improvements concrete and observable (not vague)?

## Review Process

**PASS if:**
- All questions above = YES

**REQUEST REVISION if any:**

- Are any questions above = NO?
- Are videos audio-only without showing the speaker?
- Are the improvements too generic (e.g., "be better")?
- Is the retrospective board missing or incomplete?$tj$,
   $tj$[{"category":"Recording Criteria","points":["- Are there 3 separate video recordings?","- Is the speaker visible on camera in all 3 videos?","- Do all 3 pitches present the same business idea?","- Are the 3 pitches NOT word-for-word identical?"]},{"category":"Team Review","points":["- Was a visual board used for the retrospective?","- Did the team conduct the retrospective together?"]},{"category":"Reflection Quality","points":["- Are there 2+ specific improvements identified between versions?","- Is there 1+ area for future work identified?","- Are the improvements concrete and observable (not vague)?"]},{"category":"PASS if","points":["- All questions above = YES"]},{"category":"REQUEST REVISION if any","points":["- Are any questions above = NO?","- Are videos audio-only without showing the speaker?","- Are the improvements too generic (e.g., \"be better\")?","- Is the retrospective board missing or incomplete?"]}]$tj$::jsonb,
   'pitch', 'medium', 1, 2,
   120, 96, true, 'team', true,
   false, 7, false, 40,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-35', $tj$Pitch feedback with a different team$tj$, $tj$Gather pitch feedback from another team and update your deck$tj$,
   $tj$# Pitch feedback with a different team

## Task Description
Present your pitch deck to another startup team, gather their feedback, and make at least 3 meaningful improvements to your deck based on their input.

## Requirements
- Must present to a team from a different startup (not your own team members)
- Must collect written feedback covering at least 3 specific aspects of your pitch (e.g., clarity, structure, value proposition, visuals)
- Must update your deck with at least 3 changes directly addressing the feedback received
- Feedback from friends or family does NOT count - must be from another team in the program

## Evidence Required
- Updated pitch deck URL showing revision history or timestamp after feedback session
- Written feedback document from the other team (screenshot, email, or shared doc)
- Brief summary (3-5 sentences) explaining what feedback you received and what changes you made$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there a pitch deck link with visible revision history or a recent timestamp?** (The deck should show it was updated after receiving feedback, not an old version)

2. **Is there written feedback from another startup team covering at least 3 specific aspects?** (Look for comments on things like clarity, structure, value proposition, visuals, messaging - not just "looks good!")

3. **Does the feedback clearly come from another startup team (not friends, family, or their own teammates)?** (Should reference another team name, startup, or be from a recognizable program participant)

4. **Is there a summary explaining what feedback was received and what changes were made?** (Should be 3-5 sentences connecting the feedback to actual deck updates)

5. **Can you identify at least 3 specific changes made to the deck based on the feedback?** (The summary should make it clear what was changed - e.g., "restructured slide 3," "simplified value prop," "added competitor comparison")

**Reject if:**

- The pitch deck has no revision history/timestamp, or the timestamp is before the supposed feedback session
- Feedback is generic praise with no specific suggestions ("Great job!" "Looks awesome!" doesn't count)
- Feedback obviously comes from friends, family, or their own team members (not another startup team)
- No summary provided, or summary doesn't explain the connection between feedback and changes
- The student submitted a feedback form they created themselves and filled out
- Evidence appears fabricated (same writing style in feedback and summary, suspicious timing, etc.)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there a pitch deck link with visible revision history or a recent timestamp?** (The deck should show it was updated after receiving feedback, not an old version)","2. **Is there written feedback from another startup team covering at least 3 specific aspects?** (Look for comments on things like clarity, structure, value proposition, visuals, messaging - not just \"looks good!\")","3. **Does the feedback clearly come from another startup team (not friends, family, or their own teammates)?** (Should reference another team name, startup, or be from a recognizable program participant)","4. **Is there a summary explaining what feedback was received and what changes were made?** (Should be 3-5 sentences connecting the feedback to actual deck updates)","5. **Can you identify at least 3 specific changes made to the deck based on the feedback?** (The summary should make it clear what was changed - e.g., \"restructured slide 3,\" \"simplified value prop,\" \"added competitor comparison\")"]},{"category":"Reject if","points":["- The pitch deck has no revision history/timestamp, or the timestamp is before the supposed feedback session","- Feedback is generic praise with no specific suggestions (\"Great job!\" \"Looks awesome!\" doesn't count)","- Feedback obviously comes from friends, family, or their own team members (not another startup team)","- No summary provided, or summary doesn't explain the connection between feedback and changes","- The student submitted a feedback form they created themselves and filled out","- Evidence appears fabricated (same writing style in feedback and summary, suspicious timing, etc.)"]}]$tj$::jsonb,
   'pitch', 'low', 1, 3,
   80, 64, true, 'team', true,
   false, 7, false, 41,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-36', $tj$Pitch event reflection$tj$, $tj$Document your pitch event, results achieved, and what you learned.$tj$,
   $tj$# Pitch event reflection

## Task Description
Document your pitch event experience, the results you achieved, and the key insights you gained from the process.

## Requirements
- Must include details of at least one pitch event (date, audience type, and format)
- Must report specific, measurable results (e.g., number of attendees, feedback score, questions received, connections made)
- Must list at least 3 concrete learnings with specific examples from your experience
- Must be at least 300 words total
- Self-reflection without event details does NOT count

## Evidence Required
- URL containing your pitch documentation
- Document must be publicly accessible or have view permissions enabled$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** Open the provided URL - does it load without requiring special permissions or login?

2. **Does it document a real pitch event?** Look for specific event details: Is there a date (or timeframe like "March 2024"), audience type (e.g., "investors," "customers," "competition judges"), and format (e.g., "5-minute presentation," "demo day," "elevator pitch")?

3. **Are there measurable results?** Does the document include at least 2 specific numbers or outcomes? (Examples: "15 attendees," "scored 7/10," "received 8 questions," "gained 3 investor contacts," "advanced to round 2")

4. **Are there 3+ concrete learnings with examples?** Count the learnings - are there at least 3, and does each one reference something specific from their pitch experience? (Not generic advice like "practice is important" but specific like "I learned to simplify my revenue model after 4 people asked the same clarification question")

5. **Is it substantial enough?** Skim the full document - does it appear to be at least 300 words? (Roughly 2-3 scrolls on mobile or 1 full page of text)

**Reject if:**

- The document link is inaccessible, requires login, or asks for permission
- No specific pitch event is described (just generic reflection or preparation notes)
- Contains only vague results like "it went well" or "people liked it" without any numbers or specific outcomes
- Learnings are generic startup advice copied from the internet rather than personal reflections from their actual pitch
- Document is clearly under 300 words or is just bullet points with no substance$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** Open the provided URL - does it load without requiring special permissions or login?","2. **Does it document a real pitch event?** Look for specific event details: Is there a date (or timeframe like \"March 2024\"), audience type (e.g., \"investors,\" \"customers,\" \"competition judges\"), and format (e.g., \"5-minute presentation,\" \"demo day,\" \"elevator pitch\")?","3. **Are there measurable results?** Does the document include at least 2 specific numbers or outcomes? (Examples: \"15 attendees,\" \"scored 7/10,\" \"received 8 questions,\" \"gained 3 investor contacts,\" \"advanced to round 2\")","4. **Are there 3+ concrete learnings with examples?** Count the learnings - are there at least 3, and does each one reference something specific from their pitch experience? (Not generic advice like \"practice is important\" but specific like \"I learned to simplify my revenue model after 4 people asked the same clarification question\")","5. **Is it substantial enough?** Skim the full document - does it appear to be at least 300 words? (Roughly 2-3 scrolls on mobile or 1 full page of text)"]},{"category":"Reject if","points":["- The document link is inaccessible, requires login, or asks for permission","- No specific pitch event is described (just generic reflection or preparation notes)","- Contains only vague results like \"it went well\" or \"people liked it\" without any numbers or specific outcomes","- Learnings are generic startup advice copied from the internet rather than personal reflections from their actual pitch","- Document is clearly under 300 words or is just bullet points with no substance"]}]$tj$::jsonb,
   'pitch', 'medium', 1, 1,
   110, 88, true, 'team', true,
   false, 7, false, 42,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-37', $tj$Convert a B2B Lead Into a Paying Customer$tj$, $tj$Use specific numbers in your B2B sales pitch to convert at least one prospect into a paying customer this week.$tj$,
   $tj$# Convert a B2B Lead Into a Paying Customer

## Task Description
Create and deliver a sales pitch that uses specific numbers to convert at least one lead into a paying customer this week.

## Requirements
- Must pitch to at least 3 different leads with number-driven messaging (metrics, percentages, ROI, timelines, etc.)
- Friends and family do NOT count as valid leads

## Evidence Required
- Document containing names/companies of leads that you pitched to, link to the sales pitch, dates of conversations, and the outcome of those meetings$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Did the student pitch to at least 3 different prospects?** Check the document for 3 distinct names/companies with corresponding pitch details.

2. **Does each pitch include specific numbers?** Look for metrics, percentages, dollar amounts, ROI figures, or timelines in the pitch descriptions (e.g., "50% savings", "$500/month", "3-week delivery").

3. **Is there proof of at least 1 paying customer?** The document must include a screenshot of payment confirmation, a signed contract/agreement, or an email confirming purchase/payment.

4. **Were all pitches completed within 7 days?** Check that the dates listed show all activities happened within a 7-day timeframe from the earliest date mentioned.

5. **Are the prospects legitimate business contacts?** The prospects should appear to be real business opportunities (not obviously friends/family based on names, context, or casual language).

**Reject if:**

- Only 1-2 prospects are listed (requirement is minimum 3)
- The "proof of payment" is just a verbal promise, "they said yes", or mentions a free trial instead of actual payment/signed contract
- Dates span more than 7 days OR no dates are provided
- Pitches don't mention any specific numbers (vague statements like "great results" or "fast delivery" don't count)
- Prospects are obviously friends/family (e.g., "my cousin Sarah", "Mom's company", overly casual relationship described)
- Document is missing entirely or the link doesn't work
- The conversion is described as "interested", "thinking about it", or "maybe later" instead of confirmed payment$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Did the student pitch to at least 3 different prospects?** Check the document for 3 distinct names/companies with corresponding pitch details.","2. **Does each pitch include specific numbers?** Look for metrics, percentages, dollar amounts, ROI figures, or timelines in the pitch descriptions (e.g., \"50% savings\", \"$500/month\", \"3-week delivery\").","3. **Is there proof of at least 1 paying customer?** The document must include a screenshot of payment confirmation, a signed contract/agreement, or an email confirming purchase/payment.","4. **Were all pitches completed within 7 days?** Check that the dates listed show all activities happened within a 7-day timeframe from the earliest date mentioned.","5. **Are the prospects legitimate business contacts?** The prospects should appear to be real business opportunities (not obviously friends/family based on names, context, or casual language)."]},{"category":"Reject if","points":["- Only 1-2 prospects are listed (requirement is minimum 3)","- The \"proof of payment\" is just a verbal promise, \"they said yes\", or mentions a free trial instead of actual payment/signed contract","- Dates span more than 7 days OR no dates are provided","- Pitches don't mention any specific numbers (vague statements like \"great results\" or \"fast delivery\" don't count)","- Prospects are obviously friends/family (e.g., \"my cousin Sarah\", \"Mom's company\", overly casual relationship described)","- Document is missing entirely or the link doesn't work","- The conversion is described as \"interested\", \"thinking about it\", or \"maybe later\" instead of confirmed payment"]}]$tj$::jsonb,
   'pitch', 'high', 1, 12,
   270, 216, true, 'team', true,
   false, 7, false, 43,
   array['stage-1'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-38', $tj$Make Your Go / Pivot / Stop Decision$tj$, $tj$Review your validation evidence as a team and decide whether to continue, pivot or stop.$tj$,
   $tj$# Make Your Go / Pivot / Stop Decision

## Task Description
Put all your validation evidence in one place, compare it with your critical assumptions and make a clear team decision: GO (continue to the next stage), PIVOT (change customer, problem or solution) or STOP (end this idea and start a new one). Stopping based on evidence is a valid and valuable result.

## Requirements
- List all evidence collected so far (interviews, LOIs, pre-sales, traffic or ads data)
- Score each critical assumption: confirmed / rejected / unclear
- Hold a team meeting where all members take part in the decision
- Write one clear decision: GO, PIVOT or STOP
- For GO: name the next stage goal. For PIVOT: describe what changes and what you will test next. For STOP: write the 3 main lessons learned

## Evidence Required
- Decision document with the evidence list, assumption scores, decision and reasoning
- Meeting date and names of team members who took part
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the evidence listed?** Does the document list the actual validation evidence the team collected?
2. **Are assumptions scored?** Is each critical assumption marked confirmed / rejected / unclear?
3. **Is there one clear decision?** Is it clearly GO, PIVOT or STOP?
4. **Does the reasoning follow the evidence?** Does the decision make sense given the scores (e.g. not GO when key assumptions were rejected)?
5. **Did the whole team take part?** Are the meeting date and participants listed?

**Reject if:**

- No evidence list, or the decision is based only on opinions
- No clear decision, or several options left open
- The decision clearly ignores rejected assumptions without explanation
- PIVOT without a description of what changes, or STOP without lessons learned$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the evidence listed?** Does the document list the actual validation evidence the team collected?","2. **Are assumptions scored?** Is each critical assumption marked confirmed / rejected / unclear?","3. **Is there one clear decision?** Is it clearly GO, PIVOT or STOP?","4. **Does the reasoning follow the evidence?** Does the decision make sense given the scores (e.g. not GO when key assumptions were rejected)?","5. **Did the whole team take part?** Are the meeting date and participants listed?"]},{"category":"Reject if","points":["- No evidence list, or the decision is based only on opinions","- No clear decision, or several options left open","- The decision clearly ignores rejected assumptions without explanation","- PIVOT without a description of what changes, or STOP without lessons learned"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 3,
   180, 144, true, 'team', true,
   false, 7, true, 44,
   array['stage-1', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S1-39', $tj$1. Achievement: Problem Validated$tj$, $tj$Prove with outside evidence that the problem is real. Choose at least one of 5 validation paths.$tj$,
   $tj$# 1. Achievement: Problem Validated

## What this achievement proves
People outside your team have shown, through action and not just opinion, that the problem is real and worth solving.

## Requirements
- Mandatory stage tasks completed: Identify Critical Assumptions for Viability (written BEFORE you start validating) and Make Your Go / Pivot / Stop Decision
- Complete at least ONE validation path task: Run 10 ICP Interviews & Write an Insights Summary (A), Get a Signed Letter of Intent from a B2B Client (B), Get One Pre-Paid Customer Commitment (C), Create Waitlist Page to Test Market Demand (D) or Run a Paid Ads Validation Campaign (E). One strong piece of evidence is better than several weak ones:
  - **A) 10 interviews with your ICP:** 5 Mom-Test style interviews with people matching your ideal customer profile
  - **B) Letter of intent:** a signed LOI from a decision-maker at a real business
  - **C) Pre-sale:** real payment or a binding purchase commitment before the product exists
  - **D) Organic traffic:** a live landing or waitlist page with visits and sign-ups from non-paid sources, measured against a target
  - **E) Paid ads:** a paid campaign measured against a benchmark set before launch

## Evidence Required
- Critical assumptions document (dated before validation)
- Proof for the chosen path:
  - A) notes from all 10 interviews and an insights summary
  - B) the signed LOI with company, signer, role and date
  - C) payment receipt or signed commitment
  - D) live URL and analytics showing traffic sources, visits and sign-ups vs. target
  - E) benchmarks, ads manager results and landing page conversions
- A short summary: which assumptions were confirmed or rejected, and your decision (continue / pivot / stop)
- Document URL with all items above$tj$,
   $tj$## Review Instructions (StartSchool)

**What to evaluate:**

1. **Were assumptions written first?** Is there a dated assumptions document created before the validation work?
2. **Is at least one path fully proven?** Does the evidence meet the bar for the chosen path (A-E)?
3. **Is the evidence from outside the team?** Is it from real potential customers, not friends, family or other StartSchool students?
4. **Is there an honest conclusion?** Does the summary say which assumptions held and what the team decides next?

**Reject if:**

- No assumptions document, or it was clearly written after the results
- The chosen path's evidence is incomplete (e.g. 3 interviews instead of 5, unsigned LOI, no payment proof, no analytics)
- Evidence comes from friends, family or the team itself
- The summary is missing or ignores negative results$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Were assumptions written first?** Is there a dated assumptions document created before the validation work?","2. **Is at least one path fully proven?** Does the evidence meet the bar for the chosen path (A-E)?","3. **Is the evidence from outside the team?** Is it from real potential customers, not friends, family or other StartSchool students?","4. **Is there an honest conclusion?** Does the summary say which assumptions held and what the team decides next?"]},{"category":"Reject if","points":["- No assumptions document, or it was clearly written after the results","- The chosen path's evidence is incomplete (e.g. 3 interviews instead of 5, unsigned LOI, no payment proof, no analytics)","- Evidence comes from friends, family or the team itself","- The summary is missing or ignores negative results"]}]$tj$::jsonb,
   'idea-validation', 'urgent', 1, 0,
   200, 160, true, 'team', true,
   false, 7, true, 45,
   array['stage-1', 'mandatory', 'stage-achievement'], (select id from public.achievements where context = 'team' and active and stage_number = 1));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S2-01', $tj$Define your team's objectives and key results (OKRs)$tj$, $tj$Define who owns what and track weekly progress toward goals$tj$,
   $tj$# Define your team's objectives and key results (OKRs)

## Task Description
Assign and document specific goals and key results (OKRs) to each team member for clear ownership of responsibility

## Requirements
- Must define at least 3 measurable objectives with 2-3 key results each
- Each objective must have one named owner (person responsible)
- Key results must be quantifiable (numbers, percentages, or binary yes/no outcomes)

## Evidence Required
- Link to document showing: team member names, assigned OKRs with owners
- Document must be accessible (ensure sharing permissions are set to "anyone with link can view")$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** Click the link - does it open without requesting permission? (Not a login wall, not a "request access" page)

2. **Are there at least 3 objectives with 2-3 key results each?** Count them - each objective should have measurable key results listed underneath it.

3. **Does each objective have one named owner assigned?** Look for actual names (not just roles like "Marketing Team") - is it clear who is responsible for each objective?

4. **Are there at least 2 different people on the team?** Count unique names - must be at least 2 different individuals with assigned responsibilities.

5. **Is there progress tracking for at least 4 consecutive weeks?** Look for dated entries, week numbers, or timestamps showing updates for 4+ weeks in a row (not skipping weeks).

6. **Are the key results quantifiable?** Check each key result - does it include a number, percentage, or clear yes/no outcome? (e.g., "Increase sales by 20%" or "Launch feature by Q2")

**Reject if:**
- Document requires access permission or login to view
- Only 1 person is listed (solo founder tracking their own goals)
- Key results are vague without numbers (e.g., "improve marketing" instead of "gain 100 followers")
- Document is clearly a template filled with fake/placeholder names or copy-pasted examples without real tracking data$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** Click the link - does it open without requesting permission? (Not a login wall, not a \"request access\" page)","2. **Are there at least 3 objectives with 2-3 key results each?** Count them - each objective should have measurable key results listed underneath it.","3. **Does each objective have one named owner assigned?** Look for actual names (not just roles like \"Marketing Team\") - is it clear who is responsible for each objective?","4. **Are there at least 2 different people on the team?** Count unique names - must be at least 2 different individuals with assigned responsibilities.","5. **Is there progress tracking for at least 4 consecutive weeks?** Look for dated entries, week numbers, or timestamps showing updates for 4+ weeks in a row (not skipping weeks).","6. **Are the key results quantifiable?** Check each key result - does it include a number, percentage, or clear yes/no outcome? (e.g., \"Increase sales by 20%\" or \"Launch feature by Q2\")"]},{"category":"Reject if","points":["- Document requires access permission or login to view","- Only 1 person is listed (solo founder tracking their own goals)","- Key results are vague without numbers (e.g., \"improve marketing\" instead of \"gain 100 followers\")","- Document is clearly a template filled with fake/placeholder names or copy-pasted examples without real tracking data"]}]$tj$::jsonb,
   'team-growth', 'medium', 1, 3,
   130, 104, true, 'team', true,
   false, 7, false, 46,
   array['stage-2'], (select id from public.achievements where context = 'team' and active and stage_number = 2));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S2-02', $tj$Map Your Service Blueprint$tj$, $tj$Design the full service experience: what the customer sees and what happens behind the scenes.$tj$,
   $tj$# Map Your Service Blueprint

## Task Description
Create a service blueprint for your product or service. Map every step of the customer's experience and, under each step, what your team, tools and partners must do to make it happen. This helps you design the whole service, not just the screens, before you build or test a prototype.

## Requirements
- Map at least 6 customer steps, from discovering your service to getting the result
- For each step, fill in 4 layers: customer actions, front stage (what the customer sees or interacts with), back stage (what your team does), support processes (tools, partners, systems)
- Mark at least 3 pain points or failure points
- Mark the moment where the customer gets the main value
- Base the customer steps on your interviews, not only on assumptions

## Evidence Required
- Service blueprint (Miro, Figma, FigJam, Google Slides or a photo of a whiteboard)
- List of the 3+ pain/failure points and how you plan to solve them
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the full journey covered?** Are there at least 6 customer steps from discovery to result?
2. **Are all 4 layers filled?** Does each step show customer actions, front stage, back stage and support processes?
3. **Are pain points marked?** Are at least 3 pain/failure points identified with a plan?
4. **Is the value moment clear?** Is the moment of main value marked?

**Reject if:**

- Only a user flow of screens without back stage and support layers
- Fewer than 6 steps or empty layers
- No pain points or no plan to solve them
- The blueprint is unreadable or the link is broken$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the full journey covered?** Are there at least 6 customer steps from discovery to result?","2. **Are all 4 layers filled?** Does each step show customer actions, front stage, back stage and support processes?","3. **Are pain points marked?** Are at least 3 pain/failure points identified with a plan?","4. **Is the value moment clear?** Is the moment of main value marked?"]},{"category":"Reject if","points":["- Only a user flow of screens without back stage and support layers","- Fewer than 6 steps or empty layers","- No pain points or no plan to solve them","- The blueprint is unreadable or the link is broken"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 5,
   150, 120, true, 'team', true,
   false, 7, false, 47,
   array['stage-2'], (select id from public.achievements where context = 'team' and active and stage_number = 2));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S2-03', $tj$Define Core Features and Build an AI Mockup$tj$, $tj$List your product's core features and use AI tools to turn them into a mockup or clickable prototype.$tj$,
   $tj$# Define Core Features and Build an AI Mockup

## Task Description
List the core features of your product, then use AI tools to create a mockup or clickable prototype that shows how users will use them. AI tools let you go from idea to something users can see and click in hours, not weeks, so focus on getting the features and flows right rather than on design skills.

## Requirements
- Define at least 3 core features, each with a short description of what it does and which customer problem it solves
- Use at least one AI tool to create the mockup or prototype (for example Lovable, Bolt, v0, Figma Make, Claude or ChatGPT)
- Show at least 2 key user flows (e.g., signup, main user action)
- Screens must show real UI elements (buttons, forms, navigation) and content about your product, not template placeholder text
- Review and edit the AI output so it matches your features and your customer persona
- Note which AI tools you used and the main prompts you gave them

## Evidence Required
- Feature list with descriptions
- Link to the mockup or prototype (publicly viewable), or screenshots of every screen in the 2 flows
- List of AI tools used and the main prompts
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there at least 3 core features?** Does each one have a description and a link to a customer problem?
2. **Were AI tools used?** Are the tools and main prompts listed?
3. **Are at least 2 user flows shown?** Can you follow the screens (or click through) for flows like signup or the main user action?
4. **Is it a real product mockup?** Do the screens show actual UI elements and content specific to this startup?
5. **Can you access it?** Does the link open without login or special permissions?

**Reject if:**

- Fewer than 3 features, or features are only titles without descriptions
- No AI tools or prompts listed
- Only 1 flow is shown, or the screens are disconnected with no clear flow
- Screens still contain template or placeholder text ("Your Logo Here", "Lorem ipsum") or clearly don't match the student's product
- The link is broken, requires login, or shows "access denied"$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there at least 3 core features?** Does each one have a description and a link to a customer problem?","2. **Were AI tools used?** Are the tools and main prompts listed?","3. **Are at least 2 user flows shown?** Can you follow the screens (or click through) for flows like signup or the main user action?","4. **Is it a real product mockup?** Do the screens show actual UI elements and content specific to this startup?","5. **Can you access it?** Does the link open without login or special permissions?"]},{"category":"Reject if","points":["- Fewer than 3 features, or features are only titles without descriptions","- No AI tools or prompts listed","- Only 1 flow is shown, or the screens are disconnected with no clear flow","- Screens still contain template or placeholder text (\"Your Logo Here\", \"Lorem ipsum\") or clearly don't match the student's product","- The link is broken, requires login, or shows \"access denied\""]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 48,
   array['stage-2'], (select id from public.achievements where context = 'team' and active and stage_number = 2));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S2-04', $tj$Build a Clickable Prototype$tj$, $tj$Use no-code tools or design tools to create a clickable prototoype$tj$,
   $tj$# Build a Clickable Prototype

## Task Description
Create a clickable prototype using no-code or design tools that demonstrates your product's core user flow from start to finish.

## Requirements
- Must include at least 3 connected screens that users can click through
- Must demonstrate one complete user action (e.g., sign up → onboard → complete first task)
- Must be accessible via a shareable link (not requiring special software to view)
- Static mockups or single-page designs do NOT count
- Prototypes that only show disconnected screens do NOT count

## Evidence Required
- URL to your clickable prototype (Figma, Framer, Webflow, or similar tool)
- The link must be set to public/anyone can view$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the link publicly accessible?** Open the provided URL without logging in or requesting access. Can you view it immediately?
2. **Does it have at least 3 connected screens?** Click through the prototype. Can you navigate between at least 3 different screens by clicking buttons/links?
3. **Is there one complete user flow?** Can you follow a logical sequence from start to finish (e.g., landing → sign up → dashboard, or homepage → select option → confirmation)?
4. **Is it actually clickable/interactive?** Are there working buttons, links, or hotspots you can click to move between screens? (Static images with no clickable elements don't count)
5. **Does it demonstrate a real product concept?** Does the prototype show an actual product idea with clear purpose (not just random practice screens or generic templates)?

**Reject if:**

- Link requires login, special permissions, or software download to view
- It's just static images, a single screen, or disconnected mockups you can't navigate between
- Fewer than 3 screens total, or screens aren't connected through clickable elements
- It's clearly a tutorial example or template copied without customization (no unique product concept)
- Link is broken, leads to a 404 error, or shows completely blank/empty pages$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the link publicly accessible?** Open the provided URL without logging in or requesting access. Can you view it immediately?","2. **Does it have at least 3 connected screens?** Click through the prototype. Can you navigate between at least 3 different screens by clicking buttons/links?","3. **Is there one complete user flow?** Can you follow a logical sequence from start to finish (e.g., landing → sign up → dashboard, or homepage → select option → confirmation)?","4. **Is it actually clickable/interactive?** Are there working buttons, links, or hotspots you can click to move between screens? (Static images with no clickable elements don't count)","5. **Does it demonstrate a real product concept?** Does the prototype show an actual product idea with clear purpose (not just random practice screens or generic templates)?"]},{"category":"Reject if","points":["- Link requires login, special permissions, or software download to view","- It's just static images, a single screen, or disconnected mockups you can't navigate between","- Fewer than 3 screens total, or screens aren't connected through clickable elements","- It's clearly a tutorial example or template copied without customization (no unique product concept)","- Link is broken, leads to a 404 error, or shows completely blank/empty pages"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 16,
   310, 248, true, 'team', true,
   false, 7, true, 49,
   array['stage-2', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 2));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S2-05', $tj$Test Solution with Users: Replace Current Competitor?$tj$, $tj$Run 5-10 user tests. Measure if they'd miss it if gone.$tj$,
   $tj$# Test Solution with Users: Replace Current Competitor?

## Task Description
Conduct 5-10 user tests to determine whether users would switch from their current solution to yours if it disappeared.

## Requirements
- Must conduct minimum 5 user tests (maximum 10 counts)
- Users must be from your target audience who currently use a competing/alternative solution
- Must ask each user: "Would you switch to our solution?" and "Would you miss our solution if it would dissapear"
- Must record quantitative responses (Yes/No or rating scale)
- Tests with friends, family, or people outside target audience do NOT count

## Evidence Required
- Document containing all test results including: user responses, user background (how they currently solve the problem), and date of each test
- Must show at least 5 completed user tests with the required questions answered$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show results from at least 5 user tests?** Count the number of individual user tests documented - must be 5 or more (up to 10 maximum).

2. **Does each test include both required questions?** Check that each user was asked: (a) "Would you miss [their current solution] if it was gone?" AND (b) "Would you switch to our solution?" - Look for clear Yes/No answers or numerical ratings.

3. **Is there background information for each user?** Verify each test shows what solution the user currently uses and how they solve the problem today (not just demographics).

4. **Are the responses quantitative?** Confirm answers are recorded as Yes/No, ratings (1-5), or similar measurable format - not just written paragraphs or vague descriptions.

5. **Does each test include a date?** Check that every user test shows when it was conducted.

**Reject if:**

- Fewer than 5 user tests are documented (count them yourself)
- Any users are identified as friends, family members, or the document states they're not from the target audience
- Missing either of the two required questions ("would you miss our solution" AND "would you switch") for any user
- Responses are only written paragraphs without clear Yes/No or numerical answers
- No dates shown, or all tests suspiciously conducted on the exact same day/time (likely fabricated)
- Document is clearly a template with placeholder text or dummy data$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show results from at least 5 user tests?** Count the number of individual user tests documented - must be 5 or more (up to 10 maximum).","2. **Does each test include both required questions?** Check that each user was asked: (a) \"Would you miss [their current solution] if it was gone?\" AND (b) \"Would you switch to our solution?\" - Look for clear Yes/No answers or numerical ratings.","3. **Is there background information for each user?** Verify each test shows what solution the user currently uses and how they solve the problem today (not just demographics).","4. **Are the responses quantitative?** Confirm answers are recorded as Yes/No, ratings (1-5), or similar measurable format - not just written paragraphs or vague descriptions.","5. **Does each test include a date?** Check that every user test shows when it was conducted."]},{"category":"Reject if","points":["- Fewer than 5 user tests are documented (count them yourself)","- Any users are identified as friends, family members, or the document states they're not from the target audience","- Missing either of the two required questions (\"would you miss our solution\" AND \"would you switch\") for any user","- Responses are only written paragraphs without clear Yes/No or numerical answers","- No dates shown, or all tests suspiciously conducted on the exact same day/time (likely fabricated)","- Document is clearly a template with placeholder text or dummy data"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 20,
   300, 240, true, 'team', true,
   false, 7, true, 50,
   array['stage-2', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 2));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S2-06', $tj$Turn Test Feedback into Prototype v2$tj$, $tj$Sort your user test feedback, change the prototype and retest it with 2 users.$tj$,
   $tj$# Turn Test Feedback into Prototype v2

## Task Description
After testing your prototype with users, collect all feedback in one place, sort it by how often it came up and how important it is, and decide what to change. Update the prototype to version 2 and test it again with at least 2 users to check if the changes worked.

## Requirements
- Collect feedback from at least 5 user tests in one list
- Group feedback into themes and mark each one: fix now / fix later / ignore (with a reason)
- Make at least 3 concrete changes to the prototype based on the feedback
- Retest prototype v2 with at least 2 users who match your customer persona
- Note whether the changes solved the problems found in the first tests

## Evidence Required
- Feedback list grouped into themes with fix now / fix later / ignore decisions
- Before and after screenshots (or links) of prototype v1 and v2
- Notes from at least 2 retests
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the feedback organised?** Is feedback from 5+ tests grouped into themes with a decision for each?
2. **Were real changes made?** Do before/after screenshots show at least 3 concrete changes?
3. **Are changes linked to feedback?** Can each change be traced to a feedback theme?
4. **Was v2 retested?** Are there notes from at least 2 retests with target users?

**Reject if:**

- Feedback is a raw dump without grouping or decisions
- Fewer than 3 changes, or changes are only cosmetic and not linked to feedback
- No before/after comparison
- No retest notes, or retests were with teammates$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the feedback organised?** Is feedback from 5+ tests grouped into themes with a decision for each?","2. **Were real changes made?** Do before/after screenshots show at least 3 concrete changes?","3. **Are changes linked to feedback?** Can each change be traced to a feedback theme?","4. **Was v2 retested?** Are there notes from at least 2 retests with target users?"]},{"category":"Reject if","points":["- Feedback is a raw dump without grouping or decisions","- Fewer than 3 changes, or changes are only cosmetic and not linked to feedback","- No before/after comparison","- No retest notes, or retests were with teammates"]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, true, 51,
   array['stage-2', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 2));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S2-07', $tj$Make Problem-Solution Video Explainer$tj$, $tj$Record yourself explaining your problem and showing how your solution fixes it.$tj$,
   $tj$# Make Problem-Solution Video Explainer

## Task Description
Record a video where you explain the problem your startup solves and demonstrate how your solution addresses it.

## Requirements
- Video must be 2-5 minutes long
- Must clearly state the specific problem in the first 60 seconds
- Must show your actual solution working (screen recording, demo, or prototype walkthrough)
- Your face must be visible for at least 50% of the video duration
- Video must be publicly accessible via a sharable link
- AI-generated avatars or text-to-speech voices do NOT count

## Evidence Required
- Public URL to your video (YouTube, Loom, Vimeo, or similar platform)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the video 2-5 minutes long?** Open the video link and check the duration displayed on the player.

2. **Does the student clearly state a specific problem in the first 60 seconds?** Watch the beginning - can you identify what problem they're solving before the 1-minute mark?

3. **Does the video show the actual solution working?** Do you see a screen recording, demo, or prototype walkthrough (not just talking about it)?

4. **Is the student's real face visible for at least half the video?** As you watch, is a real person's face on screen for roughly 50% or more of the runtime? (Not an AI avatar, not just voice-over)

5. **Is the video publicly accessible?** Click the link without logging in - does it play immediately?

**Reject if:**

- Video is under 2 minutes or over 5 minutes long
- No clear problem is stated in the first minute (just vague descriptions like "people have issues")
- No actual solution demonstration shown (only talking slides or static images)
- Student's real face appears for less than half the video, OR an AI-generated avatar is used, OR only text-to-speech voice is present
- Link requires login/password, returns an error, or video is set to private
- Video is clearly about a different startup than what the student has been working on previously (check their profile if needed)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the video 2-5 minutes long?** Open the video link and check the duration displayed on the player.","2. **Does the student clearly state a specific problem in the first 60 seconds?** Watch the beginning - can you identify what problem they're solving before the 1-minute mark?","3. **Does the video show the actual solution working?** Do you see a screen recording, demo, or prototype walkthrough (not just talking about it)?","4. **Is the student's real face visible for at least half the video?** As you watch, is a real person's face on screen for roughly 50% or more of the runtime? (Not an AI avatar, not just voice-over)","5. **Is the video publicly accessible?** Click the link without logging in - does it play immediately?"]},{"category":"Reject if","points":["- Video is under 2 minutes or over 5 minutes long","- No clear problem is stated in the first minute (just vague descriptions like \"people have issues\")","- No actual solution demonstration shown (only talking slides or static images)","- Student's real face appears for less than half the video, OR an AI-generated avatar is used, OR only text-to-speech voice is present","- Link requires login/password, returns an error, or video is set to private","- Video is clearly about a different startup than what the student has been working on previously (check their profile if needed)"]}]$tj$::jsonb,
   'customer-acquisition', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 52,
   array['stage-2'], (select id from public.achievements where context = 'team' and active and stage_number = 2));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S2-08', $tj$Create Demo Video to Test Market Demand$tj$, $tj$Test if customers want your product by showing them a demo video$tj$,
   $tj$# Create Demo Video to Test Market Demand

## Task Description
Create and share a demo video of your product concept with potential customers to measure their interest.

## Requirements
- Video must be 60-180 seconds long showing your product's core feature or value proposition
- Must share the video with at least 20 people from your target customer segment (not friends/family)
- Must collect measurable responses (likes, comments, sign-ups, or direct feedback)
- Generic promotional videos or videos without product demonstration do NOT count

## Evidence Required
- Link to the demo video (YouTube, Vimeo, Loom, or similar platform)
- Screenshot or document showing distribution proof (messages sent, post analytics, or email confirmations)
- Data summary showing: number of viewers, number of responses, and engagement rate calculation$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there a demo video showing the actual product?** Watch the video - does it demonstrate a specific product feature or solution (not just text slides or generic promotion)?
2. **Is the video 60-180 seconds long?** Check the video timestamp - is it at least 1 minute and no longer than 3 minutes?
3. **Is there proof of sharing with 20+ target customers?** Check the distribution proof - can you count at least 20 unique recipients/viewers who appear to be potential customers (not friends/family with casual names like "Mom" or "buddy")?
4. **Is there measurable response data?** Look at the evidence - can you see specific numbers for viewers and responses (comments, likes, sign-ups, or feedback messages)?
5. **Can you access and verify the video link?** Click the provided link - does it open and show the described demo video?

**Reject if:**

- The video is just text slides, animations without product demo, or a generic promotional video
- Distribution proof shows only friends/family (names like "Mom," "Dad," group chats with friends, personal social media with no business context)
- Numbers are clearly fabricated (e.g., exactly 20 viewers and exactly 6 responses with no screenshots, or rounded suspicious numbers)
- Screenshots are obviously edited (mismatched fonts, inconsistent UI, cropped-out dates)
- The "engagement" is just views or impressions, not actual responses (likes, comments, sign-ups, or direct messages)
- Video link is broken, private, or doesn't match the described product
- Math doesn't add up to 30% engagement (they claim it does but your calculation shows otherwise)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there a demo video showing the actual product?** Watch the video - does it demonstrate a specific product feature or solution (not just text slides or generic promotion)?","2. **Is the video 60-180 seconds long?** Check the video timestamp - is it at least 1 minute and no longer than 3 minutes?","3. **Is there proof of sharing with 20+ target customers?** Check the distribution proof - can you count at least 20 unique recipients/viewers who appear to be potential customers (not friends/family with casual names like \"Mom\" or \"buddy\")?","4. **Is there measurable response data?** Look at the evidence - can you see specific numbers for viewers and responses (comments, likes, sign-ups, or feedback messages)?","5. **Can you access and verify the video link?** Click the provided link - does it open and show the described demo video?"]},{"category":"Reject if","points":["- The video is just text slides, animations without product demo, or a generic promotional video","- Distribution proof shows only friends/family (names like \"Mom,\" \"Dad,\" group chats with friends, personal social media with no business context)","- Numbers are clearly fabricated (e.g., exactly 20 viewers and exactly 6 responses with no screenshots, or rounded suspicious numbers)","- Screenshots are obviously edited (mismatched fonts, inconsistent UI, cropped-out dates)","- The \"engagement\" is just views or impressions, not actual responses (likes, comments, sign-ups, or direct messages)","- Video link is broken, private, or doesn't match the described product","- Math doesn't add up to 30% engagement (they claim it does but your calculation shows otherwise)"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 6,
   210, 168, true, 'team', true,
   false, 7, false, 53,
   array['stage-2'], (select id from public.achievements where context = 'team' and active and stage_number = 2));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S2-09', $tj$Test Pricing and Willingness to Pay$tj$, $tj$Find out what customers will actually pay before you build.$tj$,
   $tj$# Test Pricing and Willingness to Pay

## Task Description
Show at least 3 different price points or pricing tiers to potential customers and find out what they would actually pay. Use the results to choose your price before you build.

## Requirements
- Collect responses from at least 20 people who match your target customer profile
- Friends and family do NOT count unless they truly fit your target customer profile
- Test at least 3 different price points or pricing tiers (e.g., $10, $25, $50)
- Use a structured method to ask about willingness to pay: Van Westendorp, Gabor-Granger, or a side-by-side comparison of your tiers
- Ask at least one question about preferred payment method or billing frequency (e.g., monthly vs yearly, one-time vs subscription)
- Recommend a price or tier based on your data

## Evidence Required
- Survey questions you used and the method you chose
- Raw responses from all 20+ respondents
- Number of responses for each price point or tier
- Your recommended price or tier with reasoning based on the data
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there responses from at least 20 people?** Count unique respondents - can you verify 20 or more distinct people who fit the target customer?
2. **Were at least 3 price points or tiers tested?** Can you see 3 or more specific prices shown to respondents?
3. **Was a structured method used?** Does the document name Van Westendorp, Gabor-Granger, a tier comparison, or another structured method (not just "I asked people what they'd pay")?
4. **Is payment method or billing frequency covered?** Is there at least one question about it?
5. **Can you see the raw data?** Are there individual responses and counts per price point, not just a conclusion?
6. **Is there a recommended price with reasoning?** Does the student explain their chosen price or tier using the data?

**Reject if:**

- Fewer than 20 respondents, or the count can't be verified
- Only 1-2 price points or tiers were tested
- No method is mentioned, just informal questions or guesses
- Only generic interest questions with no specific prices ("would you use this?")
- Only conclusions without raw data or response counts
- Responses look fake (identical answers, copy-paste, same timestamps, names like "John1, John2")
- Responses came mainly from friends/family
- Document is private, broken, or requires login$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there responses from at least 20 people?** Count unique respondents - can you verify 20 or more distinct people who fit the target customer?","2. **Were at least 3 price points or tiers tested?** Can you see 3 or more specific prices shown to respondents?","3. **Was a structured method used?** Does the document name Van Westendorp, Gabor-Granger, a tier comparison, or another structured method (not just \"I asked people what they'd pay\")?","4. **Is payment method or billing frequency covered?** Is there at least one question about it?","5. **Can you see the raw data?** Are there individual responses and counts per price point, not just a conclusion?","6. **Is there a recommended price with reasoning?** Does the student explain their chosen price or tier using the data?"]},{"category":"Reject if","points":["- Fewer than 20 respondents, or the count can't be verified","- Only 1-2 price points or tiers were tested","- No method is mentioned, just informal questions or guesses","- Only generic interest questions with no specific prices (\"would you use this?\")","- Only conclusions without raw data or response counts","- Responses look fake (identical answers, copy-paste, same timestamps, names like \"John1, John2\")","- Responses came mainly from friends/family","- Document is private, broken, or requires login"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 20,
   350, 280, true, 'team', true,
   false, 7, false, 54,
   array['stage-2'], (select id from public.achievements where context = 'team' and active and stage_number = 2));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S2-10', $tj$Test Demand: Run a Concierge Service MVP$tj$, $tj$Manually deliver your service to 10 customers and measure interest$tj$,
   $tj$# Test Demand: Run a Concierge Service MVP

## Task Description
Manually deliver your service to 10 different customers without automation to validate demand and collect feedback.

## Requirements
- Must serve at least10 different customers (not the same person twice)
- Must collect written feedback from at least 8 out of 10 customers
- Friends and family do NOT count as customers
- Must involve an exchange of value (payment, commitment, or significant time from customer)

## Evidence Required
- Document containing all 10 customer names/identifiers and dates of service delivery
- Written feedback/testimonials from at least 8 customers
- Brief description (2-3 sentences per customer) of what you manually delivered to each$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there atleast 10 different customers listed?** Check that 10 unique names/identifiers are provided with service dates (reject if duplicate names or fewer than 10)
2. **Is there written feedback from at least 8 customers?** Count the testimonials/feedback quotes - must have 8 or more distinct customer responses
3. **Does each customer have a 2-3 sentence description of manual delivery?** Verify all 10 customers have individual descriptions explaining what service was manually delivered to them
4. **Is there evidence of real value exchange?** Look for mentions of payment amounts, customer commitments, or significant time investment from customers (not just "they tried it")
5. **Are the customers clearly NOT friends/family?** Check if descriptions avoid personal relationships ("my friend," "my mom," "classmate") and read like real customer interactions

**Reject if:**

- Fewer than 10 unique customers, or same person appears multiple times with different names
- Missing feedback from 3 or more customers (need at least 8 testimonials)
- Customers are identified as friends, family members, roommates, or classmates
- No evidence of value exchange (free trials to random people with no commitment doesn't count)
- Feedback looks copy-pasted, fake, or written by the same person (similar writing style/formatting across all testimonials)
- Document is clearly templated or AI-generated without real customer details$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there atleast 10 different customers listed?** Check that 10 unique names/identifiers are provided with service dates (reject if duplicate names or fewer than 10)","2. **Is there written feedback from at least 8 customers?** Count the testimonials/feedback quotes - must have 8 or more distinct customer responses","3. **Does each customer have a 2-3 sentence description of manual delivery?** Verify all 10 customers have individual descriptions explaining what service was manually delivered to them","4. **Is there evidence of real value exchange?** Look for mentions of payment amounts, customer commitments, or significant time investment from customers (not just \"they tried it\")","5. **Are the customers clearly NOT friends/family?** Check if descriptions avoid personal relationships (\"my friend,\" \"my mom,\" \"classmate\") and read like real customer interactions"]},{"category":"Reject if","points":["- Fewer than 10 unique customers, or same person appears multiple times with different names","- Missing feedback from 3 or more customers (need at least 8 testimonials)","- Customers are identified as friends, family members, roommates, or classmates","- No evidence of value exchange (free trials to random people with no commitment doesn't count)","- Feedback looks copy-pasted, fake, or written by the same person (similar writing style/formatting across all testimonials)","- Document is clearly templated or AI-generated without real customer details"]}]$tj$::jsonb,
   'idea-validation', 'high', 1, 20,
   350, 280, true, 'team', true,
   false, 7, false, 55,
   array['stage-2'], (select id from public.achievements where context = 'team' and active and stage_number = 2));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S2-11', $tj$2. Achievement: Solution Validated$tj$, $tj$Prove real users tried your prototype and want your solution.$tj$,
   $tj$# 2. Achievement: Solution Validated

## What this achievement proves
Real target users have tried a prototype of your solution and their feedback shows they want it.

## Requirements
- Mandatory stage tasks completed: Build a Clickable Prototype, Test Solution with Users, Turn Test Feedback into Prototype v2
- The prototype was tested with at least 5 people matching your customer persona
- Feedback is summarised, including what you will change

## Evidence Required
- Link to the clickable prototype
- Test notes (or recordings) from at least 5 user tests
- Feedback summary: what users liked, what confused them, whether they would use or pay for it, and the changes you will make
- Document URL with all items above$tj$,
   $tj$## Review Instructions (StartSchool)

**What to evaluate:**

1. **Does the prototype work?** Can you click through the main flow?
2. **Were 5+ target users tested?** Are there notes or recordings from at least 5 different people who match the persona?
3. **Is the feedback real and acted on?** Does the summary reflect the notes and list concrete changes?

**Reject if:**

- Prototype link is broken or is only static images
- Fewer than 5 tests, or testers are teammates / friends
- The summary only lists positive feedback with no changes$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the prototype work?** Can you click through the main flow?","2. **Were 5+ target users tested?** Are there notes or recordings from at least 5 different people who match the persona?","3. **Is the feedback real and acted on?** Does the summary reflect the notes and list concrete changes?"]},{"category":"Reject if","points":["- Prototype link is broken or is only static images","- Fewer than 5 tests, or testers are teammates / friends","- The summary only lists positive feedback with no changes"]}]$tj$::jsonb,
   'product-foundation', 'urgent', 1, 0,
   200, 160, true, 'team', true,
   false, 7, true, 56,
   array['stage-2', 'mandatory', 'stage-achievement'], (select id from public.achievements where context = 'team' and active and stage_number = 2));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-01', $tj$Create Clear Founders Agreement & Roles$tj$, $tj$Define founder equity split, decision-making authority, and exit terms.$tj$,
   $tj$# Create Clear Founders Agreement & Roles

## Task Description
Create a written founders agreement that defines equity split, decision-making authority, and exit terms for your startup.

## Requirements
- Must specify exact equity percentage for each founder
- Must define decision-making process (voting thresholds, tie-breakers, veto rights)
- Must include at least 3 exit scenarios (founder leaving, termination, acquisition/sale)
- Must address vesting schedules with minimum 1-year cliff
- Agreement cannot be a template with blank fields - must be completed with your specific terms

## Evidence Required
- Link to completed founders agreement document (Google Doc, PDF, or equivalent with view access enabled)
- Document must include signatures or written acknowledgment from all founders with date$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is it a complete, filled-out agreement?** Open the document - are all sections filled with specific names, percentages, and dates (not template placeholders like "[Founder Name]" or "XX%")?

2. **Does it show exact equity splits?** Can you find a section that states each founder's name with their specific equity percentage (e.g., "Jane Smith: 40%, John Doe: 35%, Sarah Lee: 25%")?

3. **Are decision-making rules defined?** Does the document explain how decisions are made with specific voting thresholds or tie-breaker processes (e.g., "majority vote required" or "CEO has final say on X")?

4. **Are 3+ exit scenarios covered?** Scan for sections about what happens when: (a) a founder voluntarily leaves, (b) a founder is terminated/fired, and (c) the company is acquired or sold?

5. **Is there a vesting schedule with 1-year cliff?** Look for vesting terms that mention a timeline (e.g., "4-year vesting") AND explicitly state a 1-year cliff period?

6. **Is it signed/acknowledged by all founders?** Scroll to the end - can you see signatures, typed names with dates, or written acknowledgment from each founder listed in the agreement?

**Reject if:**

- Document is clearly a blank template or has unfilled placeholder text (like [INSERT NAME] or ____)
- Cannot access the document (no view permissions, broken link, or login required)
- Only 1-2 founders listed but student claims to have more co-founders elsewhere in their profile
- No signatures, names, or dated acknowledgment from founders at the end
- Missing any of the core sections: equity split, decision-making process, exit scenarios, or vesting schedule$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is it a complete, filled-out agreement?** Open the document - are all sections filled with specific names, percentages, and dates (not template placeholders like \"[Founder Name]\" or \"XX%\")?","2. **Does it show exact equity splits?** Can you find a section that states each founder's name with their specific equity percentage (e.g., \"Jane Smith: 40%, John Doe: 35%, Sarah Lee: 25%\")?","3. **Are decision-making rules defined?** Does the document explain how decisions are made with specific voting thresholds or tie-breaker processes (e.g., \"majority vote required\" or \"CEO has final say on X\")?","4. **Are 3+ exit scenarios covered?** Scan for sections about what happens when: (a) a founder voluntarily leaves, (b) a founder is terminated/fired, and (c) the company is acquired or sold?","5. **Is there a vesting schedule with 1-year cliff?** Look for vesting terms that mention a timeline (e.g., \"4-year vesting\") AND explicitly state a 1-year cliff period?","6. **Is it signed/acknowledged by all founders?** Scroll to the end - can you see signatures, typed names with dates, or written acknowledgment from each founder listed in the agreement?"]},{"category":"Reject if","points":["- Document is clearly a blank template or has unfilled placeholder text (like [INSERT NAME] or ____)","- Cannot access the document (no view permissions, broken link, or login required)","- Only 1-2 founders listed but student claims to have more co-founders elsewhere in their profile","- No signatures, names, or dated acknowledgment from founders at the end","- Missing any of the core sections: equity split, decision-making process, exit scenarios, or vesting schedule"]}]$tj$::jsonb,
   'legal-finance', 'medium', 1, 3,
   130, 104, true, 'team', true,
   false, 7, false, 57,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-02', $tj$Create Founder Agreement & Equity Structure$tj$, $tj$Define how ownership splits between founders based on contributions and commitment.$tj$,
   $tj$# Create Founder Agreement & Equity Structure

## Task Description
Create a written founders agreement that defines equity ownership, vesting, roles, decision-making authority, and exit terms for your startup.

## Requirements
 - Must specify exact equity percentage for each founder (totaling 100%)
 - Must define roles and decision-making process (voting thresholds, tie-breakers, veto rights)
 - Must include a vesting schedule with a minimum 1-year cliff
 - Must define what happens to equity if a founder leaves before and after vesting
 - Must include at least 3 exit scenarios (founder leaving, termination, acquisition/sale)
 - Agreement cannot be a template with blank fields – must be completed with your specific terms
 - Must be signed or acknowledged by all founders (verbal or handshake agreements do NOT count)

## Evidence Required
 - Link to completed founders agreement document (Google Doc, PDF, or equivalent with view access enabled)
 - Document must clearly show founder names, equity splits, vesting terms, decision-making rules, and exit conditions
 - Document must include signatures or written acknowledgment from all founders with date$tj$,
   $tj$## Review Instructions

**What to evaluate:**

- Does the agreement clearly list exact equity percentages for each founder, totaling 100%? (e.g., “Founder A: 50%, Founder B: 30%, Founder C: 20%”)
- Does the document include a vesting schedule with a minimum 1-year cliff? (Look for clearly defined timelines such as “4-year vesting with a 1-year cliff” or equivalent)
- Are roles and decision-making rules clearly defined? (Check for voting thresholds, tie-breaker rules, veto rights, or clear decision authority)
- Does the agreement explain what happens to equity in exit scenarios? (Should cover at least three cases, such as a founder leaving voluntarily, termination, or acquisition/sale, including treatment of vested vs. unvested equity)
- Is there clear evidence that all founders acknowledged or signed the agreement? (Signatures, e-signatures, or written confirmation from each named founder, including dates)
- Are real founder names used throughout the document? (Not placeholders like “Founder 1” or “TBD”)

**Reject if:**

- The document is a template with placeholder or unfinished text (e.g., “[Insert equity here]”, “TBD”)
- Equity percentages are missing, unclear, or do not add up to 100%
- Vesting terms or cliff period are missing or vaguely defined
- Exit scenarios are not addressed or only mentioned at a very high level
- There is no clear acknowledgment or signature from all founders
- The link is broken, inaccessible, or does not lead to the actual agreement document$tj$,
   $tj$[{"category":"What to evaluate","points":["- Does the agreement clearly list exact equity percentages for each founder, totaling 100%? (e.g., “Founder A: 50%, Founder B: 30%, Founder C: 20%”)","- Does the document include a vesting schedule with a minimum 1-year cliff? (Look for clearly defined timelines such as “4-year vesting with a 1-year cliff” or equivalent)","- Are roles and decision-making rules clearly defined? (Check for voting thresholds, tie-breaker rules, veto rights, or clear decision authority)","- Does the agreement explain what happens to equity in exit scenarios? (Should cover at least three cases, such as a founder leaving voluntarily, termination, or acquisition/sale, including treatment of vested vs. unvested equity)","- Is there clear evidence that all founders acknowledged or signed the agreement? (Signatures, e-signatures, or written confirmation from each named founder, including dates)","- Are real founder names used throughout the document? (Not placeholders like “Founder 1” or “TBD”)"]},{"category":"Reject if","points":["- The document is a template with placeholder or unfinished text (e.g., “[Insert equity here]”, “TBD”)","- Equity percentages are missing, unclear, or do not add up to 100%","- Vesting terms or cliff period are missing or vaguely defined","- Exit scenarios are not addressed or only mentioned at a very high level","- There is no clear acknowledgment or signature from all founders","- The link is broken, inaccessible, or does not lead to the actual agreement document"]}]$tj$::jsonb,
   'legal-finance', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 58,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-03', $tj$Clarify IP Rights Among Co-Founders$tj$, $tj$Define who owns what intellectual property and get it in writing$tj$,
   $tj$# Clarify IP Rights Among Co-Founders

## Task Description
Create and sign a written agreement that clearly defines intellectual property ownership among all co-founders.

## Requirements
- All current co-founders must be listed in the agreement
- Document must specify ownership of existing IP (code, designs, ideas, domain names) brought into the company
- Document must state how future IP created during the venture will be owned
- All co-founders must sign and date the agreement
- Verbal agreements or unsigned drafts do NOT count

## Evidence Required
- URL to signed IP agreement document (PDF or Google Doc with visible signatures and dates)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** Open the provided URL - does it lead to a viewable PDF or Google Doc (not a login page or error)?
2. **Does it address IP ownership?** Skim the document - does it explicitly mention "intellectual property" or "IP" and define who owns what?
3. **Are multiple co-founders listed?** Does the document list at least 2 people as co-founders or parties to the agreement?
4. **Is it signed and dated?** Can you see signatures (typed, drawn, or e-signature) and dates from all parties mentioned in the document?
5. **Does it cover both existing AND future IP?** Does the document mention both: (a) IP that existed before/brought into the company, AND (b) IP that will be created going forward?

**Reject if:**

- Document requires login/password to view or link is broken
- Document is just a template with placeholder text (e.g., "[Founder Name]", "YYYY-MM-DD")
- Missing signatures or dates from one or more co-founders
- Document only mentions one person (no co-founder scenario)
- Agreement is clearly AI-generated filler text with no real names, company details, or specific IP mentioned
- Document is marked as "DRAFT" or "UNSIGNED" or has a note saying "to be signed later"$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** Open the provided URL - does it lead to a viewable PDF or Google Doc (not a login page or error)?","2. **Does it address IP ownership?** Skim the document - does it explicitly mention \"intellectual property\" or \"IP\" and define who owns what?","3. **Are multiple co-founders listed?** Does the document list at least 2 people as co-founders or parties to the agreement?","4. **Is it signed and dated?** Can you see signatures (typed, drawn, or e-signature) and dates from all parties mentioned in the document?","5. **Does it cover both existing AND future IP?** Does the document mention both: (a) IP that existed before/brought into the company, AND (b) IP that will be created going forward?"]},{"category":"Reject if","points":["- Document requires login/password to view or link is broken","- Document is just a template with placeholder text (e.g., \"[Founder Name]\", \"YYYY-MM-DD\")","- Missing signatures or dates from one or more co-founders","- Document only mentions one person (no co-founder scenario)","- Agreement is clearly AI-generated filler text with no real names, company details, or specific IP mentioned","- Document is marked as \"DRAFT\" or \"UNSIGNED\" or has a note saying \"to be signed later\""]}]$tj$::jsonb,
   'legal-finance', 'medium', 1, 16,
   260, 208, true, 'team', true,
   false, 7, false, 59,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-04', $tj$Establish an exit procedure - what happens to persons intellectual property if they exit$tj$, $tj$Agree in writing what happens to code, designs and other intellectual property when someone leaves the team.$tj$,
   $tj$# Establish an exit procedure - what happens to persons intellectual property if they exit

## Task Description
Create a written, step-by-step procedure for what happens when a founder or team member leaves: who keeps the rights to the work they created, how the work is handed over, and how their access is closed. This builds on your founders agreement. The agreement says who owns what, and this procedure says what you do on the day someone leaves.

## Requirements
- List the intellectual property (IP) your startup uses (e.g., code, designs, brand name and logo, domain names, content, customer data, documents). For each item, say who created it and where it is stored
- Say who owns each item after the person leaves. If the startup needs to keep it, say how the rights are transferred in writing
- If you don't have a legal entity yet, say who holds the rights until you do
- Cover at least 3 situations: a person leaves by choice, the team asks a person to leave, and a person becomes inactive without saying they are leaving
- Cover IP that a person created before joining and still owns, and whether the startup may keep using it
- Include a handover checklist with at least 5 steps (e.g., transfer code repositories, hand over domain and account ownership, change shared passwords, return files, remove access), with an owner and a deadline for each step
- Must match your founders agreement if you have one
- Must be signed or confirmed in writing by all current team members, with dates
- Generic templates with blank fields do NOT count
- Recommended: ask a mentor or lawyer to look at it before you sign

## Evidence Required
- Link to the exit procedure, including the IP list, the rules for the 3 situations and the handover checklist
- Signatures or written confirmation from all team members, with dates
- Document must be accessible to reviewers. Hide personal ID numbers, home addresses and passwords$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there a list of the startup's IP?** Does it name real items (code, designs, domains, content, etc.), who created each one and where it is stored?
2. **Is ownership after an exit clear?** For each item, can you tell who owns it after the person leaves and how the rights are transferred if the startup keeps it?
3. **Are at least 3 situations covered?** Leaving by choice, being asked to leave, and becoming inactive?
4. **Is earlier work covered?** Does it say what happens to IP a person created before joining?
5. **Is there a usable handover checklist?** Are there at least 5 specific steps, each with an owner and a deadline?
6. **Did everyone agree?** Are there signatures or written confirmations with dates from all current team members?

**Note for reviewers:**
- **Note:** You are checking that the procedure is complete and specific. You are not giving legal advice or judging if the terms are fair.

**Reject if:**

- The document only says "the startup owns everything" without listing the IP or how rights are transferred
- Fewer than 3 situations are covered
- The handover checklist is missing, has fewer than 5 steps, or has no owners or deadlines
- It is a generic template with blank fields or no connection to the team's real product
- It contradicts the team's founders agreement, if one was shared
- Any current team member hasn't signed or confirmed it
- The document link is broken or requires access permission$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there a list of the startup's IP?** Does it name real items (code, designs, domains, content, etc.), who created each one and where it is stored?","2. **Is ownership after an exit clear?** For each item, can you tell who owns it after the person leaves and how the rights are transferred if the startup keeps it?","3. **Are at least 3 situations covered?** Leaving by choice, being asked to leave, and becoming inactive?","4. **Is earlier work covered?** Does it say what happens to IP a person created before joining?","5. **Is there a usable handover checklist?** Are there at least 5 specific steps, each with an owner and a deadline?","6. **Did everyone agree?** Are there signatures or written confirmations with dates from all current team members?"]},{"category":"Note for reviewers","points":["- **Note:** You are checking that the procedure is complete and specific. You are not giving legal advice or judging if the terms are fair."]},{"category":"Reject if","points":["- The document only says \"the startup owns everything\" without listing the IP or how rights are transferred","- Fewer than 3 situations are covered","- The handover checklist is missing, has fewer than 5 steps, or has no owners or deadlines","- It is a generic template with blank fields or no connection to the team's real product","- It contradicts the team's founders agreement, if one was shared","- Any current team member hasn't signed or confirmed it","- The document link is broken or requires access permission"]}]$tj$::jsonb,
   'legal-finance', 'medium', 1, 6,
   160, 128, true, 'team', true,
   false, 7, false, 60,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-05', $tj$Define MVP Core Features From Top Customer Pain$tj$, $tj$Identify the 1-2 MVP features that solve your customer's biggest pain$tj$,
   $tj$# Define MVP Core Features From Top Customer Pain

## Task Description
Identify and document the 1-2 most critical features your MVP must have to solve your target customer's biggest pain point.

## Requirements
- Must identify exactly 1-2 core features (not more, not less)
- Each feature must directly address a specific customer pain point discovered through customer research
- Must explain why each feature solves the pain point (cause and effect relationship)
- Must exclude nice-to-have features or features that don't address the top pain
- Cannot use generic features without connecting them to specific customer pain

## Evidence Required
- A document (URL) containing:
  - The top customer pain point identified
  - The 1-2 core MVP features defined
  - Clear explanation of how each feature solves the pain point$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document identify exactly 1-2 core MVP features?** (Not zero, not 3+, must be 1 or 2 features)

2. **Does the document clearly state at least one specific customer pain point?** (Should be a concrete problem, not vague like "customers want better service")

3. **Is there a clear explanation for each feature showing HOW it solves the stated pain point?** (Must connect feature → solves → pain point, not just list them separately)

4. **Can you identify which pain point each feature addresses?** (The cause-and-effect relationship should be explicit and easy to spot)

5. **Are the features actual MVP-level solutions, not just nice-to-haves?** (Features should directly solve the main pain, not be extras like "dark mode" or "social sharing")

**Reject if:**

- The document lists 0 features, or 3+ features (must be exactly 1-2)
- No customer pain point is mentioned, or it's too vague to understand the actual problem
- Features are listed but there's no explanation of HOW they solve the pain point
- The document only contains generic features (like "mobile app" or "easy to use") without connecting them to a specific customer pain
- The submission is just a placeholder, template, or clearly incomplete document$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document identify exactly 1-2 core MVP features?** (Not zero, not 3+, must be 1 or 2 features)","2. **Does the document clearly state at least one specific customer pain point?** (Should be a concrete problem, not vague like \"customers want better service\")","3. **Is there a clear explanation for each feature showing HOW it solves the stated pain point?** (Must connect feature → solves → pain point, not just list them separately)","4. **Can you identify which pain point each feature addresses?** (The cause-and-effect relationship should be explicit and easy to spot)","5. **Are the features actual MVP-level solutions, not just nice-to-haves?** (Features should directly solve the main pain, not be extras like \"dark mode\" or \"social sharing\")"]},{"category":"Reject if","points":["- The document lists 0 features, or 3+ features (must be exactly 1-2)","- No customer pain point is mentioned, or it's too vague to understand the actual problem","- Features are listed but there's no explanation of HOW they solve the pain point","- The document only contains generic features (like \"mobile app\" or \"easy to use\") without connecting them to a specific customer pain","- The submission is just a placeholder, template, or clearly incomplete document"]}]$tj$::jsonb,
   'product-foundation', 'urgent', 1, 8,
   280, 224, true, 'team', true,
   false, 7, true, 61,
   array['stage-3', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-06', $tj$Define Your Essential MVP Feature Set$tj$, $tj$Pick your top 3 problems and build features that solve them first.$tj$,
   $tj$# Define Your Essential MVP Feature Set

## Task Description
Identify the top 3 customer problems you will solve and define one specific feature for each problem that will be included in your MVP.

## Requirements
- Must identify exactly 3 distinct customer problems (not solutions)
- Each problem must have one corresponding MVP feature clearly described
- Each feature must explain HOW it solves its associated problem
- Features must be buildable within an MVP scope (no complex, multi-month projects)
- Generic statements like "user dashboard" or "analytics" do NOT count without specific details

## Evidence Required
- Document containing all 3 problems and their corresponding features
- Each problem-feature pair must show clear connection between problem and solution$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document list exactly 3 distinct customer problems?** (Each problem should describe a pain point or need, NOT a solution or feature)

2. **Does each of the 3 problems have one corresponding feature clearly described?** (Look for 3 problem-feature pairs total)

3. **Does each feature explain HOW it solves its specific problem?** (There should be a clear connection between what the customer struggles with and how the feature addresses it)

4. **Are all 3 features realistic for an MVP?** (Each feature should be simple enough to build in weeks, not months - reject complex features like "AI recommendation engine" or "full marketplace with payments")

5. **Are the features specific with actual details?** (Reject vague descriptions like "user dashboard" or "analytics" - accept specific ones like "daily email digest of new matches" or "3-question onboarding quiz")

**Reject if:**

- The document lists fewer or more than 3 problems
- Any "problem" is actually describing a solution/feature (e.g., "users need a dashboard" instead of "users can't track their progress")
- Any feature is missing or doesn't clearly connect to its problem
- Features are generic/vague without explaining what they actually do (e.g., just saying "notifications" without specifying what kind)
- Any feature is obviously too complex for an MVP (requires AI/ML, multiple integrations, marketplace dynamics, or 3+ months of development)
- The submission is just a bullet list with no explanation of how features solve problems$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document list exactly 3 distinct customer problems?** (Each problem should describe a pain point or need, NOT a solution or feature)","2. **Does each of the 3 problems have one corresponding feature clearly described?** (Look for 3 problem-feature pairs total)","3. **Does each feature explain HOW it solves its specific problem?** (There should be a clear connection between what the customer struggles with and how the feature addresses it)","4. **Are all 3 features realistic for an MVP?** (Each feature should be simple enough to build in weeks, not months - reject complex features like \"AI recommendation engine\" or \"full marketplace with payments\")","5. **Are the features specific with actual details?** (Reject vague descriptions like \"user dashboard\" or \"analytics\" - accept specific ones like \"daily email digest of new matches\" or \"3-question onboarding quiz\")"]},{"category":"Reject if","points":["- The document lists fewer or more than 3 problems","- Any \"problem\" is actually describing a solution/feature (e.g., \"users need a dashboard\" instead of \"users can't track their progress\")","- Any feature is missing or doesn't clearly connect to its problem","- Features are generic/vague without explaining what they actually do (e.g., just saying \"notifications\" without specifying what kind)","- Any feature is obviously too complex for an MVP (requires AI/ML, multiple integrations, marketplace dynamics, or 3+ months of development)","- The submission is just a bullet list with no explanation of how features solve problems"]}]$tj$::jsonb,
   'product-foundation', 'urgent', 1, 5,
   250, 200, true, 'team', true,
   false, 7, false, 62,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-07', $tj$Analyze 5 Competitors' Onboarding Steps$tj$, $tj$Map how 5 competitors guide new users through their first experience, then use what you learn to design or improve your own onboarding.$tj$,
   $tj$# Analyze 5 Competitors' Onboarding Steps

## Task Description
Document the complete onboarding flow for 5 direct competitors, capturing every step from signup to first value delivery. Then use what you learned to design or improve your own product's onboarding.

## Requirements
- Must analyze exactly 5 competitors that offer similar products/services to your startup
- Must document every screen/step in their onboarding process (minimum 3 steps per competitor)
- Must include screenshots or screen recordings for each step
- Must identify at least one specific element from each competitor (e.g., email verification, tutorial, profile setup)
- Friends/family apps, tutorial apps, or non-competitive products do NOT count
- Final step: design or improve your own onboarding flow based on the analysis
  - List the top 3 lessons from the competitors (what to copy, what to avoid)
  - Show your onboarding flow step by step, from signup to first value (mockup, prototype or screenshots of your live product)
  - For each change or design choice, say which competitor lesson it comes from

## Evidence Required
- A document (PDF, Notion, Google Doc, or Figma) containing all 5 competitor analyses
- Each competitor analysis must include: company name, screenshots/recordings of their onboarding flow, and step-by-step descriptions
- Your top 3 lessons and your own onboarding flow (before/after screenshots if you improved an existing one), linked to those lessons
- URL to the document must be publicly accessible or shared with view permissions$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show exactly 5 competitors?** Count the distinct companies analyzed - must be exactly 5, no more, no less.

2. **Are these real competitors?** Check that each company offers a similar product/service (not friends' apps, practice apps, or unrelated businesses). Google the company name - does it actually exist and compete in the same space?

3. **Does each competitor have at least 3 documented onboarding steps?** Count the steps shown for each competitor (e.g., signup → email verification → profile setup → tutorial = 4 steps).

4. **Are there screenshots or screen recordings for each competitor?** Visual proof must be included for every competitor's onboarding flow, not just text descriptions.

5. **Did the team design or improve their own onboarding?** Are there top 3 lessons, and is their own onboarding flow shown step by step (mockup, prototype or product screenshots)?

6. **Is their onboarding linked to the analysis?** Can each design choice or change be traced to a competitor lesson?

7. **Can you access the document?** Click the submitted URL - does it open without requiring login or special permissions?

**Reject if:**

- Fewer or more than 5 competitors are analyzed
- Any "competitor" is clearly fake, a friend's app, a tutorial project, or completely unrelated to the student's startup idea
- Any competitor has fewer than 3 documented steps in their onboarding
- Any competitor analysis is missing screenshots/screen recordings (text-only descriptions don't count)
- The analysis stops at observation - no own onboarding flow is designed or improved
- The team's onboarding has no clear link to the competitor lessons
- The document URL is broken, requires login, or shows "access denied"
- Screenshots appear AI-generated, heavily edited to fake content, or are obviously from the same app with different branding
- The same competitor is listed multiple times under different names$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show exactly 5 competitors?** Count the distinct companies analyzed - must be exactly 5, no more, no less.","2. **Are these real competitors?** Check that each company offers a similar product/service (not friends' apps, practice apps, or unrelated businesses). Google the company name - does it actually exist and compete in the same space?","3. **Does each competitor have at least 3 documented onboarding steps?** Count the steps shown for each competitor (e.g., signup → email verification → profile setup → tutorial = 4 steps).","4. **Are there screenshots or screen recordings for each competitor?** Visual proof must be included for every competitor's onboarding flow, not just text descriptions.","5. **Did the team design or improve their own onboarding?** Are there top 3 lessons, and is their own onboarding flow shown step by step (mockup, prototype or product screenshots)?","6. **Is their onboarding linked to the analysis?** Can each design choice or change be traced to a competitor lesson?","7. **Can you access the document?** Click the submitted URL - does it open without requiring login or special permissions?"]},{"category":"Reject if","points":["- Fewer or more than 5 competitors are analyzed","- Any \"competitor\" is clearly fake, a friend's app, a tutorial project, or completely unrelated to the student's startup idea","- Any competitor has fewer than 3 documented steps in their onboarding","- Any competitor analysis is missing screenshots/screen recordings (text-only descriptions don't count)","- The analysis stops at observation - no own onboarding flow is designed or improved","- The team's onboarding has no clear link to the competitor lessons","- The document URL is broken, requires login, or shows \"access denied\"","- Screenshots appear AI-generated, heavily edited to fake content, or are obviously from the same app with different branding","- The same competitor is listed multiple times under different names"]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 6,
   210, 168, true, 'team', true,
   false, 7, false, 63,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-08', $tj$Map User Journeys: Happy Path + Edge Cases$tj$, $tj$Identify how users navigate your product, from start to finish, including problems.$tj$,
   $tj$# Map User Journeys: Happy Path + Edge Cases

## Task Description
Create a complete user journey map that shows both the ideal path through your product and what happens when things go wrong.

## Requirements
- Map at least one complete happy path from user entry point to goal completion
- Document at least 3 edge cases or error scenarios that could occur
- Include specific user actions, system responses, and decision points for each step
- Each journey must be for your actual product (not a hypothetical or different product)
- Screenshots, wireframes, or templates without your specific product details do NOT count

## Evidence Required
- Document (PDF, Figma, Miro, or similar) showing your user journey maps with both happy path and edge cases clearly labeled
- Document must include your product name or clear context that this is your product$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show at least ONE complete happy path?** The journey should have a clear start point, multiple steps showing user actions and system responses, and an end goal (e.g., "User signs up → verifies email → completes onboarding → reaches dashboard").

2. **Are at least 3 edge cases or error scenarios documented?** Look for "what if" situations like "user enters wrong password," "payment fails," "no internet connection," etc. Each should show what happens next.

3. **Is this for a SPECIFIC product (not generic)?** The document should mention a product name, feature names, or specific screens/pages. Generic templates like "User clicks button → System responds" without real product details don't count.

4. **Does each journey show user actions AND system responses?** For example: "User clicks 'Submit' → System validates → Shows error message" (not just "User submits form").

5. **Can you identify at least 5 total steps across all journeys?** Count the individual steps. If the submission only shows 2-3 vague boxes, it's incomplete.

**Reject if:**
- The document is a blank template, generic example, or tutorial screenshot (not their actual product)
- Only shows a happy path with no edge cases, OR only shows edge cases with no complete happy path
- The journey has fewer than 3 steps total (too superficial - "Start → Middle → End" is not enough)
- Document is just a list of features or ideas without showing an actual journey flow
- You cannot tell what product this is for (no product name, no specific feature names, completely generic)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show at least ONE complete happy path?** The journey should have a clear start point, multiple steps showing user actions and system responses, and an end goal (e.g., \"User signs up → verifies email → completes onboarding → reaches dashboard\").","2. **Are at least 3 edge cases or error scenarios documented?** Look for \"what if\" situations like \"user enters wrong password,\" \"payment fails,\" \"no internet connection,\" etc. Each should show what happens next.","3. **Is this for a SPECIFIC product (not generic)?** The document should mention a product name, feature names, or specific screens/pages. Generic templates like \"User clicks button → System responds\" without real product details don't count.","4. **Does each journey show user actions AND system responses?** For example: \"User clicks 'Submit' → System validates → Shows error message\" (not just \"User submits form\").","5. **Can you identify at least 5 total steps across all journeys?** Count the individual steps. If the submission only shows 2-3 vague boxes, it's incomplete."]},{"category":"Reject if","points":["- The document is a blank template, generic example, or tutorial screenshot (not their actual product)","- Only shows a happy path with no edge cases, OR only shows edge cases with no complete happy path","- The journey has fewer than 3 steps total (too superficial - \"Start → Middle → End\" is not enough)","- Document is just a list of features or ideas without showing an actual journey flow","- You cannot tell what product this is for (no product name, no specific feature names, completely generic)"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 10,
   200, 160, true, 'team', true,
   false, 7, false, 64,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-09', $tj$Plan Your Tech Stack & Technical Risks$tj$, $tj$Choose your tools, map your data and plan for technical risks before you build.$tj$,
   $tj$# Plan Your Tech Stack & Technical Risks

## Task Description
Before you build, create a technical plan for your MVP: choose the tools you will use, map the data your product handles, and identify the technical risks with a plan for each. You can choose a custom-code stack, or a no-code / AI-builder stack (e.g., Lovable, Bolt, Bubble, Webflow) where one tool covers several functions.

## Requirements

### 1. Tech stack
- Show which tool covers each core function: frontend (what users see), backend (logic), database (where data is stored), and hosting (where it runs)
- One tool can cover several functions (e.g., Lovable for frontend and hosting, with Supabase for backend and database) - just say which functions it covers
- Each tool choice must include a written justification (minimum 50 words) explaining why it fits your MVP needs
- All selected tools must have a free tier or be free to use for initial development
- Generic statements like "because it's popular" do not count as valid justifications
- Tools must directly relate to building your specific MVP (no marketing or analytics tools yet)

### 2. Data
- Identify at least 3 types of data your product will collect, store, or process (e.g., user emails, payment details, uploaded photos)

### 3. Technical risks
- List at least 3 technical risks specific to your product and tool choices (generic risks like "bugs" or "downtime" do NOT count)
- Each risk must include a concrete mitigation strategy, not just acknowledgment of the risk

## Evidence Required
- A document showing which tool covers each function (frontend, backend, database, hosting), with a justification for each tool
- List of 3+ data types your product handles
- List of 3+ technical risks, each with a mitigation strategy
- Document URL, viewable without login or special permissions$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you open the document without logging in?** Click the URL. If it asks you to request access or login, reject.
2. **Is every function covered?** Does the document show which tool covers frontend, backend, database, and hosting? (One tool may cover several functions, e.g., a no-code or AI-builder tool like Lovable or Bubble - that is fine.)
3. **Is each tool justified?** Does each tool have a justification of roughly 50+ words that is specific to the student's MVP, not generic statements like "it's popular" or "easy to use"?
4. **Do the tools have a free tier?** Google "[tool name] + free tier" if unsure.
5. **Are at least 3 data types listed?** Examples: "user email addresses," "payment information," "user-generated photos."
6. **Are there 3 technical risks specific to THIS product?** Look for risks tied to their tool choices or features (like "API rate limits from our mapping provider" or "Lovable's limits on custom backend logic"), not generic ones.
7. **Does each risk have a concrete mitigation plan?** Rejection examples: "we'll be careful," "we'll monitor it." Approval examples: "add retry logic for the API," "move payment logic to a Supabase function."

**Reject if:**

- Document requires login, access request, or shows "permission denied"
- Any of the 4 functions (frontend, backend, database, hosting) is not covered by a named tool
- Any justification is clearly under 50 words or just says "it's popular," "everyone uses it," or "it's easy"
- Any tool requires a paid subscription with no free tier option
- Includes off-topic tools like Facebook Ads, Google Analytics, or business management software
- Fewer than 3 data types or 3 risks listed
- Risks are generic and could apply to any product ("bugs happen," "servers go down," "scaling issues")
- Mitigation strategies are just acknowledgments rather than specific solutions
- The document is AI-generated boilerplate not customized to their specific product

**Note for reviewers:**
- **Do NOT reject** because the stack uses fewer than 4 tools, or because it is no-code / AI-built instead of custom code.$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you open the document without logging in?** Click the URL. If it asks you to request access or login, reject.","2. **Is every function covered?** Does the document show which tool covers frontend, backend, database, and hosting? (One tool may cover several functions, e.g., a no-code or AI-builder tool like Lovable or Bubble - that is fine.)","3. **Is each tool justified?** Does each tool have a justification of roughly 50+ words that is specific to the student's MVP, not generic statements like \"it's popular\" or \"easy to use\"?","4. **Do the tools have a free tier?** Google \"[tool name] + free tier\" if unsure.","5. **Are at least 3 data types listed?** Examples: \"user email addresses,\" \"payment information,\" \"user-generated photos.\"","6. **Are there 3 technical risks specific to THIS product?** Look for risks tied to their tool choices or features (like \"API rate limits from our mapping provider\" or \"Lovable's limits on custom backend logic\"), not generic ones.","7. **Does each risk have a concrete mitigation plan?** Rejection examples: \"we'll be careful,\" \"we'll monitor it.\" Approval examples: \"add retry logic for the API,\" \"move payment logic to a Supabase function.\""]},{"category":"Reject if","points":["- Document requires login, access request, or shows \"permission denied\"","- Any of the 4 functions (frontend, backend, database, hosting) is not covered by a named tool","- Any justification is clearly under 50 words or just says \"it's popular,\" \"everyone uses it,\" or \"it's easy\"","- Any tool requires a paid subscription with no free tier option","- Includes off-topic tools like Facebook Ads, Google Analytics, or business management software","- Fewer than 3 data types or 3 risks listed","- Risks are generic and could apply to any product (\"bugs happen,\" \"servers go down,\" \"scaling issues\")","- Mitigation strategies are just acknowledgments rather than specific solutions","- The document is AI-generated boilerplate not customized to their specific product"]},{"category":"Note for reviewers","points":["- **Do NOT reject** because the stack uses fewer than 4 tools, or because it is no-code / AI-built instead of custom code."]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 65,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-10', $tj$Plan Your Technical Foundation & Risks$tj$, $tj$Map your tech stack, data needs, and potential technical risks before building$tj$,
   $tj$# Plan Your Technical Foundation & Risks

## Task Description
Create a technical planning document that maps out your technology stack, data requirements, and identifies at least 3 major technical risks with mitigation strategies.

## Requirements
- Must specify at least 5 specific technologies you will use (e.g., programming languages, frameworks, databases, hosting platforms)
- Must identify at least 3 types of data your product will collect, store, or process
- Must list at least 3 technical risks specific to your product (generic risks like "bugs" or "downtime" do NOT count)
- Each risk must include a concrete mitigation strategy, not just acknowledgment of the risk
- Document must be at least 500 words total

## Evidence Required
- URL to your technical planning document (must be publicly accessible via Google Docs, Notion, or similar platform)
- Document must be viewable without requiring login or special permissions$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you open the document without logging in?** - Click the URL. If it asks you to request access or login, vote to reject.

2. **Does it list at least 5 specific technologies with their purpose?** - Look for concrete names (like "PostgreSQL for database" or "React for frontend"), not vague terms like "a database" or "cloud hosting."

3. **Does it identify at least 3 specific data types?** - Examples: "user email addresses," "payment information," "user-generated photos." Should be clear what data the product handles.

4. **Are there 3 technical risks that are specific to THIS product?** - Generic risks like "bugs," "downtime," "running out of money," or "technical debt" don't count. Look for risks tied to their specific tech choices or product features (like "API rate limits from our mapping provider" or "real-time sync conflicts between mobile devices").

5. **Does each risk include a concrete mitigation plan?** - Rejection examples: "we'll be careful," "we'll monitor it," "hire experts." Approval examples: "implement exponential backoff retry logic," "use Redis caching layer," "add conflict resolution with last-write-wins strategy."

6. **Is the document at least 500 words?** - Do a rough scroll check. Should be substantial, not just bullet points. If it looks too short, copy into a word counter.

**Reject if:**

- Document requires login, access request, or shows "permission denied"
- Technologies are vague (e.g., "a programming language" instead of "Python")
- Fewer than 5 technologies, 3 data types, or 3 risks listed
- Risks are generic and could apply to any product ("bugs happen," "servers go down," "scaling issues")
- Mitigation strategies are just acknowledgments ("we know this is a problem," "we'll deal with it") rather than specific technical solutions
- Document is obviously under 500 words (just a few short paragraphs)
- The document appears to be AI-generated boilerplate not customized to their specific product$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you open the document without logging in?** - Click the URL. If it asks you to request access or login, vote to reject.","2. **Does it list at least 5 specific technologies with their purpose?** - Look for concrete names (like \"PostgreSQL for database\" or \"React for frontend\"), not vague terms like \"a database\" or \"cloud hosting.\"","3. **Does it identify at least 3 specific data types?** - Examples: \"user email addresses,\" \"payment information,\" \"user-generated photos.\" Should be clear what data the product handles.","4. **Are there 3 technical risks that are specific to THIS product?** - Generic risks like \"bugs,\" \"downtime,\" \"running out of money,\" or \"technical debt\" don't count. Look for risks tied to their specific tech choices or product features (like \"API rate limits from our mapping provider\" or \"real-time sync conflicts between mobile devices\").","5. **Does each risk include a concrete mitigation plan?** - Rejection examples: \"we'll be careful,\" \"we'll monitor it,\" \"hire experts.\" Approval examples: \"implement exponential backoff retry logic,\" \"use Redis caching layer,\" \"add conflict resolution with last-write-wins strategy.\"","6. **Is the document at least 500 words?** - Do a rough scroll check. Should be substantial, not just bullet points. If it looks too short, copy into a word counter."]},{"category":"Reject if","points":["- Document requires login, access request, or shows \"permission denied\"","- Technologies are vague (e.g., \"a programming language\" instead of \"Python\")","- Fewer than 5 technologies, 3 data types, or 3 risks listed","- Risks are generic and could apply to any product (\"bugs happen,\" \"servers go down,\" \"scaling issues\")","- Mitigation strategies are just acknowledgments (\"we know this is a problem,\" \"we'll deal with it\") rather than specific technical solutions","- Document is obviously under 500 words (just a few short paragraphs)","- The document appears to be AI-generated boilerplate not customized to their specific product"]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 66,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-11', $tj$Define Coding Procedures for Shipping$tj$, $tj$Establish a shipping process your developers can follow independently.$tj$,
   $tj$# Define Coding Procedures for Shipping

## Task Description
Create a written shipping procedure document that enables any developer on your team to deploy code to production without assistance.

## Requirements
- Document must cover the complete process from code completion to production deployment
- Must include at least 5 specific steps with clear actions (e.g., "Run test suite," "Create pull request")
- Must specify what to do if deployment fails or errors occur
- Must define who approves the deployment (cannot be "anyone" or left undefined)
- Internal wiki pages, Google Docs with view-only access, or placeholder text do NOT count

## Evidence Required
- URL to the shipping procedure document
- Document must be accessible to reviewers (public link or appropriate sharing permissions)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the document accessible?** Open the provided URL - can you view the shipping procedure document without requesting access or logging into a private system?

2. **Does it contain at least 5 specific deployment steps?** Count the steps in the procedure - are there 5 or more distinct actions that explain how to move code to production (examples: "run tests", "create pull request", "merge to main branch", "deploy to staging")?

3. **Is there a defined approval process?** Does the document clearly state WHO approves deployments (specific role like "tech lead", "senior developer", or named person)? Not "anyone" or left blank.

4. **Does it include failure handling?** Is there at least one instruction explaining what to do if something goes wrong during deployment (rollback steps, who to contact, error resolution)?

5. **Is this a real procedure document?** Read through it - does it contain actual shipping instructions (not placeholder text like "TODO", "Coming soon", or generic template text)?

**Reject if:**

- The URL is not accessible, requires login credentials, or leads to a 404/error page
- The document has fewer than 5 deployment steps
- No specific person or role is designated to approve deployments (or it says "anyone can approve")
- It's just a wiki placeholder, template with no real content, or contains mostly "TBD" sections
- The document is about something else entirely (general coding guidelines, git basics, but not the actual shipping/deployment process)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the document accessible?** Open the provided URL - can you view the shipping procedure document without requesting access or logging into a private system?","2. **Does it contain at least 5 specific deployment steps?** Count the steps in the procedure - are there 5 or more distinct actions that explain how to move code to production (examples: \"run tests\", \"create pull request\", \"merge to main branch\", \"deploy to staging\")?","3. **Is there a defined approval process?** Does the document clearly state WHO approves deployments (specific role like \"tech lead\", \"senior developer\", or named person)? Not \"anyone\" or left blank.","4. **Does it include failure handling?** Is there at least one instruction explaining what to do if something goes wrong during deployment (rollback steps, who to contact, error resolution)?","5. **Is this a real procedure document?** Read through it - does it contain actual shipping instructions (not placeholder text like \"TODO\", \"Coming soon\", or generic template text)?"]},{"category":"Reject if","points":["- The URL is not accessible, requires login credentials, or leads to a 404/error page","- The document has fewer than 5 deployment steps","- No specific person or role is designated to approve deployments (or it says \"anyone can approve\")","- It's just a wiki placeholder, template with no real content, or contains mostly \"TBD\" sections","- The document is about something else entirely (general coding guidelines, git basics, but not the actual shipping/deployment process)"]}]$tj$::jsonb,
   'product-foundation', 'urgent', 1, 6,
   260, 208, true, 'team', true,
   false, 7, false, 67,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-12', $tj$Master organizational vs user data structure$tj$, $tj$For B2B / multi-user products only: define which customer data is stored at company (org) level and which at user level.$tj$,
   $tj$# Master organizational vs user data structure

## Who this task is for
This task is for teams building B2B or multi-user products, where several people from the same company share one company account (e.g., a team workspace, a company dashboard, shared projects). If your product is a simple app where each user has their own account and nothing is shared between users, this task does not apply to you - skip it.

## Task Description
Create and document your app's data architecture showing exactly where customer data is stored (organization level vs user level) and how it's retrieved.

## Requirements
- Must include a data model diagram or schema showing at least 5 key data entities
- Must clearly label which data is stored at organization level and which at user level
- Must explain the retrieval logic for at least 3 common user actions (e.g., "when user logs in, fetch X from org table and Y from user table")
- Copying existing generic templates without customization to your specific app does NOT count

## Evidence Required
- URL to a document containing your data architecture diagram and retrieval logic explanations
- Document must be publicly accessible or have view permissions enabled$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document open and load properly?** Click the provided URL - can you access and view the full document without requesting permission?

2. **Is there a data model diagram or schema with at least 5 specific data entities?** Look for a visual representation (diagram, table, or schema) that shows at least 5 named data types (e.g., "CustomerProfile", "InvoiceData", "TeamSettings" - not just generic labels like "Data1", "Data2")

3. **Are organization-level and user-level data clearly distinguished?** Check if at least 3 data entities are explicitly labeled as either "organization level" OR "user level" (or equivalent clear labels like "org-scoped", "per-user", "team-wide")

4. **Does it explain retrieval logic for at least 3 user actions?** Look for at least 3 specific scenarios describing what data gets fetched and from where (e.g., "When user creates invoice: retrieve company_settings from org table, user_signature from user table")

5. **Is this customized to a specific app (not a generic template)?** Does the document reference specific features, data types, or actions unique to their product? (Examples of specific: "Shopify order sync", "patient appointment slots" vs generic: "user data", "customer information")

**Reject if:**

- The URL doesn't work, requires access permission, or leads to an empty/placeholder document
- The diagram shows fewer than 5 distinct data entities, or only uses generic placeholder names without real data types
- There's no clear indication of which data is stored at organization vs user level (no labels, groupings, or explanations)
- The document is clearly a copied template with no customization (generic examples like "User Table", "Admin Table" with no specific fields or context)
- There are fewer than 3 explained retrieval scenarios, or the explanations don't specify where data comes from (org vs user level)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document open and load properly?** Click the provided URL - can you access and view the full document without requesting permission?","2. **Is there a data model diagram or schema with at least 5 specific data entities?** Look for a visual representation (diagram, table, or schema) that shows at least 5 named data types (e.g., \"CustomerProfile\", \"InvoiceData\", \"TeamSettings\" - not just generic labels like \"Data1\", \"Data2\")","3. **Are organization-level and user-level data clearly distinguished?** Check if at least 3 data entities are explicitly labeled as either \"organization level\" OR \"user level\" (or equivalent clear labels like \"org-scoped\", \"per-user\", \"team-wide\")","4. **Does it explain retrieval logic for at least 3 user actions?** Look for at least 3 specific scenarios describing what data gets fetched and from where (e.g., \"When user creates invoice: retrieve company_settings from org table, user_signature from user table\")","5. **Is this customized to a specific app (not a generic template)?** Does the document reference specific features, data types, or actions unique to their product? (Examples of specific: \"Shopify order sync\", \"patient appointment slots\" vs generic: \"user data\", \"customer information\")"]},{"category":"Reject if","points":["- The URL doesn't work, requires access permission, or leads to an empty/placeholder document","- The diagram shows fewer than 5 distinct data entities, or only uses generic placeholder names without real data types","- There's no clear indication of which data is stored at organization vs user level (no labels, groupings, or explanations)","- The document is clearly a copied template with no customization (generic examples like \"User Table\", \"Admin Table\" with no specific fields or context)","- There are fewer than 3 explained retrieval scenarios, or the explanations don't specify where data comes from (org vs user level)"]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 68,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-13', $tj$Set Up Secure Tenant Authentication$tj$, $tj$Enable login access that protects each customer's data separately$tj$,
   $tj$# Set Up Secure Tenant Authentication

## Task Description
Implement a login system that isolates each customer's data so users can only access information belonging to their organization.

## Requirements
- Each user must authenticate with credentials (email/password, SSO, or similar)
- System must associate each user with a specific tenant/organization ID
- Users can only query/view data that matches their tenant ID
- Must prevent cross-tenant data access (User A from Company X cannot see Company Y's data)
- Login system must use industry-standard security (hashed passwords, HTTPS, etc.)

## Evidence Required
- URL to documentation showing your authentication setup and tenant isolation logic
- Screenshot or video demonstrating two users from different organizations logging in and seeing only their own data$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. Does the documentation URL work and show an authentication system with tenant/organization isolation?
2. Does the documentation clearly explain how users are assigned to a tenant/organization (e.g., tenant_id, organization_id, workspace_id)?
3. Does the documentation show that data queries are filtered by tenant (e.g., WHERE tenant_id = current_user.tenant_id)?
4. Can you see evidence of actual authentication (login form, auth endpoints, session management, or SSO configuration)?
5. Is there a demo/screenshot/video showing at least 2 different users logging in and seeing different data based on their tenant?

**Reject if:**

- The documentation is just placeholder text, a TODO list, or theoretical description without actual implementation
- No evidence of tenant/organization isolation in the data layer (just having login isn't enough - must show data separation)
- The "different tenants" demo shows the same data for both users, or just different UI labels without actual data differences
- Documentation is a link to generic tutorial/article/template that isn't their own implementation
- Only shows a login form without explaining how tenant data isolation works behind it$tj$,
   $tj$[{"category":"What to evaluate","points":["1. Does the documentation URL work and show an authentication system with tenant/organization isolation?","2. Does the documentation clearly explain how users are assigned to a tenant/organization (e.g., tenant_id, organization_id, workspace_id)?","3. Does the documentation show that data queries are filtered by tenant (e.g., WHERE tenant_id = current_user.tenant_id)?","4. Can you see evidence of actual authentication (login form, auth endpoints, session management, or SSO configuration)?","5. Is there a demo/screenshot/video showing at least 2 different users logging in and seeing different data based on their tenant?"]},{"category":"Reject if","points":["- The documentation is just placeholder text, a TODO list, or theoretical description without actual implementation","- No evidence of tenant/organization isolation in the data layer (just having login isn't enough - must show data separation)","- The \"different tenants\" demo shows the same data for both users, or just different UI labels without actual data differences","- Documentation is a link to generic tutorial/article/template that isn't their own implementation","- Only shows a login form without explaining how tenant data isolation works behind it"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 4,
   140, 112, true, 'team', true,
   false, 7, false, 69,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-14', $tj$Establish Your Brand's Visual Guidelines$tj$, $tj$Create visual guidelines documenting your brand's colors, fonts, and design standards.$tj$,
   $tj$# Establish Your Brand's Visual Guidelines

## Task Description
Create a visual brand guidelines document that defines your brand's colors, typography, logo usage, and design standards.

## Requirements
- Must include at least 3 brand colors with exact hex codes specified
- Must specify at least 2 fonts (one for headers, one for body text) with usage rules
- Must include logo specifications with clear dos and don'ts (minimum 3 of each)
- Must define spacing, sizing, or layout standards with specific measurements
- Generic templates filled with placeholder content do NOT count

## Evidence Required
- URL to your visual guidelines document (Google Doc, Figma, PDF, or similar)
- Document must be publicly viewable or accessible via the link$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document include at least 3 brand colors with exact hex codes?** (Look for format like #FFFFFF or #000000 - not just color names like "blue")

2. **Are at least 2 fonts specified with clear usage rules?** (Should state which font for headers and which for body text, not just list font names)

3. **Does it contain logo usage guidelines with minimum 3 dos AND 3 don'ts?** (Must have both - examples: "Do maintain clear space" / "Don't rotate the logo")

4. **Are there specific measurements for spacing, sizing, or layout standards?** (Look for actual numbers: pixels, points, percentages, or ratios - not vague terms like "large" or "small")

5. **Is the document publicly accessible?** (Click the link yourself - can you view it without requesting access?)

6. **Does the content appear customized for an actual brand?** (Should have a real brand name and custom design choices - not generic placeholder text like "Your Brand Here" or "Company Name")

**Reject if:**

- The document is a blank or mostly empty template with placeholder content (like "Insert color here" or "Brand Name")
- Hex codes are missing for the colors (only color names provided)
- No specific font usage rules are given (just font names listed without explaining where to use them)
- Fewer than 3 dos OR fewer than 3 don'ts for logo usage
- No actual measurements provided for spacing/sizing (only descriptive words like "medium padding")
- The link requires access permission or doesn't work
- The document appears to be copied directly from a template without customization$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document include at least 3 brand colors with exact hex codes?** (Look for format like #FFFFFF or #000000 - not just color names like \"blue\")","2. **Are at least 2 fonts specified with clear usage rules?** (Should state which font for headers and which for body text, not just list font names)","3. **Does it contain logo usage guidelines with minimum 3 dos AND 3 don'ts?** (Must have both - examples: \"Do maintain clear space\" / \"Don't rotate the logo\")","4. **Are there specific measurements for spacing, sizing, or layout standards?** (Look for actual numbers: pixels, points, percentages, or ratios - not vague terms like \"large\" or \"small\")","5. **Is the document publicly accessible?** (Click the link yourself - can you view it without requesting access?)","6. **Does the content appear customized for an actual brand?** (Should have a real brand name and custom design choices - not generic placeholder text like \"Your Brand Here\" or \"Company Name\")"]},{"category":"Reject if","points":["- The document is a blank or mostly empty template with placeholder content (like \"Insert color here\" or \"Brand Name\")","- Hex codes are missing for the colors (only color names provided)","- No specific font usage rules are given (just font names listed without explaining where to use them)","- Fewer than 3 dos OR fewer than 3 don'ts for logo usage","- No actual measurements provided for spacing/sizing (only descriptive words like \"medium padding\")","- The link requires access permission or doesn't work","- The document appears to be copied directly from a template without customization"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 6,
   160, 128, true, 'team', true,
   false, 7, false, 70,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-15', $tj$Apply Brand Guidelines to New Product Design$tj$, $tj$Use AI tools to apply your brand guidelines consistently to a new product design.$tj$,
   $tj$# Apply Brand Guidelines to New Product Design

## Task Description
Apply your existing brand guidelines to a new product design, ensuring consistent use of colors, typography, spacing, and visual elements. You can build it with AI tools: give the tool your brand guidelines and ask it to design or build the new feature, page or component in your brand (for example Claude, v0, Lovable, Bolt or Figma Make). Then check the result and fix anything that doesn't match your guidelines.

## Requirements
- Must use at least 3 core elements from your brand guidelines (e.g., color palette, typography, logo usage, spacing system, iconography)
- Design must be for a new product feature, page, or component not previously designed
- You may use AI tools to create the design; if you do, list the tools and the main prompts you used
- Must include side-by-side comparison showing the brand guideline reference and your application
- Generic templates or stock designs do NOT count - must be custom work for your product
- Design must be production-ready (not sketches or rough drafts)

## Evidence Required
- Document URL containing: your new design, the specific brand guidelines used, and before/after or reference comparison
- Document must clearly label which brand guideline elements were applied where
- If you used AI tools: the tools and main prompts used$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show a side-by-side comparison?** Check that you can see both the brand guideline reference AND the new design application together (can be screenshots, image grid, or annotated mockups).

2. **Are at least 3 specific brand elements clearly identified and applied?** Look for labeled/mentioned elements like: color codes, font families, spacing values, logo variations, icon styles, or other specific guideline components. They must be explicitly called out, not just present.

3. **Is this a NEW product design (not existing)?** The design should be for a new feature, page, or component. It should NOT be an existing product screen or a redesign of something already built.

4. **Is the design production-ready and custom?** Check that it's a polished, detailed design (not sketches, wireframes, or rough drafts) and clearly made for their specific product (not a generic template or stock design that could work for any company). Designs made with AI tools are fine, as long as they follow the brand guidelines.

5. **Can you identify the actual product/company?** The design should show specific product features, real copy, or branded elements that make it clear this is custom work for a real product (not placeholder content like "Lorem ipsum" or "Company Name Here").

6. **If AI tools were used, are they listed?** Are the tools and main prompts named?

**Reject if:**

- The submission only shows the design OR only shows brand guidelines (no comparison/reference shown together)
- Fewer than 3 brand guideline elements are identified or it's unclear which guidelines were applied
- It's clearly a generic template, stock design, or example not tied to a real product
- AI output was used as-is and doesn't match the brand guidelines (wrong colors, fonts or logo)
- The design is just wireframes, sketches, rough concepts, or low-fidelity mockups
- The document is a broken link, requires special access/login you don't have, or doesn't load
- It's obviously an existing/live product screen being passed off as new (try reverse image searching if suspicious)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show a side-by-side comparison?** Check that you can see both the brand guideline reference AND the new design application together (can be screenshots, image grid, or annotated mockups).","2. **Are at least 3 specific brand elements clearly identified and applied?** Look for labeled/mentioned elements like: color codes, font families, spacing values, logo variations, icon styles, or other specific guideline components. They must be explicitly called out, not just present.","3. **Is this a NEW product design (not existing)?** The design should be for a new feature, page, or component. It should NOT be an existing product screen or a redesign of something already built.","4. **Is the design production-ready and custom?** Check that it's a polished, detailed design (not sketches, wireframes, or rough drafts) and clearly made for their specific product (not a generic template or stock design that could work for any company). Designs made with AI tools are fine, as long as they follow the brand guidelines.","5. **Can you identify the actual product/company?** The design should show specific product features, real copy, or branded elements that make it clear this is custom work for a real product (not placeholder content like \"Lorem ipsum\" or \"Company Name Here\").","6. **If AI tools were used, are they listed?** Are the tools and main prompts named?"]},{"category":"Reject if","points":["- The submission only shows the design OR only shows brand guidelines (no comparison/reference shown together)","- Fewer than 3 brand guideline elements are identified or it's unclear which guidelines were applied","- It's clearly a generic template, stock design, or example not tied to a real product","- AI output was used as-is and doesn't match the brand guidelines (wrong colors, fonts or logo)","- The design is just wireframes, sketches, rough concepts, or low-fidelity mockups","- The document is a broken link, requires special access/login you don't have, or doesn't load","- It's obviously an existing/live product screen being passed off as new (try reverse image searching if suspicious)"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 3,
   130, 104, true, 'team', true,
   false, 7, false, 71,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-16', $tj$Define Your Data Protection Basics$tj$, $tj$Set up privacy policies and document how you'll protect customer data safely.$tj$,
   $tj$# Define Your Data Protection Basics

## Task Description
Create and publish a privacy policy that documents how you collect, store, and protect customer data for your startup.

## Requirements
- Privacy policy must be publicly accessible via a URL (no Google Docs view-only links)
- Must cover at minimum: what data you collect, how you store it, how you protect it, and how users can request deletion
- Must be specific to your actual startup and product (generic templates without customization don't count)
- Must be at least 500 words in length
- Cannot be entirely AI-generated without review (must reflect your actual data practices)

## Evidence Required
- URL to your published privacy policy (must be live and accessible)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the privacy policy publicly accessible?** Click the provided URL - does it load without requiring login or special permissions? (Reject Google Docs view-only links)
2. **Does it cover all 4 required sections?** Read through and confirm it includes: (a) what data is collected, (b) how data is stored, (c) how data is protected, and (d) how users can request deletion
3. **Is it customized to their actual startup?** Does the policy mention their specific product/startup name and relevant features? (Not just "our company" or "the app")
4. **Is it at least 500 words?** Copy the policy text into a word counter tool (like wordcounter.net) - does it meet the minimum length?
5. **Does it appear to reflect real practices?** Does the policy discuss specific, concrete data practices rather than only vague generic statements like "we take security seriously"?

**Reject if:**

- The URL doesn't work, requires login/password, or is a Google Docs view-only link
- Missing any of the 4 required sections (data collection, storage, protection, deletion requests)
- The policy is clearly a generic template with no customization (no startup name mentioned, only placeholder text like "Company Name" or "our service")
- Word count is under 500 words
- The entire policy is obviously copy-pasted AI output with zero relevance to their actual product (e.g., mentions features they don't have, wrong industry)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the privacy policy publicly accessible?** Click the provided URL - does it load without requiring login or special permissions? (Reject Google Docs view-only links)","2. **Does it cover all 4 required sections?** Read through and confirm it includes: (a) what data is collected, (b) how data is stored, (c) how data is protected, and (d) how users can request deletion","3. **Is it customized to their actual startup?** Does the policy mention their specific product/startup name and relevant features? (Not just \"our company\" or \"the app\")","4. **Is it at least 500 words?** Copy the policy text into a word counter tool (like wordcounter.net) - does it meet the minimum length?","5. **Does it appear to reflect real practices?** Does the policy discuss specific, concrete data practices rather than only vague generic statements like \"we take security seriously\"?"]},{"category":"Reject if","points":["- The URL doesn't work, requires login/password, or is a Google Docs view-only link","- Missing any of the 4 required sections (data collection, storage, protection, deletion requests)","- The policy is clearly a generic template with no customization (no startup name mentioned, only placeholder text like \"Company Name\" or \"our service\")","- Word count is under 500 words","- The entire policy is obviously copy-pasted AI output with zero relevance to their actual product (e.g., mentions features they don't have, wrong industry)"]}]$tj$::jsonb,
   'legal-finance', 'low', 1, 6,
   110, 88, true, 'team', true,
   false, 7, false, 72,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-17', $tj$Draft Your Legal Business Documents$tj$, $tj$Set up legal protections by drafting T&Cs and privacy policy$tj$,
   $tj$# Draft Your Legal Business Documents

## Task Description
Create and publish Terms & Conditions and Privacy Policy documents for your startup's website or product.

## Requirements
- Must include both a Terms & Conditions document AND a Privacy Policy document
- Each document must be at least 500 words
- Documents must be specific to your actual startup (generic templates with no customization do NOT count)
- Must be publicly accessible on your website or product platform
- Documents must include your actual company/product name and contact information

## Evidence Required
- URL where both documents are published and accessible
- Documents must be live and viewable at the submitted URL$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. Does the submitted URL load and display legal documents publicly (without requiring login or password)?
2. Are BOTH a Terms & Conditions AND a Privacy Policy document present and clearly labeled at the URL or linked website?
3. Do the documents include the student's specific startup/product name (not just generic placeholder text like "Company Name" or "[Your Company]")?
4. Is each document at least 500 words long? (Copy a document into a word counter tool like wordcounter.net to verify)
5. Do the documents include actual contact information (email, address, or company details) rather than placeholder text like "[INSERT EMAIL]"?

**Reject if:**

- Only one document is provided (both T&Cs AND Privacy Policy are required)
- The URL is broken, requires login, or documents are not publicly viewable
- Documents are clearly unmodified templates with generic placeholders like "Company Name," "[Your Business]," or "INSERT_DETAILS_HERE"
- Either document is under 500 words
- No specific company/product name or contact information is included anywhere in the documents$tj$,
   $tj$[{"category":"What to evaluate","points":["1. Does the submitted URL load and display legal documents publicly (without requiring login or password)?","2. Are BOTH a Terms & Conditions AND a Privacy Policy document present and clearly labeled at the URL or linked website?","3. Do the documents include the student's specific startup/product name (not just generic placeholder text like \"Company Name\" or \"[Your Company]\")?","4. Is each document at least 500 words long? (Copy a document into a word counter tool like wordcounter.net to verify)","5. Do the documents include actual contact information (email, address, or company details) rather than placeholder text like \"[INSERT EMAIL]\"?"]},{"category":"Reject if","points":["- Only one document is provided (both T&Cs AND Privacy Policy are required)","- The URL is broken, requires login, or documents are not publicly viewable","- Documents are clearly unmodified templates with generic placeholders like \"Company Name,\" \"[Your Business],\" or \"INSERT_DETAILS_HERE\"","- Either document is under 500 words","- No specific company/product name or contact information is included anywhere in the documents"]}]$tj$::jsonb,
   'legal-finance', 'low', 1, 6,
   110, 88, true, 'team', true,
   false, 7, false, 73,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-18', $tj$Ship Your Working MVP$tj$, $tj$Build and launch your minimum viable product with core features working.$tj$,
   $tj$# Ship Your Working MVP

## Task Description
Build and launch a minimum viable product with at least one core feature that users can access and use online.

## Requirements
- Product must be publicly accessible via a live URL (no localhost or local files)
- At least one core feature must be functional and usable by anyone with the link
- Template sites without customization do NOT count (e.g., unchanged WordPress themes, unmodified no-code templates)
- Landing pages without functional features do NOT count

## Evidence Required
- Live URL to your deployed MVP
- Brief explanation (2-3 sentences) of what core feature works and how to test it
- Screenshot with dates of first deployment versus deployment of final MVP version$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there a live, publicly accessible URL?** - Click the link. Does it load a working website (not a localhost URL, not a "site not found" error)?

2. **Does the product have at least one functional feature?** - Follow the student's testing instructions. Can you actually DO something (submit a form, use a tool, interact with functionality) - not just read text?

3. **Is this a custom-built MVP, not a template?** - Does the product appear to be built for a specific purpose (not an unchanged WordPress theme, unmodified Carrd template, or generic no-code template with just text swapped)?

4. **Did the student explain what works and how to test it?** - Is there a 2-3 sentence explanation telling you which feature to try and how?

5. **Does the feature actually work when you test it?** - Try using the feature as described. Does it respond, process, or produce a result (even if simple)?

**Reject if:**

- The URL doesn't work or requires login credentials/special access
- It's only a landing page with text and no interactive functionality
- It's clearly an unmodified template (check footer credits, generic placeholder content, default template styling)
- The "feature" is just a mailto link, external link, or contact form that goes nowhere
- No explanation provided of what to test or how to use it
- The feature is completely broken (buttons don't work, forms error out, nothing happens)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there a live, publicly accessible URL?** - Click the link. Does it load a working website (not a localhost URL, not a \"site not found\" error)?","2. **Does the product have at least one functional feature?** - Follow the student's testing instructions. Can you actually DO something (submit a form, use a tool, interact with functionality) - not just read text?","3. **Is this a custom-built MVP, not a template?** - Does the product appear to be built for a specific purpose (not an unchanged WordPress theme, unmodified Carrd template, or generic no-code template with just text swapped)?","4. **Did the student explain what works and how to test it?** - Is there a 2-3 sentence explanation telling you which feature to try and how?","5. **Does the feature actually work when you test it?** - Try using the feature as described. Does it respond, process, or produce a result (even if simple)?"]},{"category":"Reject if","points":["- The URL doesn't work or requires login credentials/special access","- It's only a landing page with text and no interactive functionality","- It's clearly an unmodified template (check footer credits, generic placeholder content, default template styling)","- The \"feature\" is just a mailto link, external link, or contact form that goes nowhere","- No explanation provided of what to test or how to use it","- The feature is completely broken (buttons don't work, forms error out, nothing happens)"]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 40,
   550, 440, true, 'team', true,
   false, 7, true, 74,
   array['stage-3', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-19', $tj$Set Up Production Log Monitoring System$tj$, $tj$Track errors and system performance in your production environment$tj$,
   $tj$# Set Up Production Log Monitoring System

## Task Description
Configure a log monitoring system that tracks errors and performance metrics in your production environment.

## Requirements
- Must monitor at least one production application or service
- Must capture and display error logs with timestamps and error types
- Must track at least 2 performance metrics (e.g., response time, CPU usage, memory usage)
- Must include alerting capability that triggers on errors or threshold breaches
- Local development or staging environments do NOT count - must be production

## Evidence Required
- Link to documentation showing your monitoring setup (dashboard screenshots, configuration files, or setup guide)
- Screenshot of your monitoring dashboard displaying live production data with visible timestamps from the last 24 hours$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there a link to documentation?** Does the submission include a accessible document/page showing the monitoring setup (dashboard screenshots, configuration, or setup guide)?

2. **Are production logs visible?** Can you see actual log data with timestamps from the last 24 hours (not sample/demo data)?

3. **Are errors being tracked?** Does the documentation show error logs with error types/messages and timestamps?

4. **Are 2+ performance metrics shown?** Can you identify at least 2 different metrics being monitored (examples: response time, CPU %, memory usage, request count, database queries)?

5. **Is alerting configured?** Is there evidence of alert rules or notification settings (even if just shown in configuration - doesn't need to show actual alerts firing)?

**Reject if:**

- The documentation link is inaccessible, private, or returns an error
- Timestamps shown are older than 24 hours (suggesting abandoned/test setup)
- Only shows tutorial screenshots, demo data, or example dashboards from a monitoring tool's website
- Only monitors localhost, development environment, or explicitly states "staging/dev/test"
- Shows only 1 or zero performance metrics
- No error logging capability visible anywhere in the documentation
- Submission is just a link to a monitoring tool's homepage or pricing page without actual setup$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there a link to documentation?** Does the submission include a accessible document/page showing the monitoring setup (dashboard screenshots, configuration, or setup guide)?","2. **Are production logs visible?** Can you see actual log data with timestamps from the last 24 hours (not sample/demo data)?","3. **Are errors being tracked?** Does the documentation show error logs with error types/messages and timestamps?","4. **Are 2+ performance metrics shown?** Can you identify at least 2 different metrics being monitored (examples: response time, CPU %, memory usage, request count, database queries)?","5. **Is alerting configured?** Is there evidence of alert rules or notification settings (even if just shown in configuration - doesn't need to show actual alerts firing)?"]},{"category":"Reject if","points":["- The documentation link is inaccessible, private, or returns an error","- Timestamps shown are older than 24 hours (suggesting abandoned/test setup)","- Only shows tutorial screenshots, demo data, or example dashboards from a monitoring tool's website","- Only monitors localhost, development environment, or explicitly states \"staging/dev/test\"","- Shows only 1 or zero performance metrics","- No error logging capability visible anywhere in the documentation","- Submission is just a link to a monitoring tool's homepage or pricing page without actual setup"]}]$tj$::jsonb,
   'product-foundation', 'urgent', 1, 8,
   280, 224, true, 'team', true,
   false, 7, false, 75,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-20', $tj$Make Your Product Mobile-Friendly$tj$, $tj$Test and optimize your product to work smoothly on phones and tablets.$tj$,
   $tj$# Make Your Product Mobile-Friendly

## Task Description
Test your product on mobile devices and fix any issues to ensure it works smoothly on phones and tablets.

## Requirements
- Test on at least 2 different mobile devices (one phone and one tablet, or iOS and Android)
- All core features must be functional on mobile (buttons clickable, forms submittable, content readable)
- Pages must load within 5 seconds on mobile
- No horizontal scrolling required - content must fit screen width
- Text must be readable without zooming (minimum 16px font for body text)
- Testing on desktop with browser resize tools does NOT count

## Evidence Required
- Document showing before/after screenshots from actual mobile devices
- List of issues found and how you fixed each one
- Screenshots or video demonstrating that core features work on mobile$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there screenshots from at least 2 real mobile devices?** Look for device frames, mobile browser UI, or clear indicators it's not just a resized desktop browser. Phone AND tablet (or iOS AND Android) must both be shown.

2. **Does the document show "before" screenshots with actual problems?** There should be clear evidence of mobile issues that existed (broken layout, tiny text, horizontal scrolling, broken buttons, etc.)

3. **Does the document list specific issues found and explain the fix for each one?** Each problem shown in "before" screenshots should have a corresponding explanation of what was done to fix it.

4. **Are there "after" screenshots or a video showing core features actually working?** You should see evidence of buttons being clicked, forms being filled, navigation working - not just static screenshots of pages.

5. **Does the evidence come from the student's actual product?** Check if the URL or product shown matches what they're supposed to be working on (check their profile or previous submissions if needed).

**Reject if:**

- Screenshots are clearly from desktop browser resize tools (no mobile browser UI, perfect pixel dimensions, mouse cursor visible)
- Only 1 device type shown, or same device used twice
- No "before" state shown - only "after" screenshots with no proof problems existed
- Generic mobile testing tool screenshots without their actual product
- Document is just text descriptions with no visual evidence
- Screenshots show a different product/website than the student is building$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there screenshots from at least 2 real mobile devices?** Look for device frames, mobile browser UI, or clear indicators it's not just a resized desktop browser. Phone AND tablet (or iOS AND Android) must both be shown.","2. **Does the document show \"before\" screenshots with actual problems?** There should be clear evidence of mobile issues that existed (broken layout, tiny text, horizontal scrolling, broken buttons, etc.)","3. **Does the document list specific issues found and explain the fix for each one?** Each problem shown in \"before\" screenshots should have a corresponding explanation of what was done to fix it.","4. **Are there \"after\" screenshots or a video showing core features actually working?** You should see evidence of buttons being clicked, forms being filled, navigation working - not just static screenshots of pages.","5. **Does the evidence come from the student's actual product?** Check if the URL or product shown matches what they're supposed to be working on (check their profile or previous submissions if needed)."]},{"category":"Reject if","points":["- Screenshots are clearly from desktop browser resize tools (no mobile browser UI, perfect pixel dimensions, mouse cursor visible)","- Only 1 device type shown, or same device used twice","- No \"before\" state shown - only \"after\" screenshots with no proof problems existed","- Generic mobile testing tool screenshots without their actual product","- Document is just text descriptions with no visual evidence","- Screenshots show a different product/website than the student is building"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 4,
   140, 112, true, 'team', true,
   false, 7, false, 76,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-21', $tj$Turbocharge Your Site to 85+ PageSpeed Score$tj$, $tj$Improve your website's loading speed to meet performance standards$tj$,
   $tj$# Turbocharge Your Site to 85+ PageSpeed Score

## Task Description
Optimize your website to achieve a PageSpeed Insights score of 85 or higher on mobile.

## Requirements
- Must score 85+ on Google PageSpeed Insights for mobile devices
- The website must be a real project (personal site, startup site, or client site)
- Test scores from practice/demo sites do NOT count
- Must maintain the score for at least 24 hours (will be re-tested)
- Site must be publicly accessible with a valid domain or subdomain

## Evidence Required
- URL to your optimized website
- Screenshot of Google PageSpeed Insights showing your mobile score of 85+$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the PageSpeed score 85 or higher on mobile?** - Go to https://pagespeed.web.dev/, paste the submitted URL, run the test yourself, and check if the mobile score shows 85+
2. **Is the website a real project with actual content?** - Does the site have genuine content (multiple pages, real text, images) that indicates it's a working website, not just a test page or "Hello World"?
3. **Does the site have a proper domain or subdomain?** - Is it hosted on a real domain (like example.com or project.example.com), not just localhost, a PageSpeed test URL, or a temporary placeholder?
4. **Is the site publicly accessible?** - Can you open and browse the website normally without getting errors, password prompts, or "under construction" pages?
5. **Does the submitted URL match the URL being tested?** - Is the student claiming credit for a website they actually control (check footer, about page, or content for signs of ownership)?

**Reject if:**

- The PageSpeed score is below 85 when you test it yourself on mobile
- The website is clearly a demo/practice site (e.g., "PageSpeed Test Site", default templates with Lorem Ipsum, single-page tests)
- The site is just a static page with minimal content created only to pass PageSpeed tests
- The URL doesn't work or returns errors when you try to visit it
- The student submitted someone else's website (famous sites, obvious established companies they don't own)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the PageSpeed score 85 or higher on mobile?** - Go to https://pagespeed.web.dev/, paste the submitted URL, run the test yourself, and check if the mobile score shows 85+","2. **Is the website a real project with actual content?** - Does the site have genuine content (multiple pages, real text, images) that indicates it's a working website, not just a test page or \"Hello World\"?","3. **Does the site have a proper domain or subdomain?** - Is it hosted on a real domain (like example.com or project.example.com), not just localhost, a PageSpeed test URL, or a temporary placeholder?","4. **Is the site publicly accessible?** - Can you open and browse the website normally without getting errors, password prompts, or \"under construction\" pages?","5. **Does the submitted URL match the URL being tested?** - Is the student claiming credit for a website they actually control (check footer, about page, or content for signs of ownership)?"]},{"category":"Reject if","points":["- The PageSpeed score is below 85 when you test it yourself on mobile","- The website is clearly a demo/practice site (e.g., \"PageSpeed Test Site\", default templates with Lorem Ipsum, single-page tests)","- The site is just a static page with minimal content created only to pass PageSpeed tests","- The URL doesn't work or returns errors when you try to visit it","- The student submitted someone else's website (famous sites, obvious established companies they don't own)"]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 77,
   array['stage-3'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-22', $tj$Launch your product into production$tj$, $tj$Get your product live and add a buy button with a free trial offer to prove customers want to purchase.$tj$,
   $tj$# Launch your product into production

## Task Description
Deploy your product to a live environment where real customers can access it. Add a purchase button with a clear price. When a customer presses it, offer them a free trial. Every press shows that someone is willing to buy, even before you take real payments.

## Requirements
- Product must be accessible via a public URL (not localhost or development environment)
- Show at least one product, plan or service with a clear price
- Add a purchase button (e.g., "Buy now", "Subscribe", "Get started for $X") next to the price
- After the button is pressed, show a free trial offer the customer can accept (e.g., "Start your free 14-day trial")
- Track how many visitors see the price, press the button and accept the free trial (e.g., with Google Analytics, PostHog, Plausible or a simple counter)
- Product must be live for at least 24 hours before submission
- Optional: a working payment system that accepts real transactions (e.g., Stripe, Lemon Squeezy, Paddle)

## Evidence Required
- Public URL to your live product
- Screenshots of the price with the purchase button and of the free trial offer shown after the button is pressed
- Numbers from your tracking: visitors, button presses and free trial sign-ups
- Optional: screenshot of your payment processor dashboard in live mode (sensitive details can be redacted)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the product publicly accessible?** - Click the provided URL. Does it load a real product (not a "coming soon" page, localhost, or error page)?

2. **Is there a price with a purchase button?** - Is at least one product, plan or service shown with a clear price and a button to buy it?

3. **Does the button lead to a free trial offer?** - Press the button (don't pay). Does it show a free trial the customer can accept?

4. **Is purchase intent measured?** - Are there numbers for visitors, button presses and free trial sign-ups?

5. **Does it look production-ready?** - Is the site complete enough for real customers? (Has branding, product descriptions, and doesn't look like a template/demo)

6. **Optional: is a payment processor live?** - If a payment dashboard screenshot is provided, does it show "Live mode" or "Production" (not "Test mode" or "Sandbox")? Missing payments are NOT a reason to reject.

**Reject if:**

- The URL doesn't work or leads to a development environment (localhost, staging subdomain, or password-protected page)
- There is no price or no purchase button (just "example product" or placeholder content)
- Pressing the button does nothing, or there is no free trial offer after it
- No tracking numbers for button presses and free trial sign-ups, or the numbers look made up
- The submission was made less than 24 hours after the product went live (check domain age tools if suspicious, or ask submitter to resubmit after 24h)
- It's clearly a practice/tutorial store (like Shopify example stores, template demos, or educational sandbox sites)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the product publicly accessible?** - Click the provided URL. Does it load a real product (not a \"coming soon\" page, localhost, or error page)?","2. **Is there a price with a purchase button?** - Is at least one product, plan or service shown with a clear price and a button to buy it?","3. **Does the button lead to a free trial offer?** - Press the button (don't pay). Does it show a free trial the customer can accept?","4. **Is purchase intent measured?** - Are there numbers for visitors, button presses and free trial sign-ups?","5. **Does it look production-ready?** - Is the site complete enough for real customers? (Has branding, product descriptions, and doesn't look like a template/demo)","6. **Optional: is a payment processor live?** - If a payment dashboard screenshot is provided, does it show \"Live mode\" or \"Production\" (not \"Test mode\" or \"Sandbox\")? Missing payments are NOT a reason to reject."]},{"category":"Reject if","points":["- The URL doesn't work or leads to a development environment (localhost, staging subdomain, or password-protected page)","- There is no price or no purchase button (just \"example product\" or placeholder content)","- Pressing the button does nothing, or there is no free trial offer after it","- No tracking numbers for button presses and free trial sign-ups, or the numbers look made up","- The submission was made less than 24 hours after the product went live (check domain age tools if suspicious, or ask submitter to resubmit after 24h)","- It's clearly a practice/tutorial store (like Shopify example stores, template demos, or educational sandbox sites)"]}]$tj$::jsonb,
   'product-foundation', 'urgent', 1, 8,
   280, 224, true, 'team', true,
   false, 7, true, 78,
   array['stage-3', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S3-23', $tj$3. Achievement: MVP Launched$tj$, $tj$Prove the smallest version of your product is live and used by real people.$tj$,
   $tj$# 3. Achievement: MVP Launched

## What this achievement proves
The smallest version of your product that delivers the core value is live, and real users outside your team are using it.

## Requirements
- Mandatory stage tasks completed: Define MVP Core Features From Top Customer Pain, Ship Your Working MVP, Launch Your Product Into Production
- 1-3 core features, each linked to a validated customer pain
- The MVP is publicly available (not localhost or a prototype)
- At least 10 real users outside the team have used it (not friends, family or classmates)

## Evidence Required
- List of core features and the customer pain each one solves
- Live URL (or app store link)
- Demo video (1-3 minutes) showing the core flow
- Proof of real usage: analytics or user list showing at least 10 external users
- Document URL with all items above$tj$,
   $tj$## Review Instructions (StartSchool)

**What to evaluate:**

1. **Is it live?** Does the URL open a working product?
2. **Does the demo show the core value?** Does the video show the main feature working end to end?
3. **Are features tied to pain?** Is each core feature linked to a validated customer problem?
4. **Have 10+ real users used it?** Is there analytics or a user list showing at least 10 people from outside the team?

**Reject if:**

- The link is broken, password-protected or only a prototype / mockup
- The demo does not show the core flow working
- Fewer than 10 external users, or the users are teammates, friends or family$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is it live?** Does the URL open a working product?","2. **Does the demo show the core value?** Does the video show the main feature working end to end?","3. **Are features tied to pain?** Is each core feature linked to a validated customer problem?","4. **Have 10+ real users used it?** Is there analytics or a user list showing at least 10 people from outside the team?"]},{"category":"Reject if","points":["- The link is broken, password-protected or only a prototype / mockup","- The demo does not show the core flow working","- Fewer than 10 external users, or the users are teammates, friends or family"]}]$tj$::jsonb,
   'product-foundation', 'urgent', 1, 0,
   200, 160, true, 'team', true,
   false, 7, true, 79,
   array['stage-3', 'mandatory', 'stage-achievement'], (select id from public.achievements where context = 'team' and active and stage_number = 3));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-01', $tj$Set Up and Verify Your Checkout Process$tj$, $tj$Test your payment system end-to-end and share working checkout link$tj$,
   $tj$# Set Up and Verify Your Checkout Process

## Task Description
Create a functional checkout page where customers can complete a test purchase, then submit the link for verification.

## Requirements
- Payment form must include minimum fields: product/service name, price, and payment method input
- Must complete at least one successful test transaction that processes from start to confirmation
- Static mockups, design files, or broken links do NOT count
- Checkout must be for your actual product/service (not a generic example)

## Evidence Required
- Working URL to your checkout page
- Screenshot of a completed test transaction confirmation page showing successful payment$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the checkout form include all required fields?** Check that the page displays: product/service name, price, and a payment method input field (credit card form, PayPal, Stripe, etc.)

2. **Is this for a real product/service (not a generic example)?** Does the checkout show a specific product/service with a real business name (not "Example Product" or "Test Store")?

3. **Did they submit a confirmation screenshot?** Is there a screenshot showing a completed test transaction with a success/confirmation message?

4. **Does the confirmation prove a complete transaction?** Does the screenshot show evidence of payment processing (order number, confirmation message, receipt, or "payment successful" status)?

**Reject if:**

- The link requires login credentials or returns an error/404 page
- The page is just a design mockup, Figma file, or non-functional prototype (buttons don't work)
- The checkout shows dummy/placeholder text like "Your Product Here" or "Company Name" instead of their actual business
- No confirmation screenshot is provided, or the screenshot only shows the checkout form (not a completed transaction)
- The screenshot is clearly fake/edited, or shows a confirmation for a completely different product than what's on the checkout page$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the checkout form include all required fields?** Check that the page displays: product/service name, price, and a payment method input field (credit card form, PayPal, Stripe, etc.)","2. **Is this for a real product/service (not a generic example)?** Does the checkout show a specific product/service with a real business name (not \"Example Product\" or \"Test Store\")?","3. **Did they submit a confirmation screenshot?** Is there a screenshot showing a completed test transaction with a success/confirmation message?","4. **Does the confirmation prove a complete transaction?** Does the screenshot show evidence of payment processing (order number, confirmation message, receipt, or \"payment successful\" status)?"]},{"category":"Reject if","points":["- The link requires login credentials or returns an error/404 page","- The page is just a design mockup, Figma file, or non-functional prototype (buttons don't work)","- The checkout shows dummy/placeholder text like \"Your Product Here\" or \"Company Name\" instead of their actual business","- No confirmation screenshot is provided, or the screenshot only shows the checkout form (not a completed transaction)","- The screenshot is clearly fake/edited, or shows a confirmation for a completely different product than what's on the checkout page"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 3,
   130, 104, true, 'team', true,
   false, 7, false, 80,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-02', $tj$Choose 1-2 Launch Channels for Your Business$tj$, $tj$Identify and document your top 1-2 ways to reach first customers$tj$,
   $tj$# Choose 1-2 Launch Channels for Your Business

## Task Description
Select and document the 1-2 most promising marketing channels to reach your first customers.

## Requirements
- Choose between 1-2 specific channels (e.g., Reddit communities, LinkedIn outreach, Product Hunt, cold email, content marketing)
- Explain why each channel matches where your target customers spend time
- Define success metrics for each channel (e.g., "50 signups from Reddit in 2 weeks")
- Include concrete first actions for each channel (e.g., "Post in r/startups and r/entrepreneur on Monday")
- Generic channels like "social media" or "advertising" without specifics do NOT count

## Evidence Required
- Document (Google Doc, Notion, PDF) containing your chosen channels, reasoning, metrics, and first actions
- Document must be publicly accessible via the URL provided$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you open the document?** Click the provided URL - does it load without requiring login or access permission?

2. **Are 1-2 specific channels identified?** Does the document name exactly 1 or 2 concrete channels (like "Reddit r/startups community" or "LinkedIn DM outreach to SaaS founders") rather than generic categories like "social media" or "online ads"?

3. **Is there reasoning for each channel?** Does the student explain why they chose each channel based on where their target customers are (not just "it's popular")?

4. **Are there measurable success metrics?** Does each channel have a specific, numbered goal (like "50 signups" or "20 responses" or "500 views") with a timeframe?

5. **Are first actions concrete and specific?** Can you tell exactly what the student will do first for each channel (specific subreddits, LinkedIn groups, email lists, etc. - not just "start posting")?

**Reject if:**

- Document link requires login, permission request, or doesn't load
- Only generic channels listed ("social media", "advertising", "marketing") without specific platforms or communities
- Lists more than 2 channels (task requires focus on 1-2 only)
- No metrics included, or metrics are vague ("get more users", "increase awareness")
- Content is clearly AI-generated without personalization (reject if it reads like a template with no specific business context)
- Document is nearly empty (less than 150 words total) or missing any of the 4 required components (channels, reasoning, metrics, actions)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you open the document?** Click the provided URL - does it load without requiring login or access permission?","2. **Are 1-2 specific channels identified?** Does the document name exactly 1 or 2 concrete channels (like \"Reddit r/startups community\" or \"LinkedIn DM outreach to SaaS founders\") rather than generic categories like \"social media\" or \"online ads\"?","3. **Is there reasoning for each channel?** Does the student explain why they chose each channel based on where their target customers are (not just \"it's popular\")?","4. **Are there measurable success metrics?** Does each channel have a specific, numbered goal (like \"50 signups\" or \"20 responses\" or \"500 views\") with a timeframe?","5. **Are first actions concrete and specific?** Can you tell exactly what the student will do first for each channel (specific subreddits, LinkedIn groups, email lists, etc. - not just \"start posting\")?"]},{"category":"Reject if","points":["- Document link requires login, permission request, or doesn't load","- Only generic channels listed (\"social media\", \"advertising\", \"marketing\") without specific platforms or communities","- Lists more than 2 channels (task requires focus on 1-2 only)","- No metrics included, or metrics are vague (\"get more users\", \"increase awareness\")","- Content is clearly AI-generated without personalization (reject if it reads like a template with no specific business context)","- Document is nearly empty (less than 150 words total) or missing any of the 4 required components (channels, reasoning, metrics, actions)"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 6,
   260, 208, true, 'team', true,
   false, 7, true, 81,
   array['stage-4', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-03', $tj$Map Your Customer Funnel with Conversion Targets$tj$, $tj$Map each step from first contact to paying customer and set a conversion target for every step.$tj$,
   $tj$# Map Your Customer Funnel with Conversion Targets

## Task Description
Draw your customer funnel: every step a person goes through from first hearing about you to becoming an active (and paying) customer. For example: sees ad/post -> visits landing page -> signs up -> activates -> pays. For each step, set a conversion target based on research or benchmarks, then compare with your real numbers when you have them.

## Requirements
- At least 4 funnel steps, starting from your chosen acquisition channel(s)
- A conversion target (%) for each step, with a source or reason (industry benchmark, competitor data, your own test)
- Calculate how many people you need at the top of the funnel to get 20 active users
- Where real data exists, add actual numbers next to the targets
- Mark the step you expect to be the biggest bottleneck

## Evidence Required
- Funnel diagram or table with steps, targets, sources and actual numbers (if available)
- Calculation of top-of-funnel volume needed for 20 active users
- Note on the expected biggest bottleneck and how you will test it
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the funnel complete?** Are there at least 4 steps from channel to active/paying customer?
2. **Does every step have a target?** Is there a % target for each step with a source or reason?
3. **Is the math right?** Does the top-of-funnel calculation for 20 active users follow from the targets?
4. **Is a bottleneck named?** Does the team identify the weakest step and how they will test it?

**Reject if:**

- Fewer than 4 steps, or steps are generic and not linked to the team's channels
- Targets are missing or have no source / reason
- The calculation is missing or clearly wrong
- No bottleneck identified$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the funnel complete?** Are there at least 4 steps from channel to active/paying customer?","2. **Does every step have a target?** Is there a % target for each step with a source or reason?","3. **Is the math right?** Does the top-of-funnel calculation for 20 active users follow from the targets?","4. **Is a bottleneck named?** Does the team identify the weakest step and how they will test it?"]},{"category":"Reject if","points":["- Fewer than 4 steps, or steps are generic and not linked to the team's channels","- Targets are missing or have no source / reason","- The calculation is missing or clearly wrong","- No bottleneck identified"]}]$tj$::jsonb,
   'customer-acquisition', 'high', 1, 4,
   190, 152, true, 'team', true,
   false, 7, false, 82,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-04', $tj$Create Your Measurable Traction Strategy$tj$, $tj$Define your first 90 days: channels, reach goals, and conversion targets.$tj$,
   $tj$# Create Your Measurable Traction Strategy

## Task Description
Create a 90-day traction plan that specifies exactly which channels you'll use, how many people you'll reach, and what conversion rates you're targeting.

## Requirements
- Define 2-4 specific traction channels you will focus on (e.g., content marketing, paid ads, partnerships - not just "social media")
- Set measurable reach goals for each channel with specific numbers (e.g., "10,000 website visitors" not "increase traffic")
- Include conversion targets with percentages or numbers for each stage of your funnel (e.g., "5% email signup rate, 10% trial conversion")
- Break down activities by month (Month 1, Month 2, Month 3) with clear weekly or monthly milestones
- Generic plans copied from templates without specific numbers do NOT count

## Evidence Required
- Document link (Google Doc, Notion, PDF) containing your 90-day traction strategy
- Document must be publicly viewable or have access granted$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there 2-4 specific traction channels named?** (Must be concrete like "LinkedIn outreach", "Google Ads", "SEO blog posts" - NOT vague terms like "social media" or "marketing")

2. **Does each channel have a specific reach goal with actual numbers?** (e.g., "5,000 Instagram followers", "500 demo calls booked" - NOT "grow audience" or "increase reach")

3. **Are there conversion targets with percentages OR numbers?** (e.g., "3% click-through rate", "50 trial signups from 1,000 visitors" - must have at least 2 different conversion metrics across the funnel)

4. **Is the plan broken into Month 1, Month 2, and Month 3 with specific activities or milestones for each month?** (Must show what happens when, not just a general list)

5. **Can you open and read the document link?** (Click it yourself - it should load without requesting access)

**Reject if:**

- The document is private/locked or requests access when you click the link
- Traction channels are vague categories only (just says "social media", "ads", "content" without specifics)
- No actual numbers anywhere (only descriptions like "substantial growth" or "good conversion")
- It's clearly a generic template with placeholder text or example numbers (look for [INSERT], generic company names, or obvious copy-paste formatting)
- The plan is just one continuous list without any monthly breakdown or timeline structure$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there 2-4 specific traction channels named?** (Must be concrete like \"LinkedIn outreach\", \"Google Ads\", \"SEO blog posts\" - NOT vague terms like \"social media\" or \"marketing\")","2. **Does each channel have a specific reach goal with actual numbers?** (e.g., \"5,000 Instagram followers\", \"500 demo calls booked\" - NOT \"grow audience\" or \"increase reach\")","3. **Are there conversion targets with percentages OR numbers?** (e.g., \"3% click-through rate\", \"50 trial signups from 1,000 visitors\" - must have at least 2 different conversion metrics across the funnel)","4. **Is the plan broken into Month 1, Month 2, and Month 3 with specific activities or milestones for each month?** (Must show what happens when, not just a general list)","5. **Can you open and read the document link?** (Click it yourself - it should load without requesting access)"]},{"category":"Reject if","points":["- The document is private/locked or requests access when you click the link","- Traction channels are vague categories only (just says \"social media\", \"ads\", \"content\" without specifics)","- No actual numbers anywhere (only descriptions like \"substantial growth\" or \"good conversion\")","- It's clearly a generic template with placeholder text or example numbers (look for [INSERT], generic company names, or obvious copy-paste formatting)","- The plan is just one continuous list without any monthly breakdown or timeline structure"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 12,
   320, 256, true, 'team', true,
   false, 7, false, 83,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-05', $tj$Design Your Customer's Ideal Onboarding Path$tj$, $tj$Create a smooth first-time user experience that converts new customers into engaged ones.$tj$,
   $tj$# Design Your Customer's Ideal Onboarding Path

## Task Description
Create a documented onboarding flow that maps out each step a new customer takes from signup to their first value moment.

## Requirements
- Each step must specify the user action, what they see, and the outcome
- Must identify one clear "first value moment" (when user gets initial benefit)
- Must be for your actual startup/product idea (generic or hypothetical examples don't count)
- Flow must start at signup/registration and end at first value delivery

## Evidence Required
- Link to document containing your complete onboarding flow (Google Doc, Notion, Figma, or similar)
- Document must be publicly viewable or accessible via the link$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document open and is it publicly accessible?** Click the link - can you view the full document without requesting permission?

2. **Does each step include all three elements: user action, what they see, AND outcome?** Check at least 3 random steps - does each one describe what the user does, what's displayed, and what happens next?

3. **Is there a clearly identified "first value moment"?** Look through the flow - is there a specific point labeled or described where the user gets their initial benefit (not just completing setup)?

4. **Does the flow start at signup/registration and end at value delivery?** Check the first and last steps - does it begin with account creation and conclude with the user achieving something valuable?

5. **Is this for a specific product/startup (not generic)?** Does the document mention a specific product name, feature names, or concrete details (not just "the app" or "the product")?

**Reject if:**

- Document link is broken, requires access permission, or leads to a blank/empty page
- Fewer than 5 steps in the onboarding flow, or steps are not in a clear sequence
- Steps are just a bulleted list without describing what users do, see, and experience at each stage
- The flow is generic/template-like (e.g., "Step 1: User signs up, Step 2: User explores") without specific product details
- No clear "first value moment" is identified, or the flow ends at account setup rather than delivering actual value$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document open and is it publicly accessible?** Click the link - can you view the full document without requesting permission?","2. **Does each step include all three elements: user action, what they see, AND outcome?** Check at least 3 random steps - does each one describe what the user does, what's displayed, and what happens next?","3. **Is there a clearly identified \"first value moment\"?** Look through the flow - is there a specific point labeled or described where the user gets their initial benefit (not just completing setup)?","4. **Does the flow start at signup/registration and end at value delivery?** Check the first and last steps - does it begin with account creation and conclude with the user achieving something valuable?","5. **Is this for a specific product/startup (not generic)?** Does the document mention a specific product name, feature names, or concrete details (not just \"the app\" or \"the product\")?"]},{"category":"Reject if","points":["- Document link is broken, requires access permission, or leads to a blank/empty page","- Fewer than 5 steps in the onboarding flow, or steps are not in a clear sequence","- Steps are just a bulleted list without describing what users do, see, and experience at each stage","- The flow is generic/template-like (e.g., \"Step 1: User signs up, Step 2: User explores\") without specific product details","- No clear \"first value moment\" is identified, or the flow ends at account setup rather than delivering actual value"]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 84,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-06', $tj$Set up Client Registration Alerts System$tj$, $tj$Notify your team instantly when a new client signs up$tj$,
   $tj$# Set up Client Registration Alerts System

## Task Description
Configure an automated notification system that alerts your team immediately when a new client completes registration.

## Requirements
- Must send notifications within 60 seconds of new client registration
- Must include at minimum: client name, email, and registration timestamp in each alert
- Must reach at least 2 team members (notifications to only yourself do NOT count)
- Must use an actual notification tool (email, Slack, Discord, SMS, etc.) - manual notifications do NOT count
- System must work for all future registrations, not just a one-time test

## Evidence Required
- Screenshot or link showing the notification configuration/workflow setup
- Screenshot of at least 2 successful test notifications received by different team members
- Brief explanation (2-3 sentences) of which tool you used and who receives the alerts$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you see the notification setup?** Does the submission include a screenshot or link showing an automated workflow/configuration in a real tool (Zapier, Make, n8n, email automation, Slack workflow, etc.)?

2. **Are there 2+ test notifications to different people?** Can you see screenshots of at least 2 successful test notifications that were sent to different team members (not just the student)?

3. **Do the notifications include required data?** Check each notification screenshot - does it show client name, email, AND registration timestamp?

4. **Is the tool actually automated?** Does the evidence show this is set up in an automation platform or notification system (not just manual messages the student sent themselves)?

5. **Is there a brief explanation?** Did the student provide 2-3 sentences explaining which tool they used and who receives the alerts?

**Reject if:**

- Only shows notifications sent to the student themselves (must reach at least 2 OTHER team members)
- Screenshots show manually sent messages (like regular Slack/email messages) instead of automated system notifications
- Notifications are missing any required data (client name, email, OR timestamp)
- Only shows the setup but NO proof of actual test notifications being received
- Evidence is just mock-ups, designs, or plans without actual working notifications$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you see the notification setup?** Does the submission include a screenshot or link showing an automated workflow/configuration in a real tool (Zapier, Make, n8n, email automation, Slack workflow, etc.)?","2. **Are there 2+ test notifications to different people?** Can you see screenshots of at least 2 successful test notifications that were sent to different team members (not just the student)?","3. **Do the notifications include required data?** Check each notification screenshot - does it show client name, email, AND registration timestamp?","4. **Is the tool actually automated?** Does the evidence show this is set up in an automation platform or notification system (not just manual messages the student sent themselves)?","5. **Is there a brief explanation?** Did the student provide 2-3 sentences explaining which tool they used and who receives the alerts?"]},{"category":"Reject if","points":["- Only shows notifications sent to the student themselves (must reach at least 2 OTHER team members)","- Screenshots show manually sent messages (like regular Slack/email messages) instead of automated system notifications","- Notifications are missing any required data (client name, email, OR timestamp)","- Only shows the setup but NO proof of actual test notifications being received","- Evidence is just mock-ups, designs, or plans without actual working notifications"]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 2,
   170, 136, true, 'team', true,
   false, 7, false, 85,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-07', $tj$Create Key Assets to Attract First Customers$tj$, $tj$Build your sales starter kit: a customer sales deck, one-pager, landing page and outreach message.$tj$,
   $tj$# Create Key Assets to Attract First Customers

## Task Description
Put together your sales starter kit: a sales deck, one-pager, landing page, and outreach message template that all clearly communicate the same value proposition to potential customers. This is the base version of your sales materials. You will use and improve it in later tasks, so you don't have to start from zero each time.

## How the kit connects to other tasks
- **Landing page:** start from your waitlist page if you made one in 'Create Waitlist Page to Test Market Demand'
- **Outreach message:** use it as the starting point for 'Craft a Sales Pitch and Connect with Leads' and 'Create Your First Customer Outreach Campaign', where you personalize it for each person
- **Sales deck:** use it as the starting point for 'Craft a Sales Presentation', where you pitch it to real customers
- Already finished one of these tasks? Reuse what you made. Update it so that it fits your current product and meets the requirements below

## Requirements
- Sales deck must be 6-10 slides covering customer problem, your solution, how it works, benefits, pricing, and next steps
- Sales deck is customer-focused (not investor-focused) - it should help close deals
- One-pager must be a single page (PDF or image) covering problem, solution, key benefits, and how to get started
- One-pager should be visually clean and scannable in under 60 seconds
- Landing page must be live with a URL, include your value proposition above the fold, and have a clear call-to-action (button/form)
- Outreach message template must be 150 words or less and include a specific value proposition and call-to-action
- All 4 assets must match: same value proposition, same target customer, and the same pricing wherever it is shown
- AI tools are allowed, but the content must be specific to your product and customers
- Generic templates copied without customization do NOT count
- Personal blogs or social media profiles do NOT count as landing pages

## Evidence Required
- One document (PDF, Google Doc, or Notion page) containing:
  - Link to your sales deck
  - Link or attachment of your one-pager
  - Live URL to your landing page
  - Your outreach message template (text included in document)
  - For each asset, one line saying if it is new or reused from another task, and what you updated if it is reused$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. Does the sales deck have 6-10 slides?
2. Does the sales deck cover: customer problem, solution, how it works, benefits, pricing, and next steps?
3. Is the sales deck customer-focused (selling to customers, not pitching to investors)?
4. Is the one-pager a single page that covers problem, solution, key benefits, and how to get started?
5. Is the one-pager scannable in under 60 seconds?
6. Does the landing page URL work and load correctly?
7. Does the landing page have a value proposition above the fold and a clear call-to-action?
8. Is the outreach message 150 words or less with a specific value proposition and call-to-action?
9. Do all 4 assets match (same value proposition, same target customer, same pricing wherever it is shown)?
10. Does the document say for each asset if it is new or reused, and what was updated if it is reused?

**Note for reviewers:**
- **Reused assets are allowed.** Do NOT reject an asset because the team first made it for another task (e.g., their waitlist page), as long as it fits the current product and meets the requirements. AI-made assets are also fine if the content is specific to the team's product and customers.

**Reject if:**
- Sales deck is missing or has fewer than 6 slides
- Sales deck is investor-focused (talks about funding, equity, market size) instead of customer-focused
- One-pager is missing or spans multiple pages
- One-pager is just a copy of a sales deck slide
- Landing page URL is broken or doesn't load
- Landing page is a personal blog, social media profile, or link-in-bio page
- Outreach message is missing or exceeds 150 words
- Assets contradict each other (e.g., different prices or different target customers)
- A reused asset is clearly out of date (e.g., describes an old version of the idea)
- Any asset is clearly a generic template without customization
- Evidence document is missing any of the four required assets$tj$,
   $tj$[{"category":"What to evaluate","points":["1. Does the sales deck have 6-10 slides?","2. Does the sales deck cover: customer problem, solution, how it works, benefits, pricing, and next steps?","3. Is the sales deck customer-focused (selling to customers, not pitching to investors)?","4. Is the one-pager a single page that covers problem, solution, key benefits, and how to get started?","5. Is the one-pager scannable in under 60 seconds?","6. Does the landing page URL work and load correctly?","7. Does the landing page have a value proposition above the fold and a clear call-to-action?","8. Is the outreach message 150 words or less with a specific value proposition and call-to-action?","9. Do all 4 assets match (same value proposition, same target customer, same pricing wherever it is shown)?","10. Does the document say for each asset if it is new or reused, and what was updated if it is reused?"]},{"category":"Note for reviewers","points":["- **Reused assets are allowed.** Do NOT reject an asset because the team first made it for another task (e.g., their waitlist page), as long as it fits the current product and meets the requirements. AI-made assets are also fine if the content is specific to the team's product and customers."]},{"category":"Reject if","points":["- Sales deck is missing or has fewer than 6 slides","- Sales deck is investor-focused (talks about funding, equity, market size) instead of customer-focused","- One-pager is missing or spans multiple pages","- One-pager is just a copy of a sales deck slide","- Landing page URL is broken or doesn't load","- Landing page is a personal blog, social media profile, or link-in-bio page","- Outreach message is missing or exceeds 150 words","- Assets contradict each other (e.g., different prices or different target customers)","- A reused asset is clearly out of date (e.g., describes an old version of the idea)","- Any asset is clearly a generic template without customization","- Evidence document is missing any of the four required assets"]}]$tj$::jsonb,
   'customer-acquisition', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 86,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-08', $tj$Build Your Presence in Niche Communities$tj$, $tj$Join niche communities and build credibility through genuine participation$tj$,
   $tj$# Build Your Presence in Niche Communities

## Task Description
Join at least 2 niche online communities relevant to your startup and make at least 10 meaningful contributions across them within 7 days.

## Requirements
- Must join at least 2 different niche communities (Reddit, Discord, Slack groups, forums, etc.) where your target audience actively participates
- Must make at least 10 total contributions (comments, posts, or answers) across these communities
- Contributions must be substantive (minimum 50 words each) and provide genuine value - no self-promotion, generic responses, or spam
- Each contribution must receive at least 1 upvote/reaction/reply from other community members
- Posts that are deleted, marked as spam, or break community rules do NOT count

## Evidence Required
- A document (Google Doc, Notion page, or PDF) containing screenshots of all 10+ contributions with visible timestamps, engagement metrics, and community names
- Include links to each contribution so they can be verified
- Brief 2-3 sentence reflection on what you learned about your target audience from participating$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document contain screenshots of at least 10 contributions across at least 2 different communities?** Check that community names are visible and they are different platforms/groups.
2. **Are all contributions timestamped within a 7-day period?** Timestamps should be visible in screenshots and fall within one week.
3. **Does each contribution show at least 1 engagement (upvote, like, reaction, or reply)?** Look for visible engagement metrics in each screenshot - no engagement = doesn't count.
4. **Click on 3 random contribution links provided - do they actually exist and match the screenshots?** The links should work and show the same content as in the screenshots.
5. **Are the contributions substantive (not just "Great post!" or obvious self-promotion)?** Read through them - they should be helpful responses, not spam or ads for their product.
6. **Is there a 2-3 sentence reflection about what they learned about their target audience?** Should be present at the beginning or end of the document.

**Reject if:**

- Fewer than 10 contributions total, or all contributions are from only 1 community
- Contributions are generic short responses (e.g., "Thanks!", "I agree", "Check out my product")
- Any checked links are broken, lead to deleted posts, or don't match the screenshots
- Screenshots are clearly edited/faked (mismatched fonts, suspicious cropping of usernames/dates)
- No visible engagement on contributions (no upvotes, reactions, or replies shown)
- Missing the reflection section about target audience learnings
- All contributions were made on the same day (not genuine community participation)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document contain screenshots of at least 10 contributions across at least 2 different communities?** Check that community names are visible and they are different platforms/groups.","2. **Are all contributions timestamped within a 7-day period?** Timestamps should be visible in screenshots and fall within one week.","3. **Does each contribution show at least 1 engagement (upvote, like, reaction, or reply)?** Look for visible engagement metrics in each screenshot - no engagement = doesn't count.","4. **Click on 3 random contribution links provided - do they actually exist and match the screenshots?** The links should work and show the same content as in the screenshots.","5. **Are the contributions substantive (not just \"Great post!\" or obvious self-promotion)?** Read through them - they should be helpful responses, not spam or ads for their product.","6. **Is there a 2-3 sentence reflection about what they learned about their target audience?** Should be present at the beginning or end of the document."]},{"category":"Reject if","points":["- Fewer than 10 contributions total, or all contributions are from only 1 community","- Contributions are generic short responses (e.g., \"Thanks!\", \"I agree\", \"Check out my product\")","- Any checked links are broken, lead to deleted posts, or don't match the screenshots","- Screenshots are clearly edited/faked (mismatched fonts, suspicious cropping of usernames/dates)","- No visible engagement on contributions (no upvotes, reactions, or replies shown)","- Missing the reflection section about target audience learnings","- All contributions were made on the same day (not genuine community participation)"]}]$tj$::jsonb,
   'customer-acquisition', 'medium', 1, 8,
   180, 144, true, 'team', true,
   false, 7, false, 87,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-07', $tj$Reach Out to a First-Time Client$tj$, $tj$Practice targeted outreach by contacting one high-potential prospect who has never worked with your business before.$tj$,
   $tj$# Reach Out to a First-Time Client

## Task Description
Identify one strong prospect who has never worked with you, craft a personalized outreach message with a clear offer or value proposition, and attempt to secure them as a new client.

## Requirements
- Must be a real business prospect (not friends, family, or classmates)
- Prospect must have no prior business relationship with you or your company
- Must include a clear value proposition or specific offer in your outreach
- Must use a professional communication channel (email, LinkedIn, phone call, or video call)
- Generic/templated mass messages do not count - outreach must be personalized

## Evidence Required
- Screenshot or copy of your outreach message showing the date and recipient
- Brief description (2-3 sentences) of who the prospect is and why you targeted them
- Documentation of their response or follow-up status (even if no response yet)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is this a real business prospect?** Check the description - does it explain who the prospect is and why they were targeted? (Reject if it's vague like "a person" or "a company")

2. **Is the outreach personalized?** Read the message - does it mention something specific about the prospect's business, needs, or situation? (Generic "Dear Sir/Madam" templates don't count)

3. **Does it include a clear offer or value proposition?** Can you identify what specific product, service, or benefit is being proposed to the prospect?

4. **Is the communication professional?** Was it sent via email, LinkedIn, phone call documentation, or video call? (Reject casual texts, Instagram DMs, or social media comments)

5. **Is the evidence complete?** Can you see the date, recipient information, and the actual message content? Is there a statement about response/follow-up status included?

**Reject if:**

- The prospect is identified as a friend, family member, classmate, or existing client
- The message is clearly a copy-paste template with no personalization (e.g., no specific company name, generic greetings, form letter language)
- No evidence of who the prospect is or why they were chosen (missing the 2-3 sentence description)
- The screenshot is clearly fabricated (mismatched fonts, obvious editing, impossible timestamps)
- The outreach is through informal channels only (texts to personal numbers, social media comments, WhatsApp without business context)
- Evidence is incomplete (can't verify date, recipient, or message content)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is this a real business prospect?** Check the description - does it explain who the prospect is and why they were targeted? (Reject if it's vague like \"a person\" or \"a company\")","2. **Is the outreach personalized?** Read the message - does it mention something specific about the prospect's business, needs, or situation? (Generic \"Dear Sir/Madam\" templates don't count)","3. **Does it include a clear offer or value proposition?** Can you identify what specific product, service, or benefit is being proposed to the prospect?","4. **Is the communication professional?** Was it sent via email, LinkedIn, phone call documentation, or video call? (Reject casual texts, Instagram DMs, or social media comments)","5. **Is the evidence complete?** Can you see the date, recipient information, and the actual message content? Is there a statement about response/follow-up status included?"]},{"category":"Reject if","points":["- The prospect is identified as a friend, family member, classmate, or existing client","- The message is clearly a copy-paste template with no personalization (e.g., no specific company name, generic greetings, form letter language)","- No evidence of who the prospect is or why they were chosen (missing the 2-3 sentence description)","- The screenshot is clearly fabricated (mismatched fonts, obvious editing, impossible timestamps)","- The outreach is through informal channels only (texts to personal numbers, social media comments, WhatsApp without business context)","- Evidence is incomplete (can't verify date, recipient, or message content)"]}]$tj$::jsonb,
   'repeatable-tasks', 'high', 1, 2,
   170, 136, true, 'team', true,
   true, 7, false, 88,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-09', $tj$Craft a sales pitch and connect with leads$tj$, $tj$Write your first pitch, send it to 5 potential customers and learn from their responses$tj$,
   $tj$# Craft a sales pitch and connect with leads

## Task Description
Write a sales pitch for your startup and send it to 5 potential customers to get real-world feedback. Then report how they responded and what you conclude from it.

## Requirements
**Step 1: Send your pitch**
- Create a written sales pitch (minimum 150 words) that explains your product/service, target customer, and value proposition
- Reach out to exactly 5 potential customers (people who fit your target market)
- Send your complete pitch to each person via email, LinkedIn message, or direct message
- Outreach must be to real potential customers - friends and family do NOT count unless they genuinely fit your target market
- All 5 outreach attempts must be completed within the same day

**Step 2: Collect feedback and draw conclusions**
- Give people at least 5 days to respond, and send one follow-up message to everyone who hasn't replied by then
- Wait at least 2 more days after the follow-up before you submit
- Record the result for each of the 5 people: what they said (interest, questions, objections) or "no reply"
- Write your conclusions (minimum 100 words): what the responses tell you about your pitch and target customer, and at least one specific change you will make to your pitch or outreach
- Few or no replies is an acceptable result. In that case, explain why you think people didn't respond and what you will do differently

## Evidence Required
- A document containing your sales pitch and proof of 5 customer outreach attempts
- Proof must include screenshots or forwarded messages showing: recipient name/profile, timestamp, and the pitch you sent
- Document must show all 5 outreach attempts were sent on the same day
- Overview of the result for each of the 5 people, with screenshots of all replies received and of the follow-ups sent
- Your written conclusions, including the change you will make$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document contain a sales pitch of at least 150 words?** Count the words in their pitch - it should explain what they're selling, who it's for, and why someone should care.

2. **Are there exactly 5 outreach attempts shown with proof?** Look for 5 separate screenshots or message forwards showing the pitch was sent to different people.

3. **Does each outreach proof show: recipient name/profile, timestamp, AND the actual pitch message?** All three elements must be visible for each of the 5 attempts.

4. **Were all 5 pitches sent on the same day?** Check the timestamps/dates on the pitch screenshots - they must match. Follow-up messages are sent later and don't count here.

5. **Do the recipients appear to be real potential customers (not friends/family)?** Look at recipient names, profiles, or context - reject obvious personal contacts like "Mom", "Jake (roommate)", or casual messages like "Hey bro, check this out."

6. **Is the result reported for all 5 people?** Each person should have either a summary of their reply with a screenshot, or "no reply" with proof of a follow-up message sent at least 5 days after the pitch.

7. **Are there real conclusions?** Did the team write at least 100 words on what the responses (or the lack of them) tell them, and name at least one specific change to their pitch or outreach?

**Note for reviewers:**
- **Do NOT reject because few or no people replied.** Teams can't control that. Judge whether they followed up and what they learned.

**Reject if:**

- The pitch is under 150 words or is just a generic template copied from the internet
- Fewer than 5 outreach attempts are documented, or screenshots are missing key information (no timestamp, no recipient visible, pitch message cut off)
- The 5 pitches were sent across multiple days instead of the same day
- Recipients are clearly friends/family (casual tone, personal references, names like family members) rather than legitimate prospects
- The result is missing for any of the 5 people, or there is no follow-up to people who didn't reply
- Conclusions are missing, under 100 words, or generic (e.g., "we will improve our pitch" without saying how)
- Screenshots appear manipulated, edited, or faked (mismatched fonts, obvious photoshop, inspect element manipulation)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document contain a sales pitch of at least 150 words?** Count the words in their pitch - it should explain what they're selling, who it's for, and why someone should care.","2. **Are there exactly 5 outreach attempts shown with proof?** Look for 5 separate screenshots or message forwards showing the pitch was sent to different people.","3. **Does each outreach proof show: recipient name/profile, timestamp, AND the actual pitch message?** All three elements must be visible for each of the 5 attempts.","4. **Were all 5 pitches sent on the same day?** Check the timestamps/dates on the pitch screenshots - they must match. Follow-up messages are sent later and don't count here.","5. **Do the recipients appear to be real potential customers (not friends/family)?** Look at recipient names, profiles, or context - reject obvious personal contacts like \"Mom\", \"Jake (roommate)\", or casual messages like \"Hey bro, check this out.\"","6. **Is the result reported for all 5 people?** Each person should have either a summary of their reply with a screenshot, or \"no reply\" with proof of a follow-up message sent at least 5 days after the pitch.","7. **Are there real conclusions?** Did the team write at least 100 words on what the responses (or the lack of them) tell them, and name at least one specific change to their pitch or outreach?"]},{"category":"Note for reviewers","points":["- **Do NOT reject because few or no people replied.** Teams can't control that. Judge whether they followed up and what they learned."]},{"category":"Reject if","points":["- The pitch is under 150 words or is just a generic template copied from the internet","- Fewer than 5 outreach attempts are documented, or screenshots are missing key information (no timestamp, no recipient visible, pitch message cut off)","- The 5 pitches were sent across multiple days instead of the same day","- Recipients are clearly friends/family (casual tone, personal references, names like family members) rather than legitimate prospects","- The result is missing for any of the 5 people, or there is no follow-up to people who didn't reply","- Conclusions are missing, under 100 words, or generic (e.g., \"we will improve our pitch\" without saying how)","- Screenshots appear manipulated, edited, or faked (mismatched fonts, obvious photoshop, inspect element manipulation)"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 2,
   220, 176, true, 'team', true,
   false, 7, false, 89,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-10', $tj$Create Your First Customer Outreach Campaign$tj$, $tj$Reach out to your first 50 potential customers with personalized messages.$tj$,
   $tj$# Create Your First Customer Outreach Campaign

## Task Description
Send personalized outreach messages to 50 potential customers for your startup.

## Requirements
- Must reach exactly 50 or more potential customers (not friends or family)
- You can start from your own outreach template (e.g., the one from 'Create Key Assets to Attract First Customers'), but you must personalize every message with something specific to that person or company (e.g., their role, recent work, or a problem they face)
- Changing only the name or company in the template does NOT count as personalization
- Messages must clearly present your product/service and include a call-to-action
- Outreach must happen within a 14-day period
- Cold emails, LinkedIn messages, or direct messages on other platforms all count

## Evidence Required
- A spreadsheet or document showing all 50+ contacts (name, company/context, platform used, date sent)
- Screenshots or proof of at least 10 sent messages showing personalization
- Brief summary (100+ words) of your approach and any responses received$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the spreadsheet/document list 50 or more contacts with ALL required fields: name, company/context, platform used, and date sent?**

2. **Are screenshots provided for at least 10 sent messages, and do they clearly show they were actually sent (not just drafted)?**

3. **In the 10 screenshot samples, is each message personalized (mentions specific details about recipient/their company/their work)?** Messages may share the same structure and product description, because teams are allowed to start from their own template.

4. **Do the messages include both a clear product/service presentation AND a call-to-action (asking for meeting/feedback/demo/trial)?**

5. **Are all dates within a 14-day period, and is there a summary of at least 100 words describing the approach?**

**Reject if:**

- Contact list includes obvious personal contacts (friends/family names like "Mom", "My roommate Jake", or "@gmail.com addresses with casual names)
- The 10 message screenshots show the template sent without real personalization (only the name or company swapped)
- Screenshots are of drafted/unsent messages, or are clearly fabricated/edited
- Messages are spam-like (no personalization) or don't mention what the product is
- Dates span more than 14 days, or all dates are the same (bulk send without personalization)
- Document lists fewer than 50 contacts, or summary is under 100 words
- Screenshots show messages sent to the same person multiple times to inflate numbers$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the spreadsheet/document list 50 or more contacts with ALL required fields: name, company/context, platform used, and date sent?**","2. **Are screenshots provided for at least 10 sent messages, and do they clearly show they were actually sent (not just drafted)?**","3. **In the 10 screenshot samples, is each message personalized (mentions specific details about recipient/their company/their work)?** Messages may share the same structure and product description, because teams are allowed to start from their own template.","4. **Do the messages include both a clear product/service presentation AND a call-to-action (asking for meeting/feedback/demo/trial)?**","5. **Are all dates within a 14-day period, and is there a summary of at least 100 words describing the approach?**"]},{"category":"Reject if","points":["- Contact list includes obvious personal contacts (friends/family names like \"Mom\", \"My roommate Jake\", or \"@gmail.com addresses with casual names)","- The 10 message screenshots show the template sent without real personalization (only the name or company swapped)","- Screenshots are of drafted/unsent messages, or are clearly fabricated/edited","- Messages are spam-like (no personalization) or don't mention what the product is","- Dates span more than 14 days, or all dates are the same (bulk send without personalization)","- Document lists fewer than 50 contacts, or summary is under 100 words","- Screenshots show messages sent to the same person multiple times to inflate numbers"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 12,
   320, 256, true, 'team', true,
   false, 7, false, 90,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-11', $tj$Secure First 20 Users Through Targeted Outreach$tj$, $tj$Get 20 people from your target audience to sign up for your product through personal outreach.$tj$,
   $tj$# Secure First 20 Users Through Targeted Outreach

## Task Description
Acquire 20 verified users for your startup by conducting personalized outreach to individuals who match your target customer profile.

## Requirements
- Must have exactly 20 or more users signed up/registered on your platform
- Each user must have a verified email address or contact method
- Outreach must be personalized (mass email blasts or paid ads do not count)
- Users must demonstrate genuine interest by completing signup or onboarding
- Friends and family members do not count toward the 20-user minimum

## Evidence Required
- Link to a document/spreadsheet containing: user names or identifiers, contact method used, date of outreach, and signup confirmation status
- Document must show all 20+ users with verified contact information$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show exactly 20 or more users?** Count the rows/entries in the spreadsheet or document.

2. **Does each user entry include ALL required information:** name/identifier, contact method (email, LinkedIn, etc.), outreach date, and signup/registration confirmation status?

3. **Are the users real and distinct?** Check that names aren't obviously fake (User1, User2, Test User), repeated, or placeholder text.

4. **Is there evidence of personalized outreach?** Look for varied contact methods or dates - if all 20 users signed up on the exact same day/time, this suggests mass outreach or fake data.

5. **Does the signup confirmation show users are verified?** The document should indicate users completed registration, verified email, or finished onboarding (not just "contacted" or "interested").

**Reject if:**

- Fewer than 20 users are listed in the document
- Any users are clearly friends/family (same last name as student, labeled as "mom," "roommate," etc.)
- Multiple entries have identical or sequential fake-looking names (Test1, Test2, User123, etc.)
- No contact method, outreach date, or signup confirmation is provided for users
- Document is not accessible or link is broken
- All users show the same signup timestamp (suggests automated/bulk creation rather than individual outreach)
- Evidence shows paid advertising or mass email campaigns instead of personalized outreach$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show exactly 20 or more users?** Count the rows/entries in the spreadsheet or document.","2. **Does each user entry include ALL required information:** name/identifier, contact method (email, LinkedIn, etc.), outreach date, and signup/registration confirmation status?","3. **Are the users real and distinct?** Check that names aren't obviously fake (User1, User2, Test User), repeated, or placeholder text.","4. **Is there evidence of personalized outreach?** Look for varied contact methods or dates - if all 20 users signed up on the exact same day/time, this suggests mass outreach or fake data.","5. **Does the signup confirmation show users are verified?** The document should indicate users completed registration, verified email, or finished onboarding (not just \"contacted\" or \"interested\")."]},{"category":"Reject if","points":["- Fewer than 20 users are listed in the document","- Any users are clearly friends/family (same last name as student, labeled as \"mom,\" \"roommate,\" etc.)","- Multiple entries have identical or sequential fake-looking names (Test1, Test2, User123, etc.)","- No contact method, outreach date, or signup confirmation is provided for users","- Document is not accessible or link is broken","- All users show the same signup timestamp (suggests automated/bulk creation rather than individual outreach)","- Evidence shows paid advertising or mass email campaigns instead of personalized outreach"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 16,
   360, 288, true, 'team', true,
   false, 7, true, 91,
   array['stage-4', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-12', $tj$Define and Measure Your Activation Metric$tj$, $tj$Define the action that shows a user got real value, measure how many users reach it, and try to improve it.$tj$,
   $tj$# Define and Measure Your Activation Metric

## Task Description
Decide what a new user must do to get real value from your product for the first time (for example: "created first invoice", "booked first session", "invited a teammate"). This is your activation metric. Set up tracking for it and measure what share of your users reach it. Then set a target activation rate and try at least one change to improve it.

## Requirements
**Step 1: Define and measure**
- Write one activation metric as a specific user action, with a time frame (e.g. "books a session within 7 days of sign-up")
- Explain in 2-3 sentences why this action shows real value for the user
- Set up tracking (analytics tool, database query or even a simple spreadsheet)
- Measure activation for at least 10 real users
- Calculate the activation rate (activated users / signed-up users)

**Step 2: Set a target and improve**
- Set a target activation rate with a deadline, and explain in 1-2 sentences why you chose it (e.g. "from 30% to 45% within 4 weeks")
- Make at least one change to help more users reach activation (e.g. fewer sign-up steps, a welcome email, a guided first action) and explain why you expect it to work
- Measure the activation rate again for users who signed up after the change, and compare it with your first result and your target
- You do NOT have to reach the target, but you must report the real numbers and what you learned

## Evidence Required
- Activation metric definition and explanation
- Screenshot of the tracking setup or data source
- Activation data: number of signed-up users, number activated, activation rate and the measurement period
- Target activation rate with its deadline and reasoning
- Proof of the change you made (e.g. before/after screenshots) and the date it went live
- Activation data after the change, plus 2-3 sentences on what you learned and what you will do next
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the metric a specific action?** Is it a concrete user action with a time frame, not a vague goal like "users are happy"?
2. **Does it show real value?** Does the explanation make sense - would a user who did this have experienced the product's core value?
3. **Is it tracked?** Is there proof of a tracking setup or data source?
4. **Is there real data?** Are the numbers based on at least 10 real users, with an activation rate and period?
5. **Is there a target?** Is there a specific target activation rate with a deadline and a reason for choosing it?
6. **Was a change made to improve activation?** Is there proof of at least one real change, with the date it went live and why the team expected it to work?
7. **Was activation measured again?** Is there an activation rate for users who signed up after the change, compared with the first result and the target? The rate does not have to improve, but the team must say what they learned.

**Reject if:**

- The metric is sign-ups, page views or another vanity metric
- No time frame in the definition
- No tracking proof or no data
- Fewer than 10 users in the first measurement
- No target activation rate
- The change is only planned, or there is no proof that it was made
- No activation data from after the change$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the metric a specific action?** Is it a concrete user action with a time frame, not a vague goal like \"users are happy\"?","2. **Does it show real value?** Does the explanation make sense - would a user who did this have experienced the product's core value?","3. **Is it tracked?** Is there proof of a tracking setup or data source?","4. **Is there real data?** Are the numbers based on at least 10 real users, with an activation rate and period?","5. **Is there a target?** Is there a specific target activation rate with a deadline and a reason for choosing it?","6. **Was a change made to improve activation?** Is there proof of at least one real change, with the date it went live and why the team expected it to work?","7. **Was activation measured again?** Is there an activation rate for users who signed up after the change, compared with the first result and the target? The rate does not have to improve, but the team must say what they learned."]},{"category":"Reject if","points":["- The metric is sign-ups, page views or another vanity metric","- No time frame in the definition","- No tracking proof or no data","- Fewer than 10 users in the first measurement","- No target activation rate","- The change is only planned, or there is no proof that it was made","- No activation data from after the change"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 4,
   240, 192, true, 'team', true,
   false, 7, true, 92,
   array['stage-4', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-08', $tj$Ship Weekly Improvement with Measured Results$tj$, $tj$Track one weekly improvement and prove its impact with data.$tj$,
   $tj$# Ship Weekly Improvement with Measured Results

## Task Description
Implement one specific improvement to your startup this week and measure its impact with concrete before/after data.

## Requirements
- Must be shipped/implemented within the current week (not just planned)
- Must include quantitative metrics measured before and after the change
- Must show at least 7 days of data collection (before or after the change)
- Improvements to internal processes, product features, or marketing all count
- Ideas without implementation do NOT count
- Data predictions or projections do NOT count - only actual measured results

## Evidence Required
- Document containing: the specific improvement made, before/after metrics with dates, and analysis of the impact
- Document must include screenshots, data exports, or dashboard images showing the actual metrics$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there a specific improvement clearly described?** (e.g., "Added email confirmation feature" or "Changed pricing page layout" - NOT vague like "improved user experience")

2. **Does it show BOTH before and after metrics with actual numbers?** (e.g., "Conversion rate: Before 2.3%, After 3.1%" - NOT just "conversion improved")

3. **Are there dates proving at least 7 days of data collection?** (Check the screenshots/data - must show dates spanning minimum 7 days for either before period, after period, or both)

4. **Is there visual proof in the document?** (Must include screenshots of dashboards, analytics, data tables, or similar - NOT just typed numbers)

5. **Was this actually shipped/live, not just planned?** (Look for evidence it was implemented - screenshots of live product, real user data, actual results from real users)

**Reject if:**

- The improvement is just an idea, plan, or prototype that hasn't been released to real users yet
- Only "after" data is shown without any "before" baseline to compare against
- No screenshots or visual evidence included - only typed text describing metrics
- The dates show less than 7 days of measurement, or no dates are provided at all
- The metrics are predictions, projections, or estimated results rather than actual measured data
- The document is clearly a template or example copied from somewhere else (search suspicious phrases)
- The improvement is completely unrelated to a startup/business (personal tasks, school homework, etc.)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there a specific improvement clearly described?** (e.g., \"Added email confirmation feature\" or \"Changed pricing page layout\" - NOT vague like \"improved user experience\")","2. **Does it show BOTH before and after metrics with actual numbers?** (e.g., \"Conversion rate: Before 2.3%, After 3.1%\" - NOT just \"conversion improved\")","3. **Are there dates proving at least 7 days of data collection?** (Check the screenshots/data - must show dates spanning minimum 7 days for either before period, after period, or both)","4. **Is there visual proof in the document?** (Must include screenshots of dashboards, analytics, data tables, or similar - NOT just typed numbers)","5. **Was this actually shipped/live, not just planned?** (Look for evidence it was implemented - screenshots of live product, real user data, actual results from real users)"]},{"category":"Reject if","points":["- The improvement is just an idea, plan, or prototype that hasn't been released to real users yet","- Only \"after\" data is shown without any \"before\" baseline to compare against","- No screenshots or visual evidence included - only typed text describing metrics","- The dates show less than 7 days of measurement, or no dates are provided at all","- The metrics are predictions, projections, or estimated results rather than actual measured data","- The document is clearly a template or example copied from somewhere else (search suspicious phrases)","- The improvement is completely unrelated to a startup/business (personal tasks, school homework, etc.)"]}]$tj$::jsonb,
   'repeatable-tasks', 'medium', 1, 10,
   200, 160, true, 'team', true,
   true, 7, false, 93,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-09', $tj$Send 20-30 Weekly Outreach Messages$tj$, $tj$Reach out to 20–30 potential customers with personalized messages that invite them to a demo, sales call, or product conversation.$tj$,
   $tj$# Send 20-30 Weekly Outreach Messages

## Task Description
Send personalized outreach messages to 20-30 potential customers this week to generate demo bookings or sales conversations.

## Requirements
- Minimum 20 outreach messages sent within a 7-day period
- Messages must be sent to real  potential customers (not friends, family, or classmates)
- Each message must be personalized (no copy-paste templates sent to everyone)
- Outreach must request a demo, sales call, or product discussion
- You may use email, LinkedIn, cold calls, or other professional channels

## Evidence Required
- A document (Google Doc, spreadsheet, or PDF) showing all outreach attempts with:
  - Recipient name/company
  - Date sent
  - Channel used (email/LinkedIn/phone/etc)
  - Brief note of personalization used or response received$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document contain at least 20 outreach attempts?** Count the entries - there should be a minimum of 20 different recipients listed.

2. **Are all outreach attempts dated within a 7-day period?** Check that the dates span no more than 7 consecutive days and occurred recently (within the last 2 weeks of submission).

3. **Does each entry include recipient name/company AND the channel used?** Every row/entry should show who was contacted and how (email, LinkedIn, phone, etc.).

4. **Is there evidence of personalization for each message?** Look for unique details, custom notes, or varied messaging - not identical copy-paste text for every recipient.

5. **Do the recipients appear to be real potential customers?** Check that company names or recipient details suggest legitimate business contacts (not obviously personal contacts like "Mom", "Roommate Jake", or only first names without companies).

**Reject if:**

- **Fewer than 20 outreach attempts are documented** - Count carefully; 19 or fewer is automatic rejection.

- **Recipients are clearly friends/family** - Entries like "my cousin", obviously personal email addresses (mom@gmail), or only first names without any business context.

- **All messages use identical template language** - If every entry shows the exact same message with only the name swapped, it's not personalized.

- **Dates are spread beyond 7 days or are suspiciously old** - Must be within one week AND submitted within 2 weeks of the outreach dates.

- **Document is inaccessible or requires permission** - The link must open immediately without requesting access.$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document contain at least 20 outreach attempts?** Count the entries - there should be a minimum of 20 different recipients listed.","2. **Are all outreach attempts dated within a 7-day period?** Check that the dates span no more than 7 consecutive days and occurred recently (within the last 2 weeks of submission).","3. **Does each entry include recipient name/company AND the channel used?** Every row/entry should show who was contacted and how (email, LinkedIn, phone, etc.).","4. **Is there evidence of personalization for each message?** Look for unique details, custom notes, or varied messaging - not identical copy-paste text for every recipient.","5. **Do the recipients appear to be real potential customers?** Check that company names or recipient details suggest legitimate business contacts (not obviously personal contacts like \"Mom\", \"Roommate Jake\", or only first names without companies)."]},{"category":"Reject if","points":["- **Fewer than 20 outreach attempts are documented** - Count carefully; 19 or fewer is automatic rejection.","- **Recipients are clearly friends/family** - Entries like \"my cousin\", obviously personal email addresses (mom@gmail), or only first names without any business context.","- **All messages use identical template language** - If every entry shows the exact same message with only the name swapped, it's not personalized.","- **Dates are spread beyond 7 days or are suspiciously old** - Must be within one week AND submitted within 2 weeks of the outreach dates.","- **Document is inaccessible or requires permission** - The link must open immediately without requesting access."]}]$tj$::jsonb,
   'repeatable-tasks', 'urgent', 1, 3,
   230, 184, true, 'team', true,
   true, 7, false, 94,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-13', $tj$Build External Help Center / Documentation for Your Product$tj$, $tj$Write step-by-step instructions customers can follow to use your product$tj$,
   $tj$# Build External Help Center / Documentation for Your Product

## Task Description
Create and publish a step-by-step guide that helps customers complete a specific task using your product.

## Requirements
- Guide must walk through at least one complete customer workflow from start to finish
- Must include a minimum of 5 distinct steps with clear instructions for each
- Each step must include either a screenshot, diagram, or visual example
- Must be publicly accessible (not behind a login or paywall)
- Internal documentation, draft documents, or private Google Docs do NOT count

## Evidence Required
- Public URL to the published guide
- Guide must be live and viewable at the time of submission$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the guide publicly accessible?** Open the URL without logging in or signing up - can you view the full guide without any barriers?

2. **Does it have at least 5 clear, numbered or separated steps?** Count the distinct steps in the guide - are there 5 or more that show how to do something specific?

3. **Does each step include a visual element?** Check all steps - does every single one have at least one screenshot, diagram, image, or visual example?

4. **Is it about using a product/tool?** Read through the guide - does it actually teach someone how to USE a specific product or service (not just general advice)?

5. **Is it a complete workflow from start to finish?** Does the guide walk someone through an entire process with a clear beginning and end result?

**Reject if:**

- The URL leads to a login page, requires registration, or shows "access denied/private document"
- It's a Google Doc, Notion page set to private, draft blog post, or internal wiki
- Fewer than 5 steps, or one or more steps are missing visuals (screenshots/images/diagrams)
- It's just a list of tips, a blog post, or general advice article (not a step-by-step walkthrough)
- The guide is about something unrelated to any product/tool, or doesn't show how to actually DO something
- The URL is broken, returns an error, or the page doesn't load$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the guide publicly accessible?** Open the URL without logging in or signing up - can you view the full guide without any barriers?","2. **Does it have at least 5 clear, numbered or separated steps?** Count the distinct steps in the guide - are there 5 or more that show how to do something specific?","3. **Does each step include a visual element?** Check all steps - does every single one have at least one screenshot, diagram, image, or visual example?","4. **Is it about using a product/tool?** Read through the guide - does it actually teach someone how to USE a specific product or service (not just general advice)?","5. **Is it a complete workflow from start to finish?** Does the guide walk someone through an entire process with a clear beginning and end result?"]},{"category":"Reject if","points":["- The URL leads to a login page, requires registration, or shows \"access denied/private document\"","- It's a Google Doc, Notion page set to private, draft blog post, or internal wiki","- Fewer than 5 steps, or one or more steps are missing visuals (screenshots/images/diagrams)","- It's just a list of tips, a blog post, or general advice article (not a step-by-step walkthrough)","- The guide is about something unrelated to any product/tool, or doesn't show how to actually DO something","- The URL is broken, returns an error, or the page doesn't load"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 8,
   180, 144, true, 'team', true,
   false, 7, false, 95,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-10', $tj$Create a Clear, Useful Documentation Article$tj$, $tj$Write docs that explain how your product/service works for users$tj$,
   $tj$# Create a Clear, Useful Documentation Article

## Task Description
Write and publish a documentation article that explains a specific feature or process of your product/service to help users understand how to use it.

## Requirements
- Article must be at least 800 words long
- Must include at least 3 screenshots, diagrams, or visual aids that illustrate the steps or concepts
- Must follow a clear structure: introduction, step-by-step instructions or explanation, and conclusion/summary
- Must be publicly accessible (not behind a login wall unless it's your product's public help center)
- Generic placeholder content, lorem ipsum, or AI-generated text without editing does NOT count

## Evidence Required
- URL to the published documentation article
- Brief explanation (2-3 sentences) of which feature/process you documented and why users need it$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the article publicly accessible?** - Click the provided URL. Can you read the full article without logging in or hitting a paywall? (Exception: If it's in a branded help center like help.productname.com, that's acceptable)

2. **Is the article at least 800 words?** - Copy the article text and paste it into [wordcounter.net](https://wordcounter.net) or a similar tool. Does it show 800+ words?

3. **Does it include at least 3 visual aids?** - Scroll through the article. Can you see at least 3 screenshots, diagrams, flowcharts, or other images that help explain the content? (Decorative header images don't count)

4. **Is it actually documentation content?** - Does the article explain HOW to do something or HOW something works in their product/service? (Should include steps, instructions, or clear explanations - not just marketing copy)

5. **Is it real, edited content?** - Read 2-3 paragraphs. Does it look like genuine documentation written for real users? (Not obvious AI text, not lorem ipsum, not generic template text that could apply to any product)

6. **Did they explain what they documented?** - Did the student provide a brief explanation (2-3 sentences) describing which feature/process they documented and why users need it?

**Reject if:**

- The URL leads to a 404 error, private page, or requires login credentials to view
- The article is under 800 words (use a word counter tool to verify)
- There are fewer than 3 visual aids (screenshots, diagrams, etc.)
- The content is clearly AI-generated and unedited (repetitive phrases, generic statements, no specific product details)
- It's purely marketing/promotional content without actual instructions or explanations
- The article uses placeholder text (lorem ipsum, "insert product name here", etc.)
- The student didn't provide the required 2-3 sentence explanation of what they documented$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the article publicly accessible?** - Click the provided URL. Can you read the full article without logging in or hitting a paywall? (Exception: If it's in a branded help center like help.productname.com, that's acceptable)","2. **Is the article at least 800 words?** - Copy the article text and paste it into [wordcounter.net](https://wordcounter.net) or a similar tool. Does it show 800+ words?","3. **Does it include at least 3 visual aids?** - Scroll through the article. Can you see at least 3 screenshots, diagrams, flowcharts, or other images that help explain the content? (Decorative header images don't count)","4. **Is it actually documentation content?** - Does the article explain HOW to do something or HOW something works in their product/service? (Should include steps, instructions, or clear explanations - not just marketing copy)","5. **Is it real, edited content?** - Read 2-3 paragraphs. Does it look like genuine documentation written for real users? (Not obvious AI text, not lorem ipsum, not generic template text that could apply to any product)","6. **Did they explain what they documented?** - Did the student provide a brief explanation (2-3 sentences) describing which feature/process they documented and why users need it?"]},{"category":"Reject if","points":["- The URL leads to a 404 error, private page, or requires login credentials to view","- The article is under 800 words (use a word counter tool to verify)","- There are fewer than 3 visual aids (screenshots, diagrams, etc.)","- The content is clearly AI-generated and unedited (repetitive phrases, generic statements, no specific product details)","- It's purely marketing/promotional content without actual instructions or explanations","- The article uses placeholder text (lorem ipsum, \"insert product name here\", etc.)","- The student didn't provide the required 2-3 sentence explanation of what they documented"]}]$tj$::jsonb,
   'repeatable-tasks', 'medium', 1, 8,
   180, 144, true, 'team', true,
   true, 14, false, 96,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-14', $tj$Plan When to Incorporate Your Business$tj$, $tj$Decide if and when your business should become a legal entity$tj$,
   $tj$# Plan When to Incorporate Your Business

## Task Description
Create a written plan that explains whether you will incorporate your business and, if yes, when you will do it.

## Requirements
- Must address whether you will incorporate (yes/no decision with reasoning)
- Must specify the target date for incorporation if you plan to incorporate, OR explain why you're staying unincorporated
- Must include at least 2 specific factors that influenced your decision (e.g., revenue threshold, funding needs, liability concerns, tax implications)
- Must be at least 200 words
- Generic incorporation guides or templates without your specific business reasoning do NOT count

## Evidence Required
- URL to a document containing your incorporation plan (Google Doc, Notion page, PDF, or similar)
- Document must be accessible/viewable by reviewers$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the document accessible?** Open the provided URL - can you view the document without requesting permission or logging into a private account?
2. **Does it contain a clear yes/no decision?** Does the document explicitly state whether the student will incorporate their business or remain unincorporated?
3. **Is there a timeline or reasoning for timing?** If incorporating: Is there a specific target date or timeframe mentioned? If NOT incorporating: Is there an explanation for why they're staying unincorporated?
4. **Are there at least 2 specific decision factors?** Does the document mention at least 2 concrete factors that influenced their decision? (Examples: hitting $X revenue, raising funding, liability protection, tax treatment, cost concerns, etc.)
5. **Is it at least 200 words?** Copy the text into a word counter tool (like wordcounter.net) - does it meet the minimum length?
6. **Is it personalized to their business?** Does the plan reference their specific business situation (not just generic incorporation advice that could apply to anyone)?

**Reject if:**

- The document is not accessible (requires permission, login, or returns an error)
- No clear decision is stated about whether to incorporate or not
- No timeline is provided (if incorporating) OR no reasoning for staying unincorporated (if not incorporating)
- Fewer than 2 specific decision factors are mentioned
- Under 200 words
- The document is a generic incorporation guide, template, or copied content without personalization to the student's actual business
- The document doesn't mention the student's business or is entirely theoretical/hypothetical$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the document accessible?** Open the provided URL - can you view the document without requesting permission or logging into a private account?","2. **Does it contain a clear yes/no decision?** Does the document explicitly state whether the student will incorporate their business or remain unincorporated?","3. **Is there a timeline or reasoning for timing?** If incorporating: Is there a specific target date or timeframe mentioned? If NOT incorporating: Is there an explanation for why they're staying unincorporated?","4. **Are there at least 2 specific decision factors?** Does the document mention at least 2 concrete factors that influenced their decision? (Examples: hitting $X revenue, raising funding, liability protection, tax treatment, cost concerns, etc.)","5. **Is it at least 200 words?** Copy the text into a word counter tool (like wordcounter.net) - does it meet the minimum length?","6. **Is it personalized to their business?** Does the plan reference their specific business situation (not just generic incorporation advice that could apply to anyone)?"]},{"category":"Reject if","points":["- The document is not accessible (requires permission, login, or returns an error)","- No clear decision is stated about whether to incorporate or not","- No timeline is provided (if incorporating) OR no reasoning for staying unincorporated (if not incorporating)","- Fewer than 2 specific decision factors are mentioned","- Under 200 words","- The document is a generic incorporation guide, template, or copied content without personalization to the student's actual business","- The document doesn't mention the student's business or is entirely theoretical/hypothetical"]}]$tj$::jsonb,
   'legal-finance', 'low', 1, 2,
   70, 56, true, 'team', true,
   false, 7, false, 97,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-15', $tj$Establish a legal entity$tj$, $tj$Register your company so it can sign contracts, invoice customers and own your product.$tj$,
   $tj$# Establish a legal entity

## Task Description
Choose the right legal form for your startup, prepare the documents and register the company in the official business register of your country (e.g., an SIA in the Register of Enterprises in Latvia).

**Before you start:** decide if this is the right time in 'Plan When to Incorporate Your Business', and agree on ownership in your founders agreement. Registering a company brings costs and yearly duties, so only do it when you need it (e.g., to invoice customers, sign contracts or take investment).

## Requirements
- Compare at least 2 legal forms (e.g., a limited liability company and registering as self-employed) and explain in 3-5 sentences why you chose yours
- Check the current requirements on the official website of the business register: documents, fees, share capital and how to sign and submit
- Agree on the basics as founders: company name, legal address, ownership shares, share capital, and who represents the company
- Ownership shares must match your founders agreement. If they don't, explain why
- Submit the application and get the company registered. A submitted application without a decision does NOT count
- List at least 3 duties your company now has, with deadlines and a person responsible (e.g., bookkeeping, tax registration and reports, annual report)
- A company that a founder already owns only counts if your startup runs through it and all co-founders have agreed to this in writing
- Recommended: ask an accountant, lawyer or mentor to check your documents before you submit them

**Good to know:** in some countries, including Latvia, you may need a temporary bank account to pay in the share capital before the company is registered. That is part of this task. The company's regular account comes next, in 'Apply for a company bank account'.

## Evidence Required
- Company name, registration number, registration date and a link to or screenshot of the entry in the official register
- Comparison of legal forms with your choice and reasons
- Ownership shares and who represents the company
- List of 3+ duties with deadlines and responsible persons
- Document URL with all items above. Hide personal ID numbers, home addresses and signatures$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the company registered?** Search the official business register by name or registration number. Does the entry exist, and does it match what the team submitted?
2. **Was the legal form chosen for a reason?** Are at least 2 forms compared, with 3-5 sentences on why this one fits the team?
3. **Is ownership clear?** Are the ownership shares and the person representing the company listed, and do the shares match the founders agreement or come with an explanation?
4. **Does the team know its duties?** Are at least 3 duties listed, each with a deadline and a person responsible?
5. **Is this the startup's company?** If the company existed before, is there written agreement from all co-founders that the startup runs through it?

**Note for reviewers:**
- **Do NOT ask for** personal ID numbers, home addresses or signatures. Hidden details are correct.

**Reject if:**

- The company can't be found in the official register, or the application is still being processed
- The company belongs to someone outside the team, or to one founder without written agreement from the others
- Only one legal form is considered, or no reasons are given
- Ownership shares are missing, or differ from the founders agreement without an explanation
- Fewer than 3 duties are listed, or they have no deadlines or responsible persons
- The document link is broken or requires access permission$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the company registered?** Search the official business register by name or registration number. Does the entry exist, and does it match what the team submitted?","2. **Was the legal form chosen for a reason?** Are at least 2 forms compared, with 3-5 sentences on why this one fits the team?","3. **Is ownership clear?** Are the ownership shares and the person representing the company listed, and do the shares match the founders agreement or come with an explanation?","4. **Does the team know its duties?** Are at least 3 duties listed, each with a deadline and a person responsible?","5. **Is this the startup's company?** If the company existed before, is there written agreement from all co-founders that the startup runs through it?"]},{"category":"Note for reviewers","points":["- **Do NOT ask for** personal ID numbers, home addresses or signatures. Hidden details are correct."]},{"category":"Reject if","points":["- The company can't be found in the official register, or the application is still being processed","- The company belongs to someone outside the team, or to one founder without written agreement from the others","- Only one legal form is considered, or no reasons are given","- Ownership shares are missing, or differ from the founders agreement without an explanation","- Fewer than 3 duties are listed, or they have no deadlines or responsible persons","- The document link is broken or requires access permission"]}]$tj$::jsonb,
   'legal-finance', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 98,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-16', $tj$Apply for a company bank account$tj$, $tj$Open a bank account in your company's name and keep business money separate from personal money.$tj$,
   $tj$# Apply for a company bank account

## Task Description
Compare your options, apply for a business account in your company's name, and set it up so that all company income and costs go through it.

**Before you start:** your company must be registered. Complete 'Establish a legal entity' first.

## Requirements
- Compare at least 3 providers (banks or licensed payment institutions, e.g., your local bank or an online business account) on monthly fees, payment costs, online payments and what they ask from new companies
- Choose one and explain why in 2-3 sentences
- Prepare what providers usually ask for: company registration number, ID of the person who represents the company, ownership details, a short description of your business model, and where your money will come from
- Apply for an account in the company's name. Personal accounts do NOT count, even if you use them for business
- The account must be open and active. If your application is refused, apply to at least one other provider. Two refusals with written proof also count as completing the task, because the decision is not in your hands
- Decide who can make payments and who checks them, and write it down

## Evidence Required
- Comparison of 3 providers with your choice and reason
- Proof that the account is open (e.g., confirmation from the provider or a screenshot showing the company name), or written proof of 2 refusals
- Short note on who can make payments and who checks them
- Document URL with all items above
- Hide the full account number, balance, card details, passwords and personal ID numbers. Never share login details$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Were at least 3 providers compared?** Does the comparison cover monthly fees, payment costs, online payments and requirements for new companies?
2. **Is the choice explained?** Are there 2-3 sentences on why this provider fits the company?
3. **Is the account open and in the company's name?** Does the confirmation or screenshot show the registered company name, not a person's name?
4. **If there is no account, are there 2 refusals?** Is there written proof that 2 different providers refused the application?
5. **Are payment rules written down?** Is it clear who can make payments and who checks them?

**Note for reviewers:**
- **Do NOT ask for** the full account number, balance or login details. Hidden details are correct.

**Reject if:**

- The account belongs to a person, not the company
- The application was only started or is still waiting for a decision (the team can submit again once they have an answer)
- Fewer than 3 providers were compared, or no reason is given for the choice
- The company name on the proof doesn't match the team's registered company
- There is no note on who can make payments
- The proof is clearly edited or the document link doesn't work$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Were at least 3 providers compared?** Does the comparison cover monthly fees, payment costs, online payments and requirements for new companies?","2. **Is the choice explained?** Are there 2-3 sentences on why this provider fits the company?","3. **Is the account open and in the company's name?** Does the confirmation or screenshot show the registered company name, not a person's name?","4. **If there is no account, are there 2 refusals?** Is there written proof that 2 different providers refused the application?","5. **Are payment rules written down?** Is it clear who can make payments and who checks them?"]},{"category":"Note for reviewers","points":["- **Do NOT ask for** the full account number, balance or login details. Hidden details are correct."]},{"category":"Reject if","points":["- The account belongs to a person, not the company","- The application was only started or is still waiting for a decision (the team can submit again once they have an answer)","- Fewer than 3 providers were compared, or no reason is given for the choice","- The company name on the proof doesn't match the team's registered company","- There is no note on who can make payments","- The proof is clearly edited or the document link doesn't work"]}]$tj$::jsonb,
   'legal-finance', 'medium', 1, 3,
   130, 104, true, 'team', true,
   false, 7, false, 99,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-17', $tj$Craft a Sales Presentation$tj$, $tj$pitch your product to potential customers and close deals$tj$,
   $tj$# Craft a Sales Presentation

## Task Description
Create and deliver a sales presentation pitching your startup's product to potential customers, then successfully close at least one deal.

## Requirements
- Presentation must be at least 5 slides covering: problem, solution, pricing, and call-to-action
- Must pitch to at least 3 different potential customers (not friends/family)
- Must receive at least one written commitment to purchase/sign up (signed agreement, payment confirmation, email commitment, or contract)
- Practice pitches to teammates or mentors do NOT count toward the 3 customer requirement
- Customers must be from your actual target market

## Evidence Required
- Link to your presentation deck (Google Slides, PDF, or similar)
- Screenshot or photo showing proof of at least one closed deal (signed agreement, payment confirmation, email commitment, or contract)
- Brief written summary (100+ words) describing who you pitched to and the outcome of each pitch$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the presentation deck contain at least 5 slides?** Open the linked presentation and count the slides yourself.

2. **Does the deck cover all 4 required topics?** Verify the presentation includes slides about: (1) the problem, (2) the solution/product, (3) pricing, and (4) a call-to-action.

3. **Is there proof of at least ONE closed deal?** Look for a screenshot/photo showing a signed agreement, payment confirmation, email commitment, or contract from a real customer.

4. **Does the written summary describe pitching to 3 different customers?** Read the summary - does it mention 3 specific, different people/companies they pitched to (with names or descriptions)?

5. **Is the written summary at least 100 words AND describes outcomes?** Count the words and check that they explain what happened in each pitch (not just "I pitched to 3 people").

6. **Do the customers appear to be real potential buyers (not friends/family)?** Based on the summary, are these people from the target market who would actually use/buy the product?

**Reject if:**

- The presentation link doesn't work or requires special access permissions
- The deck has fewer than 5 slides or is missing any of the 4 required topics
- No proof of a closed deal is provided (no screenshot/photo of commitment)
- The summary mentions pitching to friends, family members, or teammates
- The summary is under 100 words or just lists names without describing what happened
- The "customers" are clearly fake (generic names, suspicious timing, or the student admits practice pitches)
- The closed deal proof is obviously fabricated (edited screenshots, fake signatures)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the presentation deck contain at least 5 slides?** Open the linked presentation and count the slides yourself.","2. **Does the deck cover all 4 required topics?** Verify the presentation includes slides about: (1) the problem, (2) the solution/product, (3) pricing, and (4) a call-to-action.","3. **Is there proof of at least ONE closed deal?** Look for a screenshot/photo showing a signed agreement, payment confirmation, email commitment, or contract from a real customer.","4. **Does the written summary describe pitching to 3 different customers?** Read the summary - does it mention 3 specific, different people/companies they pitched to (with names or descriptions)?","5. **Is the written summary at least 100 words AND describes outcomes?** Count the words and check that they explain what happened in each pitch (not just \"I pitched to 3 people\").","6. **Do the customers appear to be real potential buyers (not friends/family)?** Based on the summary, are these people from the target market who would actually use/buy the product?"]},{"category":"Reject if","points":["- The presentation link doesn't work or requires special access permissions","- The deck has fewer than 5 slides or is missing any of the 4 required topics","- No proof of a closed deal is provided (no screenshot/photo of commitment)","- The summary mentions pitching to friends, family members, or teammates","- The summary is under 100 words or just lists names without describing what happened","- The \"customers\" are clearly fake (generic names, suspicious timing, or the student admits practice pitches)","- The closed deal proof is obviously fabricated (edited screenshots, fake signatures)"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 16,
   360, 288, true, 'team', true,
   false, 7, false, 100,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-18', $tj$Post Your Business on 5 Industry Directories$tj$, $tj$Get your business listed in 5 industry directories to boost discoverability$tj$,
   $tj$# Post Your Business on 5 Industry Directories

## Task Description
Submit your business to 5 relevant online industry directories to increase your online presence and discoverability.

## Requirements
- Must submit to exactly 5 different industry directories (e.g., Yelp, Google Business Profile, industry-specific directories)
- Each directory must be publicly accessible and relevant to your business type
- All 5 listings must be live and publicly viewable at time of submission
- Free directory listings count, but social media profiles do NOT count as directories
- Each listing must include at minimum: business name, description, and contact information

## Evidence Required
- Single document (Google Doc, PDF, or spreadsheet) containing links to all 5 live directory listings
- Document must include the name of each directory next to its corresponding link$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. Does the document contain exactly 5 directory links (not more, not less)?

2. Click each link - does it lead to a live, publicly viewable business listing (not a login page, not a "pending approval" page)?

3. Are all 5 links to actual business directories (like Yelp, Google Business Profile, industry-specific directories) and NOT social media profiles (Facebook, LinkedIn, Instagram, Twitter)?

4. Check each listing - does it include at minimum: business name, business description, and contact information?

5. Are all 5 directories different from each other (no duplicate submissions to the same platform)?

6. Is each directory relevant to a business type (not personal profile sites, not random link farms)?

**Reject if:**

- Any link leads to a "pending approval" or login-required page instead of a public listing
- Any of the 5 submissions are social media profiles (Facebook page, LinkedIn company page, etc.)
- Multiple links point to the same directory/platform (e.g., two different Google Business listings)
- Any listing is missing business name, description, OR contact information
- Links point to obviously fake/spam directories (sites that exist only to collect submissions with no real traffic or purpose)
- The document format makes it impossible to verify the links (e.g., screenshots instead of clickable links)
- Fewer than 5 working links are provided$tj$,
   $tj$[{"category":"What to evaluate","points":["1. Does the document contain exactly 5 directory links (not more, not less)?","2. Click each link - does it lead to a live, publicly viewable business listing (not a login page, not a \"pending approval\" page)?","3. Are all 5 links to actual business directories (like Yelp, Google Business Profile, industry-specific directories) and NOT social media profiles (Facebook, LinkedIn, Instagram, Twitter)?","4. Check each listing - does it include at minimum: business name, business description, and contact information?","5. Are all 5 directories different from each other (no duplicate submissions to the same platform)?","6. Is each directory relevant to a business type (not personal profile sites, not random link farms)?"]},{"category":"Reject if","points":["- Any link leads to a \"pending approval\" or login-required page instead of a public listing","- Any of the 5 submissions are social media profiles (Facebook page, LinkedIn company page, etc.)","- Multiple links point to the same directory/platform (e.g., two different Google Business listings)","- Any listing is missing business name, description, OR contact information","- Links point to obviously fake/spam directories (sites that exist only to collect submissions with no real traffic or purpose)","- The document format makes it impossible to verify the links (e.g., screenshots instead of clickable links)","- Fewer than 5 working links are provided"]}]$tj$::jsonb,
   'customer-acquisition', 'medium', 1, 3,
   130, 104, true, 'team', true,
   false, 7, false, 101,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-19', $tj$Film your Product Demo for Social Sharing$tj$, $tj$Shoot a 30-60 second product demo video, post it on social media and report how it did$tj$,
   $tj$# Film your Product Demo for Social Sharing

## Task Description
Create a 30-60 second product demo video that showcases your product's core features and is optimized for social media sharing. Post it on at least one social media channel and report how people reacted.

## Requirements
- Video must be between 30-60 seconds in length
- Must demonstrate at least one core feature of your product in action
- Must include captions or text overlays (videos are often watched on mute)
- Must be in vertical (9:16) or square (1:1) format suitable for Instagram, TikTok, or LinkedIn
- Screen recordings alone do NOT count - must show the product being used or explained
- Must post the video publicly on at least one social media channel (e.g., Instagram, TikTok, LinkedIn, Facebook, X, or YouTube Shorts), from your startup's or a team member's account
- Post must say what the product is and include a link or a clear next step for viewers
- At least 3 days after posting, report the results: views, reactions (likes, comments, shares), and 2-3 sentences on what you learned
- There is no minimum number of views or reactions, but you must report the real numbers

## Evidence Required
- Public link to your video (YouTube, Vimeo, Loom, or direct file link)
- Link must be accessible without login
- Link to the published social media post
- Screenshot of the post showing the date and the number of views and reactions, taken at least 3 days after posting
- Your 2-3 sentences on what you learned$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the video accessible?** - Click the provided link. Does it open without requiring a login or password?

2. **Is the video length correct?** - Watch the full video. Is it between 30-60 seconds long?

3. **Does it show a real product demo?** - Does the video demonstrate at least one actual feature of a product in action (not just slides, not just talking, not just a screen recording with no explanation)?

4. **Are there captions or text overlays?** - Watch the video on mute. Can you understand what's being demonstrated through visible text, captions, or overlays?

5. **Is the format social-media ready?** - Is the video in vertical (phone-style tall) or square format, not traditional horizontal/landscape?

6. **Was the video posted on social media?** - Is there a link to a public post on at least one channel, and does the post say what the product is and give viewers a link or clear next step? Some platforms ask you to log in to see a post. If so, check the screenshot instead.

7. **Are the results reported?** - Is there a screenshot showing views and reactions at least 3 days after posting, plus 2-3 sentences on what the team learned?

**Note for reviewers:**
- **Do NOT reject because of low views or few reactions.** Judge whether the video was posted and the real numbers were reported.

**Reject if:**

- Video link is broken, private, or requires login to view
- Video is under 30 seconds or over 60 seconds
- Video is only a screen recording with no demonstration or explanation of features
- Video is a slideshow, pitch deck, or just someone talking without showing the product
- Video has no text overlays or captions at all
- Video is in horizontal/landscape format only (widescreen)
- The "product" is clearly fake or created just to complete this task
- The video was not posted publicly on any social media channel
- No views and reactions are reported, or the screenshot doesn't match the post
- There is no explanation of what the team learned$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the video accessible?** - Click the provided link. Does it open without requiring a login or password?","2. **Is the video length correct?** - Watch the full video. Is it between 30-60 seconds long?","3. **Does it show a real product demo?** - Does the video demonstrate at least one actual feature of a product in action (not just slides, not just talking, not just a screen recording with no explanation)?","4. **Are there captions or text overlays?** - Watch the video on mute. Can you understand what's being demonstrated through visible text, captions, or overlays?","5. **Is the format social-media ready?** - Is the video in vertical (phone-style tall) or square format, not traditional horizontal/landscape?","6. **Was the video posted on social media?** - Is there a link to a public post on at least one channel, and does the post say what the product is and give viewers a link or clear next step? Some platforms ask you to log in to see a post. If so, check the screenshot instead.","7. **Are the results reported?** - Is there a screenshot showing views and reactions at least 3 days after posting, plus 2-3 sentences on what the team learned?"]},{"category":"Note for reviewers","points":["- **Do NOT reject because of low views or few reactions.** Judge whether the video was posted and the real numbers were reported."]},{"category":"Reject if","points":["- Video link is broken, private, or requires login to view","- Video is under 30 seconds or over 60 seconds","- Video is only a screen recording with no demonstration or explanation of features","- Video is a slideshow, pitch deck, or just someone talking without showing the product","- Video has no text overlays or captions at all","- Video is in horizontal/landscape format only (widescreen)","- The \"product\" is clearly fake or created just to complete this task","- The video was not posted publicly on any social media channel","- No views and reactions are reported, or the screenshot doesn't match the post","- There is no explanation of what the team learned"]}]$tj$::jsonb,
   'customer-acquisition', 'medium', 1, 3,
   130, 104, true, 'team', true,
   false, 7, false, 102,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-20', $tj$Build Your Credibility as a Founder$tj$, $tj$Establish your founder reputation to attract investors, talent, and customers$tj$,
   $tj$# Build Your Credibility as a Founder

## Task Description
Create and publish public content that demonstrates your expertise and attracts at least 100 documented engagements from your target audience.

## Requirements
- Publish at least 3 pieces of original content (blog posts, Twitter threads, LinkedIn articles, or videos) on topics relevant to your startup domain
- Achieve a combined minimum of 100 measurable engagements (likes, comments, shares, retweets, or views with comments)
- Content must be publicly accessible and include your real name/identity
- Self-engagement, bot activity, and engagement from friends/family you directly asked do NOT count

## Evidence Required
- Document URL linking to a single page/document that contains:
 - Links to all 3+ published content pieces with timestamps
 - Screenshots showing engagement metrics for each piece (with date visible)
 - Brief explanation (100 words max) of your target audience and key insights gained$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there 3+ separate content pieces linked?** Click each link to verify they are distinct pieces of public content (blog posts, Twitter threads, LinkedIn articles, or videos) - not just comments or replies to others' content.

2. **Is each piece substantive?** For written content, does it appear to be at least 300 words (roughly 2-3 scroll-lengths on mobile)? For videos, is the timestamp at least 2 minutes long?

3. **Does the content show the founder's real identity?** Is there a real name, profile photo, or professional identity visible on the published content (not an anonymous or pseudonymous account)?

4. **Do the screenshots show 100+ total engagements?** Add up all visible likes, comments, shares, retweets, or video views-with-comments across all screenshots. Do they total at least 100? Check that dates are visible on the screenshots.

5. **Is the content relevant to a startup/business domain?** Does the content discuss industry topics, entrepreneurship, product development, or business insights (not personal lifestyle, memes, or completely unrelated topics)?

**Reject if:**

- Links are broken, lead to private/restricted content, or require login to view
- Content pieces are just short comments, replies, or reshares without original substance
- Engagement numbers are clearly inflated (e.g., 500 likes but only 2 followers, all comments say "nice post", or suspicious patterns like all engagement from accounts created the same day)
- Screenshots are obviously edited/photoshopped (mismatched fonts, impossible numbers, cropping that hides key information)
- The submission is missing any required component (links, screenshots with dates, or the audience explanation)
- Content was clearly created solely for this task with no genuine audience building effort (posted all 3 pieces on the same day with no prior account history)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there 3+ separate content pieces linked?** Click each link to verify they are distinct pieces of public content (blog posts, Twitter threads, LinkedIn articles, or videos) - not just comments or replies to others' content.","2. **Is each piece substantive?** For written content, does it appear to be at least 300 words (roughly 2-3 scroll-lengths on mobile)? For videos, is the timestamp at least 2 minutes long?","3. **Does the content show the founder's real identity?** Is there a real name, profile photo, or professional identity visible on the published content (not an anonymous or pseudonymous account)?","4. **Do the screenshots show 100+ total engagements?** Add up all visible likes, comments, shares, retweets, or video views-with-comments across all screenshots. Do they total at least 100? Check that dates are visible on the screenshots.","5. **Is the content relevant to a startup/business domain?** Does the content discuss industry topics, entrepreneurship, product development, or business insights (not personal lifestyle, memes, or completely unrelated topics)?"]},{"category":"Reject if","points":["- Links are broken, lead to private/restricted content, or require login to view","- Content pieces are just short comments, replies, or reshares without original substance","- Engagement numbers are clearly inflated (e.g., 500 likes but only 2 followers, all comments say \"nice post\", or suspicious patterns like all engagement from accounts created the same day)","- Screenshots are obviously edited/photoshopped (mismatched fonts, impossible numbers, cropping that hides key information)","- The submission is missing any required component (links, screenshots with dates, or the audience explanation)","- Content was clearly created solely for this task with no genuine audience building effort (posted all 3 pieces on the same day with no prior account history)"]}]$tj$::jsonb,
   'team-growth', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 103,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-11', $tj$Create a Blog Post About Your Business$tj$, $tj$Write and publish a business article to attract customers$tj$,
   $tj$# Create a Blog Post About Your Business

## Task Description
Write and publish a blog post about your business that demonstrates your expertise and attracts potential customers.

## Requirements
- Blog post must be at least 500 words
- Must be published on a public platform (Medium, your website, LinkedIn, etc.)
- Must be specifically about your business, product, or industry expertise
- Must include at least one clear call-to-action for readers
- AI-generated content without substantial editing does NOT count

## Evidence Required
- URL to the published blog post (must be publicly accessible)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the blog post publicly accessible?** Click the provided URL - does it load without requiring login or password?

2. **Is it at least 500 words?** Copy the text and paste it into a word counter (like wordcounter.net) - does it show 500+ words?

3. **Is it about the student's actual business?** Does the post mention a specific product, service, or business (not just generic industry advice)?

4. **Does it include a call-to-action?** Is there at least one clear prompt asking readers to do something (visit website, try product, contact them, etc.)?

5. **Does it appear to be substantially original?** Copy a unique sentence from the middle of the post and Google it in quotes - does it only appear on their blog (not copied from elsewhere)?

**Reject if:**

- The URL is broken, private, or requires login credentials
- The post is under 500 words (use a word counter to verify)
- The post is entirely generic content with no mention of their specific business/product
- The content is clearly 100% unedited AI output (repetitive phrasing, generic statements, no personal voice or specific examples)
- The post is plagiarized (Google search shows it's copied from another source)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the blog post publicly accessible?** Click the provided URL - does it load without requiring login or password?","2. **Is it at least 500 words?** Copy the text and paste it into a word counter (like wordcounter.net) - does it show 500+ words?","3. **Is it about the student's actual business?** Does the post mention a specific product, service, or business (not just generic industry advice)?","4. **Does it include a call-to-action?** Is there at least one clear prompt asking readers to do something (visit website, try product, contact them, etc.)?","5. **Does it appear to be substantially original?** Copy a unique sentence from the middle of the post and Google it in quotes - does it only appear on their blog (not copied from elsewhere)?"]},{"category":"Reject if","points":["- The URL is broken, private, or requires login credentials","- The post is under 500 words (use a word counter to verify)","- The post is entirely generic content with no mention of their specific business/product","- The content is clearly 100% unedited AI output (repetitive phrasing, generic statements, no personal voice or specific examples)","- The post is plagiarized (Google search shows it's copied from another source)"]}]$tj$::jsonb,
   'repeatable-tasks', 'medium', 1, 3,
   130, 104, true, 'team', true,
   true, 7, false, 104,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-21', $tj$Map Your Social Content Calendar for 30 Days$tj$, $tj$Schedule 30 days of social posts across your chosen platforms.$tj$,
   $tj$# Map Your Social Content Calendar for 30 Days

## Task Description
Create and schedule 30 days worth of social media posts across at least 2 platforms for your startup.

## Requirements
- Must include exactly 30 days of scheduled content (minimum 1 post per day)
- Must cover at least 2 different social media platforms
- Each post must include the scheduled date/time and actual content (text, images, or video)
- Must be relevant to your startup's niche or industry
- Content calendar templates with no dates or generic placeholder text do NOT count

## Evidence Required
- Link to your content calendar (Google Sheet, Notion, Trello, or similar tool)
- Calendar must be viewable/accessible via the shared link$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the calendar contain exactly 30 days of scheduled posts?** Count the entries - there should be content planned for 30 separate days with specific dates listed.

2. **Are at least 2 different social media platforms included?** Check if posts are designated for at least 2 platforms (e.g., Instagram, Twitter, LinkedIn, Facebook, TikTok).

3. **Does each post include both a scheduled date/time AND actual content?** Verify that posts aren't just placeholders - they should have real text, image descriptions, or video concepts written out.

4. **Can you access and view the full calendar?** Click the provided link - does it open without requiring special permissions or login credentials?

5. **Is the content specific to a real startup/business?** The posts should reference specific products, services, or industry topics (not generic "Post about our product" templates).

**Reject if:**
- The calendar has fewer than 30 days of content or uses generic placeholders like "Post content here" or "TBD"
- Only 1 social media platform is included, or platforms aren't clearly labeled
- The link is broken, requires login credentials, or shows a "request access" page
- The content is clearly AI-generated filler with no real startup/business context (all posts look identical or use repetitive templates)
- The dates are missing, unrealistic (all scheduled for the same day), or not in chronological order$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the calendar contain exactly 30 days of scheduled posts?** Count the entries - there should be content planned for 30 separate days with specific dates listed.","2. **Are at least 2 different social media platforms included?** Check if posts are designated for at least 2 platforms (e.g., Instagram, Twitter, LinkedIn, Facebook, TikTok).","3. **Does each post include both a scheduled date/time AND actual content?** Verify that posts aren't just placeholders - they should have real text, image descriptions, or video concepts written out.","4. **Can you access and view the full calendar?** Click the provided link - does it open without requiring special permissions or login credentials?","5. **Is the content specific to a real startup/business?** The posts should reference specific products, services, or industry topics (not generic \"Post about our product\" templates)."]},{"category":"Reject if","points":["- The calendar has fewer than 30 days of content or uses generic placeholders like \"Post content here\" or \"TBD\"","- Only 1 social media platform is included, or platforms aren't clearly labeled","- The link is broken, requires login credentials, or shows a \"request access\" page","- The content is clearly AI-generated filler with no real startup/business context (all posts look identical or use repetitive templates)","- The dates are missing, unrealistic (all scheduled for the same day), or not in chronological order"]}]$tj$::jsonb,
   'customer-acquisition', 'high', 1, 12,
   270, 216, true, 'team', true,
   false, 7, false, 105,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-22', $tj$Get 1,000 followers on your chosen platform$tj$, $tj$Build an audience of 1,000 followers for your startup on your chosen social platform$tj$,
   $tj$# Get 1,000 followers on your chosen platform

## Task Description
Grow an authentic audience of 1,000 followers for your startup on a single social media platform of your choice.

## Requirements
- Must reach exactly 1,000 or more followers on one platform (Twitter, Instagram, LinkedIn, TikTok, or YouTube)
- Use one of these two accounts:
  - **Your startup's account:** created and run by your team, with your startup's name and product on the profile. All of its followers count
  - **A founder's personal account:** only followers gained since you joined the StartSchool programme count, so you need 1,000 NEW followers on top of your starting number. The profile must mention your startup, and at least 5 of your last 10 posts must be about it
- Account must not be purchased or transferred from someone else
- Followers must be organic (bot followers, follow-for-follow schemes, and purchased followers do not count)
- Must maintain at least 2% average engagement rate (likes, comments, shares) across your last 10 posts
- Account must be at least 30 days old at time of submission

## Evidence Required
- Link to your public social media profile showing follower count
- Screenshot of platform analytics showing engagement metrics for last 10 posts
- For a founder's personal account: proof of your follower count when you joined the programme (a dated screenshot, or platform analytics showing follower growth since that date) and the number gained since then
- Brief explanation (100 words max) of your growth strategy$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the profile link public and accessible?** Click the provided link - can you view the profile and follower count without logging in or requesting access?

2. **Does the account show 1,000+ followers?** Check the follower count displayed on the public profile - is it 1,000 or higher? For a founder's personal account, subtract the follower count from when they joined the programme. The number gained since then must be 1,000 or higher.

3. **Does the account appear organic?** Look at the last 10 posts - do they have genuine comments and engagement (not just emoji spam or generic bot comments like "nice post!")?

4. **Is there evidence of a real person behind the account?** Does the content show consistent posting style, authentic captions, and meaningful responses to comments (not copy-paste replies)?

5. **Does the analytics screenshot match the profile?** Check if the username in the analytics screenshot matches the submitted profile link, and shows data for at least 10 recent posts.

6. **Is the engagement rate reasonable?** Based on the analytics, do posts typically get at least 20+ combined interactions (likes/comments/shares) for 1,000 followers? (This indicates ~2% engagement minimum)

7. **Is it the right account?** Is it either the startup's own account (startup name and product on the profile), or a founder's personal account that mentions the startup, has at least 5 of the last 10 posts about it, and comes with proof of the starting follower count?

**Reject if:**

- Profile is private, deleted, or link doesn't work
- Follower count is below 1,000
- It is a founder's personal account and fewer than 1,000 followers were gained since joining the programme, or there is no proof of the starting count
- The account has no clear connection to the startup
- Most followers have no profile pictures, random usernames (like "user847392"), or zero posts (signs of bots)
- Account shows obvious follow-for-follow behavior (following nearly the same number as followers, like 998 following/1,000 followers)
- All engagement appears in first hour of posting then stops (indicates follow pods or engagement groups)
- Analytics screenshot is clearly edited (mismatched fonts, blurry numbers, different usernames)
- No growth strategy explanation provided, or explanation is under 50 words$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the profile link public and accessible?** Click the provided link - can you view the profile and follower count without logging in or requesting access?","2. **Does the account show 1,000+ followers?** Check the follower count displayed on the public profile - is it 1,000 or higher? For a founder's personal account, subtract the follower count from when they joined the programme. The number gained since then must be 1,000 or higher.","3. **Does the account appear organic?** Look at the last 10 posts - do they have genuine comments and engagement (not just emoji spam or generic bot comments like \"nice post!\")?","4. **Is there evidence of a real person behind the account?** Does the content show consistent posting style, authentic captions, and meaningful responses to comments (not copy-paste replies)?","5. **Does the analytics screenshot match the profile?** Check if the username in the analytics screenshot matches the submitted profile link, and shows data for at least 10 recent posts.","6. **Is the engagement rate reasonable?** Based on the analytics, do posts typically get at least 20+ combined interactions (likes/comments/shares) for 1,000 followers? (This indicates ~2% engagement minimum)","7. **Is it the right account?** Is it either the startup's own account (startup name and product on the profile), or a founder's personal account that mentions the startup, has at least 5 of the last 10 posts about it, and comes with proof of the starting follower count?"]},{"category":"Reject if","points":["- Profile is private, deleted, or link doesn't work","- Follower count is below 1,000","- It is a founder's personal account and fewer than 1,000 followers were gained since joining the programme, or there is no proof of the starting count","- The account has no clear connection to the startup","- Most followers have no profile pictures, random usernames (like \"user847392\"), or zero posts (signs of bots)","- Account shows obvious follow-for-follow behavior (following nearly the same number as followers, like 998 following/1,000 followers)","- All engagement appears in first hour of posting then stops (indicates follow pods or engagement groups)","- Analytics screenshot is clearly edited (mismatched fonts, blurry numbers, different usernames)","- No growth strategy explanation provided, or explanation is under 50 words"]}]$tj$::jsonb,
   'customer-acquisition', 'high', 1, 30,
   450, 360, true, 'team', true,
   false, 7, false, 106,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-23', $tj$Build a Mini Community of 100 Engaged Members$tj$, $tj$recruit 100 people genuinely interested in what you're building$tj$,
   $tj$# Build a Mini Community of 100 Engaged Members

## Task Description
Recruit and gather 100 people who are genuinely interested in what you're building into a community space.

## Requirements
- Must have exactly 100 or more members in your community
- Community must be in a dedicated space (Discord server, Slack workspace, Telegram group, WhatsApp community, or similar platform)
- At least 30% of members (30+ people) must have engaged in the last 7 days (posted, reacted, or commented)
- Members must have joined voluntarily - purchased lists, bot accounts, or incentivized joins do NOT count
- Community must be related to your startup/project (not a random group you're already part of)

## Evidence Required
- Link to your community space with visible member count
- Screenshot showing recent activity from at least 30 unique members in the past 7 days
- Brief explanation (2-3 sentences) of what your community is about and how you recruited members$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the member count 100 or more?** - Check the community link/screenshot for visible member count showing ≥100 members
2. **Is this a dedicated community space?** - Verify it's a Discord, Slack, Telegram, WhatsApp Community, or similar platform (not just a comment section or social media followers)
3. **Are there 30+ unique members active in the last 7 days?** - Count unique usernames who posted, reacted, or commented in the screenshot - must see at least 30 different people
4. **Does the activity look genuine?** - Check that messages are substantive (not just "hi" or emoji spam) and from accounts that appear real (profile pictures, varied usernames, natural conversation)
5. **Is the community related to a startup/project?** - Read the brief explanation and check the community name/description - it should be about building something specific (not a general interest group)

**Reject if:**

- Member count is below 100 or not clearly visible
- The "community" is just social media followers, email list subscribers, or website traffic (must be an interactive group space)
- Fewer than 30 unique members shown as active in the past 7 days, or activity timestamps are older than 7 days
- Activity appears fake (repetitive messages, bot-like usernames, obvious spam, or members offering rewards/payment for joining)
- Student is submitting an existing community they didn't create, or a random group unrelated to any startup/project$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the member count 100 or more?** - Check the community link/screenshot for visible member count showing ≥100 members","2. **Is this a dedicated community space?** - Verify it's a Discord, Slack, Telegram, WhatsApp Community, or similar platform (not just a comment section or social media followers)","3. **Are there 30+ unique members active in the last 7 days?** - Count unique usernames who posted, reacted, or commented in the screenshot - must see at least 30 different people","4. **Does the activity look genuine?** - Check that messages are substantive (not just \"hi\" or emoji spam) and from accounts that appear real (profile pictures, varied usernames, natural conversation)","5. **Is the community related to a startup/project?** - Read the brief explanation and check the community name/description - it should be about building something specific (not a general interest group)"]},{"category":"Reject if","points":["- Member count is below 100 or not clearly visible","- The \"community\" is just social media followers, email list subscribers, or website traffic (must be an interactive group space)","- Fewer than 30 unique members shown as active in the past 7 days, or activity timestamps are older than 7 days","- Activity appears fake (repetitive messages, bot-like usernames, obvious spam, or members offering rewards/payment for joining)","- Student is submitting an existing community they didn't create, or a random group unrelated to any startup/project"]}]$tj$::jsonb,
   'customer-acquisition', 'medium', 1, 20,
   300, 240, true, 'team', true,
   false, 7, false, 107,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-24', $tj$Find 10 Micro-Influencers in Your Niche$tj$, $tj$Identify 10 creators with engaged audiences in your niche and contact at least 5 of them about working together$tj$,
   $tj$# Find 10 Micro-Influencers in Your Niche

## Task Description
Identify and compile a list of 10 micro-influencers who create content in your startup's niche and have genuinely engaged audiences. Then contact at least 5 of them with a concrete idea for working together.

## Requirements
**Step 1: Make your list**
- Each influencer must have between 1,000 and 100,000 followers on at least one platform
- Must include their engagement rate (likes + comments ÷ followers) for their last 3 posts
- At least 7 out of 10 must have an engagement rate above 2%
- All influencers must be actively posting (at least 1 post in the last 30 days)
- Generic celebrity accounts or inactive profiles do NOT count

**Step 2: Contact at least 5 of them**
- Pick the 5 or more influencers who fit your target customers best
- Send each one a personal message that mentions something specific about their content and says why your product fits their audience
- Each message must include a concrete offer (e.g., free access in exchange for honest feedback, a product review, a giveaway, a commission on sales, or a paid post)
- At least 5 days after sending, record the result for each person: what they said, or "no reply"
- Write 3-5 sentences on what you learned and what you will do next (e.g., which collaboration you will start, or how you will change your offer)
- You do NOT need a reply or an agreed collaboration to pass

## Evidence Required
- A spreadsheet or document containing: influencer name, platform, handle/link, follower count, engagement rate calculation, and niche relevance
- For each influencer you contacted: date sent, your offer, and the result
- Screenshots of all messages sent (at least 5) and any replies
- Your 3-5 sentences on what you learned and what you will do next
- Document must be accessible via the submitted URL$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document contain exactly 10 influencers with all required information?** Check that each row/entry includes: influencer name, platform (Instagram/TikTok/YouTube/etc.), handle or profile link, follower count, engagement rate, and niche relevance description.

2. **Are at least 7 influencers showing engagement rates above 2%?** Look at the engagement rate column - count how many show percentages greater than 2%. Must be at least 7 out of 10.

3. **Do the follower counts fall between 1,000 and 100,000?** Verify each influencer listed has follower counts within this range (no mega-influencers with 500K followers, no accounts with 200 followers).

4. **Can you verify at least 3 profiles are real and active?** Click on 3 random profile links from the list. Do the accounts exist? Can you see they've posted within the last 30 days?

5. **Is the engagement rate math correct for at least 2 profiles you check?** Pick 2 influencers and visit their profiles. Check their last 3 posts. Does (total likes + total comments) ÷ followers ÷ 3 roughly equal the listed engagement rate?

6. **Were at least 5 influencers from the list contacted?** Are there screenshots of at least 5 sent messages, each with something specific about that person's content and a concrete offer?

7. **Are the results and conclusions reported?** Is there a result for each person contacted (a reply or "no reply"), recorded at least 5 days after sending, plus 3-5 sentences on what the team learned and will do next?

**Note for reviewers:**
- **Do NOT reject because influencers didn't reply or said no.** Teams can't control that. Judge the quality of the messages and what the team learned.

**Reject if:**

- The document link is broken, requires login access, or asks for permission
- Fewer than 10 influencers are listed, or fewer than 7 have engagement rates above 2%
- Any influencer has followers outside the 1,000-100,000 range
- Multiple profiles you check don't exist, are private, or haven't posted in 30+ days
- The engagement rates appear fabricated (when you check, the math is way off)
- The list includes obvious celebrities, brand accounts, or meme pages with no niche relevance
- All 10 influencers are from the same "top influencer" list found on Google (copy-pasted)
- Fewer than 5 influencers were contacted, or the messages are only drafts
- The messages are the same text with only the name changed, or don't include a concrete offer
- Results or conclusions are missing$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document contain exactly 10 influencers with all required information?** Check that each row/entry includes: influencer name, platform (Instagram/TikTok/YouTube/etc.), handle or profile link, follower count, engagement rate, and niche relevance description.","2. **Are at least 7 influencers showing engagement rates above 2%?** Look at the engagement rate column - count how many show percentages greater than 2%. Must be at least 7 out of 10.","3. **Do the follower counts fall between 1,000 and 100,000?** Verify each influencer listed has follower counts within this range (no mega-influencers with 500K followers, no accounts with 200 followers).","4. **Can you verify at least 3 profiles are real and active?** Click on 3 random profile links from the list. Do the accounts exist? Can you see they've posted within the last 30 days?","5. **Is the engagement rate math correct for at least 2 profiles you check?** Pick 2 influencers and visit their profiles. Check their last 3 posts. Does (total likes + total comments) ÷ followers ÷ 3 roughly equal the listed engagement rate?","6. **Were at least 5 influencers from the list contacted?** Are there screenshots of at least 5 sent messages, each with something specific about that person's content and a concrete offer?","7. **Are the results and conclusions reported?** Is there a result for each person contacted (a reply or \"no reply\"), recorded at least 5 days after sending, plus 3-5 sentences on what the team learned and will do next?"]},{"category":"Note for reviewers","points":["- **Do NOT reject because influencers didn't reply or said no.** Teams can't control that. Judge the quality of the messages and what the team learned."]},{"category":"Reject if","points":["- The document link is broken, requires login access, or asks for permission","- Fewer than 10 influencers are listed, or fewer than 7 have engagement rates above 2%","- Any influencer has followers outside the 1,000-100,000 range","- Multiple profiles you check don't exist, are private, or haven't posted in 30+ days","- The engagement rates appear fabricated (when you check, the math is way off)","- The list includes obvious celebrities, brand accounts, or meme pages with no niche relevance","- All 10 influencers are from the same \"top influencer\" list found on Google (copy-pasted)","- Fewer than 5 influencers were contacted, or the messages are only drafts","- The messages are the same text with only the name changed, or don't include a concrete offer","- Results or conclusions are missing"]}]$tj$::jsonb,
   'customer-acquisition', 'medium', 1, 5,
   150, 120, true, 'team', true,
   false, 7, false, 108,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-25', $tj$Build Your First Strategic Partnership$tj$, $tj$Land your first distribution channel partner$tj$,
   $tj$# Build Your First Strategic Partnership

## Task Description
Secure a formal partnership agreement with another business that will help distribute your product or service to their audience.

## Requirements
- Partner must be an established business (not a friend's side project or newly created entity)
- Agreement must include specific distribution terms (how they'll promote/sell your product)
- Partner must have an existing audience of at least 1000 people (customers, users, or followers)
- Verbal agreements do NOT count - must have written confirmation
- Family members' businesses do NOT count as valid partners

## Evidence Required
- Document containing the partnership agreement or email confirmation showing both parties agreed to specific distribution terms
- Partner's name and proof of their existing audience size (screenshot of their website traffic, customer count, or social media following)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there a written partnership agreement?** Check the document - does it show clear written confirmation (email, signed doc, or message thread) from BOTH parties agreeing to work together?

2. **Are specific distribution terms mentioned?** Does the agreement explain HOW the partner will promote or sell the product? (e.g., "will feature in newsletter," "will sell in store," "will recommend to clients")

3. **Is the partner an established business?** Search the partner's name online - do they have a website, social media presence, or business listing that existed before this month?

4. **Is there proof of audience size (1000+ people)?** Does the submission include a screenshot showing the partner has at least 1000 customers, users, followers, or website visitors?

5. **Does the document show this is NOT a family member?** Is there any indication in the names, communication style, or business relationship that suggests this is a family member's business?

**Reject if:**

- Only a verbal agreement is mentioned, or there's just a screenshot of a conversation about "maybe working together" without confirmed terms
- The "partner" is clearly a friend's new project, personal blog, or business created in the last 30 days
- No distribution terms are specified - just vague statements like "we'll collaborate" or "let's help each other"
- No proof of audience size, or the proof shows less than 1000 people
- The document reveals the partner is a family member, or the business name matches the student's last name
- The same company name appears in multiple submissions (suggesting students are colluding)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there a written partnership agreement?** Check the document - does it show clear written confirmation (email, signed doc, or message thread) from BOTH parties agreeing to work together?","2. **Are specific distribution terms mentioned?** Does the agreement explain HOW the partner will promote or sell the product? (e.g., \"will feature in newsletter,\" \"will sell in store,\" \"will recommend to clients\")","3. **Is the partner an established business?** Search the partner's name online - do they have a website, social media presence, or business listing that existed before this month?","4. **Is there proof of audience size (1000+ people)?** Does the submission include a screenshot showing the partner has at least 1000 customers, users, followers, or website visitors?","5. **Does the document show this is NOT a family member?** Is there any indication in the names, communication style, or business relationship that suggests this is a family member's business?"]},{"category":"Reject if","points":["- Only a verbal agreement is mentioned, or there's just a screenshot of a conversation about \"maybe working together\" without confirmed terms","- The \"partner\" is clearly a friend's new project, personal blog, or business created in the last 30 days","- No distribution terms are specified - just vague statements like \"we'll collaborate\" or \"let's help each other\"","- No proof of audience size, or the proof shows less than 1000 people","- The document reveals the partner is a family member, or the business name matches the student's last name","- The same company name appears in multiple submissions (suggesting students are colluding)"]}]$tj$::jsonb,
   'customer-acquisition', 'medium', 1, 12,
   220, 176, true, 'team', true,
   false, 7, false, 109,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-26', $tj$Launch Your Product on ProductHunt$tj$, $tj$Get your product in front of thousands of early adopters today.$tj$,
   $tj$# Launch Your Product on ProductHunt

## Task Description
Successfully launch your product on ProductHunt and achieve meaningful early traction.

## Requirements
- Product must be live and publicly accessible (not coming soon pages)
- Launch must receive at least 50 upvotes within the first 48 hours
- You must respond to at least 10 comments from the ProductHunt community
- Launch page must include minimum 3 images/screenshots and a clear product description
- Launches older than 30 days do not count

## Evidence Required
- Link to your ProductHunt launch page showing upvote count and comment engagement
- Screenshot showing your comment responses (with timestamps visible)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the ProductHunt launch page live and accessible?** - Click the provided link. Does it take you to a real ProductHunt product page (not a 404 or "coming soon" page)?

2. **Does the launch have at least 50 upvotes?** - Look at the upvote counter on the ProductHunt page. Is the number 50 or higher?

3. **Did the student respond to at least 10 comments?** - Scroll through the comments section. Can you find 10 or more replies from the product maker (look for the "MAKER" badge next to their responses)?

4. **Does the launch page include 3+ images and a clear description?** - Check the product gallery. Are there at least 3 screenshots/images? Is there a description explaining what the product does?

5. **Is the launch recent (within 30 days)?** - Check the launch date shown on the ProductHunt page. Was it posted within the last 30 days?

6. **Is the linked product actually live?** - Click the "Visit" or product website link from the ProductHunt page. Does it go to a working product (not a "coming soon" or placeholder page)?

**Reject if:**

- The link goes to someone else's product or the student is not listed as a maker/team member
- The upvote count is below 50 (check the actual number, not just the ranking)
- Fewer than 10 maker responses are visible in the comments (don't count comments TO the maker, only FROM the maker)
- The launch is older than 30 days from today's date
- The product link leads to a non-functional website, coming soon page, or requires login/access to view anything
- The provided link is to a ProductHunt profile page instead of a specific product launch page$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the ProductHunt launch page live and accessible?** - Click the provided link. Does it take you to a real ProductHunt product page (not a 404 or \"coming soon\" page)?","2. **Does the launch have at least 50 upvotes?** - Look at the upvote counter on the ProductHunt page. Is the number 50 or higher?","3. **Did the student respond to at least 10 comments?** - Scroll through the comments section. Can you find 10 or more replies from the product maker (look for the \"MAKER\" badge next to their responses)?","4. **Does the launch page include 3+ images and a clear description?** - Check the product gallery. Are there at least 3 screenshots/images? Is there a description explaining what the product does?","5. **Is the launch recent (within 30 days)?** - Check the launch date shown on the ProductHunt page. Was it posted within the last 30 days?","6. **Is the linked product actually live?** - Click the \"Visit\" or product website link from the ProductHunt page. Does it go to a working product (not a \"coming soon\" or placeholder page)?"]},{"category":"Reject if","points":["- The link goes to someone else's product or the student is not listed as a maker/team member","- The upvote count is below 50 (check the actual number, not just the ranking)","- Fewer than 10 maker responses are visible in the comments (don't count comments TO the maker, only FROM the maker)","- The launch is older than 30 days from today's date","- The product link leads to a non-functional website, coming soon page, or requires login/access to view anything","- The provided link is to a ProductHunt profile page instead of a specific product launch page"]}]$tj$::jsonb,
   'customer-acquisition', 'high', 1, 20,
   350, 280, true, 'team', true,
   false, 7, false, 110,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-27', $tj$Launch Your Business: Get Media Attention$tj$, $tj$Secure press coverage, radio spots, and email signups to announce your launch$tj$,
   $tj$# Launch Your Business: Get Media Attention

## Task Description
Secure verified media coverage or reach milestones that demonstrate public launch traction for your business.

## Requirements
- Get featured in at least one publication, podcast, or radio show with proof of publication/air date
- Collect minimum 50 email signups on your launch landing page OR
- Achieve 1,000+ impressions on a launch announcement post across social media
- Media coverage must be published/aired within the last 30 days
- Self-published blog posts, Medium articles, or paid advertorials do NOT count as media coverage

## Evidence Required
- Public URL showing the media coverage (article link, podcast episode, radio show page) OR landing page with visible signup count OR social media post with engagement metrics
- Screenshot showing publication date and your business mentioned prominently$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the evidence recent?** Check the publication date, air date, or post date - is it within the last 30 days from today?

2. **Is this legitimate media coverage OR valid metrics?** Does ONE of these apply:
   - Featured in a recognized publication, podcast, or radio show (not the student's own blog/Medium/paid ad)
   - Landing page shows 50+ email signups with visible counter/list
   - Social media post shows 1,000+ impressions/reach with visible metrics

3. **Is the business mentioned prominently?** Visit the URL yourself - is the student's business name/product featured in the headline, main content, or interview (not just a brief comment or bio mention)?

4. **Can you verify it yourself?** Click the provided URL - does it load and match the screenshot? For media coverage, can you find it by searching the publication's website?

5. **Are the metrics visible and verifiable?** If claiming email signups or social impressions, can you see the actual numbers in the screenshot or live page (not just claimed in text)?

**Reject if:**

- Published/posted more than 30 days ago
- Self-published content (personal blog, Medium, LinkedIn article, or paid advertorial/sponsored post marked as "ad")
- URL doesn't work or leads to a different page than screenshot shows
- Business is only mentioned in passing, author bio, or comments section
- Email/impression numbers are typed text claims without visible proof (no dashboard, no counter, no platform metrics shown)
- Screenshot is obviously edited (mismatched fonts, suspicious cropping of dates/numbers)
- Submission is a press release on a press release distribution site (not actual media pickup)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the evidence recent?** Check the publication date, air date, or post date - is it within the last 30 days from today?","2. **Is this legitimate media coverage OR valid metrics?** Does ONE of these apply:","- Featured in a recognized publication, podcast, or radio show (not the student's own blog/Medium/paid ad)","- Landing page shows 50+ email signups with visible counter/list","- Social media post shows 1,000+ impressions/reach with visible metrics","3. **Is the business mentioned prominently?** Visit the URL yourself - is the student's business name/product featured in the headline, main content, or interview (not just a brief comment or bio mention)?","4. **Can you verify it yourself?** Click the provided URL - does it load and match the screenshot? For media coverage, can you find it by searching the publication's website?","5. **Are the metrics visible and verifiable?** If claiming email signups or social impressions, can you see the actual numbers in the screenshot or live page (not just claimed in text)?"]},{"category":"Reject if","points":["- Published/posted more than 30 days ago","- Self-published content (personal blog, Medium, LinkedIn article, or paid advertorial/sponsored post marked as \"ad\")","- URL doesn't work or leads to a different page than screenshot shows","- Business is only mentioned in passing, author bio, or comments section","- Email/impression numbers are typed text claims without visible proof (no dashboard, no counter, no platform metrics shown)","- Screenshot is obviously edited (mismatched fonts, suspicious cropping of dates/numbers)","- Submission is a press release on a press release distribution site (not actual media pickup)"]}]$tj$::jsonb,
   'customer-acquisition', 'medium', 1, 8,
   180, 144, true, 'team', true,
   false, 7, false, 111,
   array['stage-4'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S4-28', $tj$4. Achievement: First Users Acquired$tj$, $tj$Prove you reached customers through chosen channels and have 20 real active users.$tj$,
   $tj$# 4. Achievement: First Users Acquired

## What this achievement proves
You can reach your customers through 1-2 channels that work for your team, and 20 real people are using your product.

## Requirements
- Mandatory stage tasks completed: Choose 1-2 Launch Channels, Secure First 20 Users Through Targeted Outreach, Define and Measure Your Activation Metric
- At least 20 real users who are not team members, friends or family
- Users signed up through the chosen channels
- An activation metric is defined (what a user must do to get value) and measured

## Evidence Required
- Channel choice with a short reason why these channels fit your customer and team
- Campaign results: messages/posts sent, replies, sign-ups
- User list or analytics showing 20+ users with sign-up dates and source
- Activation metric and how many of the 20 users reached it
- Document URL with all items above$tj$,
   $tj$## Review Instructions (StartSchool)

**What to evaluate:**

1. **Are there 20+ real users?** Does the user list or analytics show at least 20 external users with dates?
2. **Did they come from the chosen channels?** Do the sign-up sources match the channels the team chose?
3. **Is activation measured?** Is there a clear activation metric and a number for how many users reached it?

**Reject if:**

- Fewer than 20 users, or many are teammates, friends, family or other StartSchool students
- No sign-up dates or sources
- No activation metric defined$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there 20+ real users?** Does the user list or analytics show at least 20 external users with dates?","2. **Did they come from the chosen channels?** Do the sign-up sources match the channels the team chose?","3. **Is activation measured?** Is there a clear activation metric and a number for how many users reached it?"]},{"category":"Reject if","points":["- Fewer than 20 users, or many are teammates, friends, family or other StartSchool students","- No sign-up dates or sources","- No activation metric defined"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 0,
   200, 160, true, 'team', true,
   false, 7, true, 112,
   array['stage-4', 'mandatory', 'stage-achievement'], (select id from public.achievements where context = 'team' and active and stage_number = 4));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-01', $tj$Define Key Metrics & Build KPI Dashboard$tj$, $tj$Track what matters: identify your north star metric and monitor it daily$tj$,
   $tj$# Define Key Metrics & Build KPI Dashboard

## Task Description
Identify your startup's north star metric and create a functional dashboard that tracks it daily.

## Requirements
- Define one north star metric that measures core user value (revenue, active users, transactions, etc.)
- Identify 3-5 supporting metrics that directly influence your north star metric
- Build a dashboard that automatically updates at least once per day
- Dashboard must display minimum 7 days of historical data
- Vanity metrics (social media followers, page views, signups without activation) do NOT count as your north star metric

## Evidence Required
- URL to live dashboard (must be viewable without login or include guest access)
- Document must clearly label which metric is your north star and explain why you chose it$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the dashboard?** Open the provided URL - does it load without requiring a login, or is guest access working?

2. **Is there a clearly labeled north star metric?** Does the dashboard explicitly identify ONE main metric as the "north star" with an explanation of why it was chosen?

3. **Is the north star metric meaningful?** Does it measure core user value (like revenue, active users, or completed transactions) - NOT vanity metrics like social followers, page views, or raw signups?

4. **Are there 3-5 supporting metrics?** Count the additional metrics shown - are there between 3-5 metrics that clearly relate to the north star?

5. **Does it show at least 7 days of data?** Look at the date range or data points displayed - can you see a minimum of 7 days of historical tracking?

6. **Does it update automatically?** Check if there's evidence of daily updates (timestamps, "last updated" info, or data from multiple recent days including today/yesterday)?

**Reject if:**

- Dashboard link is broken, requires login credentials that don't work, or shows a static image instead of a live dashboard
- No north star metric is identified, or multiple metrics are called "north star"
- The north star metric is clearly a vanity metric (social media followers, website visitors, email list size, raw signups without activation)
- Shows fewer than 7 days of data, or only shows a single snapshot with no historical trend
- Dashboard appears to be manually updated (all data from same timestamp, or obvious copy-paste from different sources)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the dashboard?** Open the provided URL - does it load without requiring a login, or is guest access working?","2. **Is there a clearly labeled north star metric?** Does the dashboard explicitly identify ONE main metric as the \"north star\" with an explanation of why it was chosen?","3. **Is the north star metric meaningful?** Does it measure core user value (like revenue, active users, or completed transactions) - NOT vanity metrics like social followers, page views, or raw signups?","4. **Are there 3-5 supporting metrics?** Count the additional metrics shown - are there between 3-5 metrics that clearly relate to the north star?","5. **Does it show at least 7 days of data?** Look at the date range or data points displayed - can you see a minimum of 7 days of historical tracking?","6. **Does it update automatically?** Check if there's evidence of daily updates (timestamps, \"last updated\" info, or data from multiple recent days including today/yesterday)?"]},{"category":"Reject if","points":["- Dashboard link is broken, requires login credentials that don't work, or shows a static image instead of a live dashboard","- No north star metric is identified, or multiple metrics are called \"north star\"","- The north star metric is clearly a vanity metric (social media followers, website visitors, email list size, raw signups without activation)","- Shows fewer than 7 days of data, or only shows a single snapshot with no historical trend","- Dashboard appears to be manually updated (all data from same timestamp, or obvious copy-paste from different sources)"]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 5,
   200, 160, true, 'team', true,
   false, 7, true, 113,
   array['stage-5', 'mandatory'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-12', $tj$Align Team on North Star Metrics & Priorities$tj$, $tj$Track what matters most to your business and realign team priorities monthly.$tj$,
   $tj$# Align Team on North Star Metrics & Priorities

## Task Description
Define your startup's key metrics and document team priorities in a shared document that will be reviewed monthly.

## Requirements
- Must identify 1-3 North Star Metrics that measure your core business value
- Must list 3-5 current team priorities ranked by importance
- Must include specific numeric targets or goals for each metric (not "increase revenue" but "reach $10K MRR")
- Must be accessible to all team members (public link or shared document)
- Social media vanity metrics (likes, follows) do NOT count as North Star Metrics

## Evidence Required
- URL to shared document (Google Doc, Notion, Confluence, etc.) containing your metrics and priorities
- Document must be viewable by reviewers (check sharing permissions)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** Open the provided URL - does it load without requesting special permissions?

2. **Are there 1-3 North Star Metrics clearly identified?** Look for metrics that measure core business value (examples: MRR, daily active users, conversion rate). Are they labeled as "North Star" or "Key Metrics"?

3. **Do the metrics have specific numeric targets?** Check each metric - does it include an actual number goal (like "$10K MRR" or "500 active users"), not just vague goals like "increase revenue" or "grow users"?

4. **Are there 3-5 priorities listed and ranked?** Count the priorities - are there between 3-5 of them, and is it clear which is most important (numbered, ordered, or explicitly ranked)?

5. **Are social media vanity metrics avoided as North Star Metrics?** Verify that the main metrics are NOT just follower counts, likes, shares, or other social media vanity metrics (these can be listed elsewhere, but not as North Star Metrics).

**Reject if:**

- The link is not publicly accessible or requires login/permission request
- Social media metrics (followers, likes, engagement rate) are listed as North Star Metrics
- Metrics lack specific numeric targets (saying "grow revenue" instead of "reach $50K ARR")
- Document only lists metrics OR priorities, but not both
- Fewer than 3 total priorities or more than 5 priorities are listed
- The document appears to be AI-generated template content with no actual business-specific information filled in$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** Open the provided URL - does it load without requesting special permissions?","2. **Are there 1-3 North Star Metrics clearly identified?** Look for metrics that measure core business value (examples: MRR, daily active users, conversion rate). Are they labeled as \"North Star\" or \"Key Metrics\"?","3. **Do the metrics have specific numeric targets?** Check each metric - does it include an actual number goal (like \"$10K MRR\" or \"500 active users\"), not just vague goals like \"increase revenue\" or \"grow users\"?","4. **Are there 3-5 priorities listed and ranked?** Count the priorities - are there between 3-5 of them, and is it clear which is most important (numbered, ordered, or explicitly ranked)?","5. **Are social media vanity metrics avoided as North Star Metrics?** Verify that the main metrics are NOT just follower counts, likes, shares, or other social media vanity metrics (these can be listed elsewhere, but not as North Star Metrics)."]},{"category":"Reject if","points":["- The link is not publicly accessible or requires login/permission request","- Social media metrics (followers, likes, engagement rate) are listed as North Star Metrics","- Metrics lack specific numeric targets (saying \"grow revenue\" instead of \"reach $50K ARR\")","- Document only lists metrics OR priorities, but not both","- Fewer than 3 total priorities or more than 5 priorities are listed","- The document appears to be AI-generated template content with no actual business-specific information filled in"]}]$tj$::jsonb,
   'repeatable-tasks', 'high', 1, 4,
   190, 152, true, 'team', true,
   true, 28, false, 114,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-02', $tj$Measure Product Performance and Impact$tj$, $tj$track how customers use your product and what results it creates$tj$,
   $tj$# Measure Product Performance and Impact

## Task Description
Set up analytics tracking and collect quantitative data showing how customers are using your product and what outcomes they're achieving.

## Requirements
- Track at least 3 key user behavior metrics (e.g., daily active users, feature usage, session duration)
- Measure at least 2 outcome metrics that demonstrate customer results or value delivered
- Collect data from at least 10 actual users over a minimum of 7 days
- Screenshots of friends/family testing do NOT count - must be real users
- Manual tallies do NOT count - must use tracking tools (Google Analytics, Mixpanel, Amplitude, etc.)

## Evidence Required
- Link to document showing your analytics dashboard with data visualizations
- Document must include date ranges proving 7+ days of tracking
- Document must clearly label which metrics track behavior vs. outcomes$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show an analytics dashboard or tracking tool?** (Google Analytics, Mixpanel, Amplitude, Plausible, or similar professional tools count. Spreadsheets or manual tallies do NOT count)

2. **Are there at least 3 user behavior metrics tracked?** (Look for things like: active users, page views, session duration, feature clicks, user flow, bounce rate, etc.)

3. **Are there at least 2 outcome/results metrics tracked?** (Look for things like: conversions, goals completed, retention rate, customer success metrics, value delivered, etc. These should show customer results, not just behavior)

4. **Does the date range prove at least 7 days of tracking?** (Check the dashboard for visible dates showing data was collected over 7+ consecutive days)

5. **Does the data show at least 10 different users?** (Look for user count, unique visitors, or individual user sessions - must show 10+ people, not 10 sessions from the same person)

**Reject if:**

- Document shows only a spreadsheet with manual counts instead of an actual analytics tool
- Screenshots show only test data, dummy data, or data labeled as "friends/family testing"
- Date range is less than 7 days or dates are not visible
- Fewer than 3 behavior metrics OR fewer than 2 outcome metrics are shown
- User count is below 10 or user count is not visible anywhere in the dashboard
- Document is just setup instructions or empty dashboards with no actual data collected$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show an analytics dashboard or tracking tool?** (Google Analytics, Mixpanel, Amplitude, Plausible, or similar professional tools count. Spreadsheets or manual tallies do NOT count)","2. **Are there at least 3 user behavior metrics tracked?** (Look for things like: active users, page views, session duration, feature clicks, user flow, bounce rate, etc.)","3. **Are there at least 2 outcome/results metrics tracked?** (Look for things like: conversions, goals completed, retention rate, customer success metrics, value delivered, etc. These should show customer results, not just behavior)","4. **Does the date range prove at least 7 days of tracking?** (Check the dashboard for visible dates showing data was collected over 7+ consecutive days)","5. **Does the data show at least 10 different users?** (Look for user count, unique visitors, or individual user sessions - must show 10+ people, not 10 sessions from the same person)"]},{"category":"Reject if","points":["- Document shows only a spreadsheet with manual counts instead of an actual analytics tool","- Screenshots show only test data, dummy data, or data labeled as \"friends/family testing\"","- Date range is less than 7 days or dates are not visible","- Fewer than 3 behavior metrics OR fewer than 2 outcome metrics are shown","- User count is below 10 or user count is not visible anywhere in the dashboard","- Document is just setup instructions or empty dashboards with no actual data collected"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 10,
   200, 160, true, 'team', true,
   false, 7, false, 115,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-03', $tj$Analyze User Data to Improve UX & Conversions$tj$, $tj$Track how users navigate your product and identify friction points to fix$tj$,
   $tj$# Analyze User Data to Improve UX & Conversions

## Task Description
Install analytics tracking on your product, collect at least 100 user sessions, and document 3 specific friction points with proposed fixes.

## Requirements
- Analytics tool must be properly installed and tracking at least: page views, button clicks, and user flows
- Must collect data from minimum 100 unique user sessions over at least 3 days
- Must identify exactly 3 friction points where users drop off, hesitate, or struggle
- Each friction point must include: specific location in product, data showing the problem (bounce rate, time spent, drop-off %), and your proposed solution
- Screenshots from friends/family testing do NOT count - must be real user behavior data

## Evidence Required
- Link to document containing: analytics dashboard screenshots showing 100+ sessions, the 3 friction points with supporting data, and your proposed fix for each issue
- Document must show dates proving data was collected over at least 3 days$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show analytics dashboard screenshots with 100+ unique sessions collected over at least 3 days?** (Check the date range and session count are clearly visible)

2. **Are exactly 3 friction points documented, each with a specific location in the product?** (Example: "checkout page", "signup form step 2", not vague descriptions like "the homepage area")

3. **Does each friction point include supporting data with specific metrics?** (Must show at least one metric like bounce rate %, time on page, drop-off rate, click-through rate - numbers must be visible)

4. **Does each friction point have a proposed solution?** (Must explain what they plan to fix/change, not just "improve it" or "make it better")

5. **Do the screenshots show a real analytics tool is installed?** (Must be from actual analytics software like Google Analytics, Mixpanel, Hotjar, etc. - not just made-up numbers in a document)

**Reject if:**

- Session count is under 100 OR date range shows less than 3 days of data collection
- Screenshots appear to be from test/demo accounts, or only show traffic from the same location/device repeated
- Data looks fabricated (typed numbers instead of actual dashboard screenshots, or metrics don't make logical sense)
- Fewer than 3 friction points documented, or any friction point is missing either the data or the proposed solution
- Evidence is just descriptions without actual analytics screenshots, or screenshots are from friends/family doing intentional testing (reject if document mentions "asked my friends to test")$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show analytics dashboard screenshots with 100+ unique sessions collected over at least 3 days?** (Check the date range and session count are clearly visible)","2. **Are exactly 3 friction points documented, each with a specific location in the product?** (Example: \"checkout page\", \"signup form step 2\", not vague descriptions like \"the homepage area\")","3. **Does each friction point include supporting data with specific metrics?** (Must show at least one metric like bounce rate %, time on page, drop-off rate, click-through rate - numbers must be visible)","4. **Does each friction point have a proposed solution?** (Must explain what they plan to fix/change, not just \"improve it\" or \"make it better\")","5. **Do the screenshots show a real analytics tool is installed?** (Must be from actual analytics software like Google Analytics, Mixpanel, Hotjar, etc. - not just made-up numbers in a document)"]},{"category":"Reject if","points":["- Session count is under 100 OR date range shows less than 3 days of data collection","- Screenshots appear to be from test/demo accounts, or only show traffic from the same location/device repeated","- Data looks fabricated (typed numbers instead of actual dashboard screenshots, or metrics don't make logical sense)","- Fewer than 3 friction points documented, or any friction point is missing either the data or the proposed solution","- Evidence is just descriptions without actual analytics screenshots, or screenshots are from friends/family doing intentional testing (reject if document mentions \"asked my friends to test\")"]}]$tj$::jsonb,
   'product-foundation', 'high', 1, 10,
   250, 200, true, 'team', true,
   false, 7, false, 116,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-04', $tj$Automate Help Requests to Your Chat App$tj$, $tj$Route customer support inquiries directly to your team chat$tj$,
   $tj$# Automate Help Requests to Your Chat App

## Task Description
Build a system that automatically sends customer support inquiries from a web form directly into your team's chat application (Slack, Discord, etc.).

## Requirements
- Must include a public-facing web form with at least name, email, and message fields
- Form submissions must automatically post to a team chat channel in real-time (within 1 minute)
- Must handle at least 3 test submissions successfully without manual intervention
- Chat messages must include all form data (name, email, and message content)
- Direct email forwarding or manual copy-pasting does NOT count

## Evidence Required
- URL to your working web form (must be publicly accessible for testing)
- Screenshot of at least 3 automated messages appearing in your team chat
- Brief description (2-3 sentences) of which chat app you used and how the automation works$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access and submit the web form?** Visit the provided URL - does it load a public form with name, email, and message fields?

2. **Does the screenshot show 3+ automated chat messages?** Check that the screenshot displays at least 3 separate messages in a team chat app (Slack, Discord, Teams, etc.) with visible timestamps.

3. **Do the chat messages contain form data?** Verify each message in the screenshot includes a name, email, and message content from form submissions.

4. **Is the chat app a recognized team platform?** Confirm the screenshot shows Slack, Discord, Microsoft Teams, or similar team chat (not SMS, personal WhatsApp, or email).

5. **Are the messages within 1 minute of each other?** Check visible timestamps - do all 3 messages appear within a 1-minute timeframe, proving real-time automation?

**Reject if:**

- The form URL doesn't work or requires login/password to access
- Screenshot shows emails instead of team chat messages (email forwarding doesn't count)
- Only 1-2 messages shown, or messages appear manually typed/copied (not automated format)
- Messages are spaced more than 5+ minutes apart (suggests manual posting, not automation)
- Screenshot is clearly edited/fabricated (mismatched timestamps, obvious Photoshop artifacts)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access and submit the web form?** Visit the provided URL - does it load a public form with name, email, and message fields?","2. **Does the screenshot show 3+ automated chat messages?** Check that the screenshot displays at least 3 separate messages in a team chat app (Slack, Discord, Teams, etc.) with visible timestamps.","3. **Do the chat messages contain form data?** Verify each message in the screenshot includes a name, email, and message content from form submissions.","4. **Is the chat app a recognized team platform?** Confirm the screenshot shows Slack, Discord, Microsoft Teams, or similar team chat (not SMS, personal WhatsApp, or email).","5. **Are the messages within 1 minute of each other?** Check visible timestamps - do all 3 messages appear within a 1-minute timeframe, proving real-time automation?"]},{"category":"Reject if","points":["- The form URL doesn't work or requires login/password to access","- Screenshot shows emails instead of team chat messages (email forwarding doesn't count)","- Only 1-2 messages shown, or messages appear manually typed/copied (not automated format)","- Messages are spaced more than 5+ minutes apart (suggests manual posting, not automation)","- Screenshot is clearly edited/fabricated (mismatched timestamps, obvious Photoshop artifacts)"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 2,
   120, 96, true, 'team', true,
   false, 7, false, 117,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-05', $tj$Implement God Mode for Customer Logins$tj$, $tj$Enable admin access to customer accounts for support purposes$tj$,
   $tj$# Implement God Mode for Customer Logins

## Task Description
Build and deploy a secure admin feature that allows support team members to log into any customer account without a password.

## Requirements
- Must include authentication that restricts access to authorized admin users only
- Must log every instance of admin access with timestamp, admin ID, and customer account accessed
- Must work on your production environment with real customer accounts
- Must include a way to exit back to admin view without logging out
- Test accounts or demo environments do NOT count - must be on live production

## Evidence Required
- URL to the deployed feature in your production admin panel
- Screenshot showing successful login to a real customer account with visible admin indicator
- Link to access logs showing at least one recorded admin login event$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the admin panel URL?** - Click the provided link. Does it load a real admin interface (not a 404, not a localhost, not a staging environment)?

2. **Does the screenshot show actual customer account access?** - Is there clear evidence they're viewing a customer's account (customer name/email visible) AND an admin indicator/banner showing they're in "god mode"?

3. **Are access logs present and functional?** - Can you see a log entry that includes: timestamp, which admin accessed, and which customer account was accessed?

4. **Is this clearly production, not a test environment?** - Check the URL domain and interface. Does it look like a real business application with real data (not "test@test.com" or placeholder content)?

5. **Does authentication exist?** - Is there evidence that not just anyone can access this feature (login screen, access control mention in screenshot, or restricted URL)?

**Reject if:**

- The URLs are localhost, staging domains, or non-functional links
- Screenshot shows only test/dummy accounts (test@example.com, customer123@test.com, etc.)
- No visible admin indicator in the customer view (no banner, badge, or clear sign they're in god mode)
- Access logs are missing, empty, or don't include the required information (timestamp, admin ID, customer account)
- This is clearly a mockup, prototype, or tutorial project rather than a real production feature
- No evidence of authentication/security - any URL that appears publicly accessible without restrictions$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the admin panel URL?** - Click the provided link. Does it load a real admin interface (not a 404, not a localhost, not a staging environment)?","2. **Does the screenshot show actual customer account access?** - Is there clear evidence they're viewing a customer's account (customer name/email visible) AND an admin indicator/banner showing they're in \"god mode\"?","3. **Are access logs present and functional?** - Can you see a log entry that includes: timestamp, which admin accessed, and which customer account was accessed?","4. **Is this clearly production, not a test environment?** - Check the URL domain and interface. Does it look like a real business application with real data (not \"test@test.com\" or placeholder content)?","5. **Does authentication exist?** - Is there evidence that not just anyone can access this feature (login screen, access control mention in screenshot, or restricted URL)?"]},{"category":"Reject if","points":["- The URLs are localhost, staging domains, or non-functional links","- Screenshot shows only test/dummy accounts (test@example.com, customer123@test.com, etc.)","- No visible admin indicator in the customer view (no banner, badge, or clear sign they're in god mode)","- Access logs are missing, empty, or don't include the required information (timestamp, admin ID, customer account)","- This is clearly a mockup, prototype, or tutorial project rather than a real production feature","- No evidence of authentication/security - any URL that appears publicly accessible without restrictions"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 8,
   180, 144, true, 'team', true,
   false, 7, false, 118,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-06', $tj$Land Your First Sale: Send an Invoice & Get Paid$tj$, $tj$Send your first invoice to a real customer and show proof that they paid it$tj$,
   $tj$# Land Your First Sale: Send an Invoice & Get Paid

## Task Description
Make your first sale: create a professional invoice for a real customer, send it to them, and receive the payment for your product or service.

## Requirements
**Step 1: Send the invoice**
- Invoice must include: your business name, customer name, itemized services/products, amounts, payment terms, and due date
- Invoice must be for an actual product or service related to your startup (not a test/fake invoice)
- Must be sent to a real customer (not friends, family, or yourself)

**Step 2: Get paid**
- Must be actual money received (minimum $1 USD or equivalent)
- Payment must be from the customer you invoiced and match the invoice
- Free trials, donations, gifts, or test transactions do NOT count
- Payment must be received after starting this challenge

## Evidence Required
- Link to your invoice document (PDF, Google Doc, or invoice software screenshot)
- Proof of delivery (screenshot of sent email, invoice platform showing "sent" status, or customer acknowledgment)
- Screenshot or document showing payment received with visible amount and date
- Brief explanation (2-3 sentences) of what product/service was sold and to whom$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the invoice include all required fields?** Check that it has: business name, customer name, itemized services/products, amounts, payment terms, and due date (all 6 elements must be present)

2. **Is the invoice for a real product or service?** Are the line items specific and professional (e.g., "Website design - 5 hours" not "test service" or generic placeholder text)?

3. **Is there proof the invoice was sent to a real customer?** Can you see evidence like a sent email screenshot, invoice platform status showing "sent/delivered", or customer response confirming receipt?

4. **Is there clear proof of payment received?** Does the screenshot/document show money coming IN to the student (not going out), with a visible amount of at least $1 USD or equivalent?

5. **Does the payment match the invoice?** Do the customer and amount fit the invoice that was sent?

6. **Can you see the date of the transaction?** Is the payment date visible and recent (within the last 90 days)?

7. **Does the explanation describe the sale?** Did the student write 2-3 sentences explaining what they sold and who bought it?

8. **Does this look like a legitimate business transaction?** Based on the payment method (PayPal, Stripe, bank transfer, cash app, etc.) and description, does this appear to be payment for an actual product/service (not a gift, loan, or personal transfer)?

**Reject if:**

- Invoice is missing any of the 6 required fields (business name, customer name, itemized list, amounts, payment terms, due date)
- Invoice contains obvious test/dummy data (like "Test Customer", "Sample Product", lorem ipsum text, or placeholder information)
- No proof of delivery is provided, or proof is clearly fabricated (e.g., unsent draft email)
- Only the invoice is provided, with no proof that it was paid
- Payment is going OUT from the student instead of coming IN (they're showing they paid someone else)
- Amount is $0, or shows "pending" or "refunded" status
- Payment is only a "hold" or "authorization" but not actually received/cleared yet
- Payment clearly doesn't belong to the invoice (different customer or an unexplained different amount)
- Invoice or payment is clearly from a friend/family member doing a favor, or is labeled as "gift," "loan," "test," "birthday," or similar
- No explanation provided, or explanation is just 1 sentence or doesn't mention what was sold
- Screenshot is clearly fake/edited (misaligned text, wrong fonts, impossible dates like future dates)
- Same invoice template/number submitted by multiple students$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the invoice include all required fields?** Check that it has: business name, customer name, itemized services/products, amounts, payment terms, and due date (all 6 elements must be present)","2. **Is the invoice for a real product or service?** Are the line items specific and professional (e.g., \"Website design - 5 hours\" not \"test service\" or generic placeholder text)?","3. **Is there proof the invoice was sent to a real customer?** Can you see evidence like a sent email screenshot, invoice platform status showing \"sent/delivered\", or customer response confirming receipt?","4. **Is there clear proof of payment received?** Does the screenshot/document show money coming IN to the student (not going out), with a visible amount of at least $1 USD or equivalent?","5. **Does the payment match the invoice?** Do the customer and amount fit the invoice that was sent?","6. **Can you see the date of the transaction?** Is the payment date visible and recent (within the last 90 days)?","7. **Does the explanation describe the sale?** Did the student write 2-3 sentences explaining what they sold and who bought it?","8. **Does this look like a legitimate business transaction?** Based on the payment method (PayPal, Stripe, bank transfer, cash app, etc.) and description, does this appear to be payment for an actual product/service (not a gift, loan, or personal transfer)?"]},{"category":"Reject if","points":["- Invoice is missing any of the 6 required fields (business name, customer name, itemized list, amounts, payment terms, due date)","- Invoice contains obvious test/dummy data (like \"Test Customer\", \"Sample Product\", lorem ipsum text, or placeholder information)","- No proof of delivery is provided, or proof is clearly fabricated (e.g., unsent draft email)","- Only the invoice is provided, with no proof that it was paid","- Payment is going OUT from the student instead of coming IN (they're showing they paid someone else)","- Amount is $0, or shows \"pending\" or \"refunded\" status","- Payment is only a \"hold\" or \"authorization\" but not actually received/cleared yet","- Payment clearly doesn't belong to the invoice (different customer or an unexplained different amount)","- Invoice or payment is clearly from a friend/family member doing a favor, or is labeled as \"gift,\" \"loan,\" \"test,\" \"birthday,\" or similar","- No explanation provided, or explanation is just 1 sentence or doesn't mention what was sold","- Screenshot is clearly fake/edited (misaligned text, wrong fonts, impossible dates like future dates)","- Same invoice template/number submitted by multiple students"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 100,
   1200, 960, true, 'team', true,
   false, 7, false, 119,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-07', $tj$Ask for Feedback from First Paying Customer$tj$, $tj$Get insights from your first paying customer on what works and what doesn't.$tj$,
   $tj$# Ask for Feedback from First Paying Customer

## Task Description
Conduct a feedback session with your first paying customer and document their insights about your product or service.

## Requirements
- Must be with a customer who has paid money (free trials, discounts, or comps do NOT count)
- Must collect feedback on at least 3 specific areas: what's working well, what needs improvement, and what features they want next
- Feedback must be documented in written form (meeting notes, email responses, or survey results)
- Must include the customer's name/company and date of feedback session
- Session must have occurred within the last 30 days

## Evidence Required
- Document containing the complete feedback (meeting notes, email thread, or survey responses)
- Proof of payment from this customer (receipt, invoice, or transaction record showing they paid)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there proof of payment?** Check if the submission includes a receipt, invoice, bank transaction, or payment confirmation showing this customer actually paid money for the product/service.

2. **Does the feedback cover all 3 required areas?** Verify the document contains customer responses about: (a) what's working well, (b) what needs improvement, and (c) what features they want next.

3. **Is there a customer name/company and date?** Confirm the feedback document identifies who the customer is (name or company name) and when the feedback was collected.

4. **Is the feedback from the last 30 days?** Check that the date on the feedback session is within 30 days from today's date.

5. **Is the feedback substantive?** Does the customer provide actual opinions/details (not just "yes/no" or single-word answers)? Each of the 3 areas should have at least 1-2 sentences of feedback.

**Reject if:**

- No proof of payment is provided, or the payment proof is for $0, shows "free trial," "complimentary," or mentions a 100% discount code
- The feedback document is missing one or more of the 3 required areas (what's working, what needs improvement, what they want next)
- The feedback is older than 30 days from today
- No customer identification (the submission says "anonymous customer" or has no name/company listed)
- The feedback appears to be written by the student themselves (same writing style as other submissions, or document metadata shows student as author)
- Screenshots appear edited or manipulated (mismatched fonts, poor image quality suggesting tampering)
- The same customer feedback is submitted by multiple different students$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there proof of payment?** Check if the submission includes a receipt, invoice, bank transaction, or payment confirmation showing this customer actually paid money for the product/service.","2. **Does the feedback cover all 3 required areas?** Verify the document contains customer responses about: (a) what's working well, (b) what needs improvement, and (c) what features they want next.","3. **Is there a customer name/company and date?** Confirm the feedback document identifies who the customer is (name or company name) and when the feedback was collected.","4. **Is the feedback from the last 30 days?** Check that the date on the feedback session is within 30 days from today's date.","5. **Is the feedback substantive?** Does the customer provide actual opinions/details (not just \"yes/no\" or single-word answers)? Each of the 3 areas should have at least 1-2 sentences of feedback."]},{"category":"Reject if","points":["- No proof of payment is provided, or the payment proof is for $0, shows \"free trial,\" \"complimentary,\" or mentions a 100% discount code","- The feedback document is missing one or more of the 3 required areas (what's working, what needs improvement, what they want next)","- The feedback is older than 30 days from today","- No customer identification (the submission says \"anonymous customer\" or has no name/company listed)","- The feedback appears to be written by the student themselves (same writing style as other submissions, or document metadata shows student as author)","- Screenshots appear edited or manipulated (mismatched fonts, poor image quality suggesting tampering)","- The same customer feedback is submitted by multiple different students"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 2,
   220, 176, true, 'team', true,
   false, 7, false, 120,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-08', $tj$Generate Your First 500 EUR in Sales$tj$, $tj$Land your first paying customer and document the transaction proof.$tj$,
   $tj$# Generate Your First 500 EUR in Sales

## Task Description
Generate at least 500 EUR in verified revenue from paying customers for your startup.

## Requirements
- Must accumulate a minimum of 500 EUR in total sales revenue
- Revenue must come from real paying customers (not friends, family, or fake transactions)
- All transactions must be completed and payment received (pending/promised payments don't count)
- Sales must be for your actual product or service (pre-sales and donations don't count)
- Must be achieved within the task deadline period

## Evidence Required
- Document showing proof of transactions totaling 500+ EUR (bank statement, payment processor dashboard screenshot, or invoice receipts)
- Brief explanation (2-3 sentences) identifying who your customers are and what they purchased$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the total revenue add up to at least 500 EUR?** Add up all transaction amounts shown in the evidence - do they equal or exceed 500 EUR?

2. **Are these real payment transactions?** Check if the evidence shows actual money received (bank transfers, Stripe/PayPal payments, or similar) with dates and amounts clearly visible.

3. **Do the transactions appear to be from genuine customers?** Look at transaction descriptions/customer names - are there multiple different customers, or does it look like circular transfers between the same accounts?

4. **Are the transactions recent and within the task period?** Check the dates on all transactions - do they fall within the allowed timeframe for this task?

5. **Did the student explain what was sold and to whom?** Is there a 2-3 sentence explanation identifying the customer type and product/service sold?

**Reject if:**

- Total shown is less than 500 EUR (or equivalent in other currency without proper conversion proof)
- Evidence shows only pending/upcoming payments, invoices sent but not paid, or promised future revenue
- Transactions are clearly from friends/family (same last names, Venmo/personal payment apps with friendly messages, or admitted in description)
- Evidence shows donations, tips, pre-orders for unreleased products, or crowdfunding contributions rather than actual product/service sales
- The document is clearly fabricated (inconsistent fonts, obvious photoshop edits, suspicious formatting)
- No explanation provided about customers and what was purchased
- Dates are outside the task deadline period$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the total revenue add up to at least 500 EUR?** Add up all transaction amounts shown in the evidence - do they equal or exceed 500 EUR?","2. **Are these real payment transactions?** Check if the evidence shows actual money received (bank transfers, Stripe/PayPal payments, or similar) with dates and amounts clearly visible.","3. **Do the transactions appear to be from genuine customers?** Look at transaction descriptions/customer names - are there multiple different customers, or does it look like circular transfers between the same accounts?","4. **Are the transactions recent and within the task period?** Check the dates on all transactions - do they fall within the allowed timeframe for this task?","5. **Did the student explain what was sold and to whom?** Is there a 2-3 sentence explanation identifying the customer type and product/service sold?"]},{"category":"Reject if","points":["- Total shown is less than 500 EUR (or equivalent in other currency without proper conversion proof)","- Evidence shows only pending/upcoming payments, invoices sent but not paid, or promised future revenue","- Transactions are clearly from friends/family (same last names, Venmo/personal payment apps with friendly messages, or admitted in description)","- Evidence shows donations, tips, pre-orders for unreleased products, or crowdfunding contributions rather than actual product/service sales","- The document is clearly fabricated (inconsistent fonts, obvious photoshop edits, suspicious formatting)","- No explanation provided about customers and what was purchased","- Dates are outside the task deadline period"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 200,
   2200, 1760, true, 'team', true,
   false, 7, false, 121,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-09', $tj$Drive First 1000 EUR in Sales$tj$, $tj$Close your first paying customer and document the revenue.$tj$,
   $tj$# Drive First 1000 EUR in Sales

## Task Description
Generate €1,000 in verified revenue from paying customers for your startup.

## Requirements
- Must reach exactly €1,000 or more in total revenue (pre-tax)
- Revenue must come from actual customers paying for your product or service
- All transactions must be completed and payment received (not just promised)
- Free trials, refunded payments, or personal money do not count
- Revenue must be generated within 90 days of starting this task

## Evidence Required
- Link to document showing: bank statements, invoice records, or payment processor dashboard (Stripe/PayPal) with customer transactions totaling €1,000+
- Document must show transaction dates, amounts, and customer names (can be anonymized) or order IDs$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show €1,000 or more in total revenue?** Add up all transaction amounts shown - do they equal at least €1,000 (pre-tax)?

2. **Can you see actual payment records?** Does the document contain bank statements, invoices marked as "paid", or payment processor screenshots (Stripe/PayPal/similar) showing completed transactions?

3. **Are transaction dates visible and within 90 days?** Can you see dates for each transaction, and are they all within a 90-day period?

4. **Can you identify individual customer transactions?** Does each transaction show either a customer name, order ID, or transaction ID (proving these are separate customers, not test payments)?

5. **Is this clearly business revenue?** Do the transactions appear to be from customers buying a product/service (not personal transfers, loans, or money from friends/family)?

**Reject if:**

- The document shows pending/promised payments instead of completed transactions
- Transactions include refunds that bring the total below €1,000
- You see the same customer name/email repeatedly making up most of the revenue (likely fake transactions)
- The document is just a spreadsheet without any bank/payment processor proof
- Transactions span more than 90 days
- Evidence shows personal transfers (Venmo/PayPal friends & family, transfers with notes like "loan" or "helping out")
- The document is obviously edited/photoshopped (misaligned text, different fonts, inconsistent formatting)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show €1,000 or more in total revenue?** Add up all transaction amounts shown - do they equal at least €1,000 (pre-tax)?","2. **Can you see actual payment records?** Does the document contain bank statements, invoices marked as \"paid\", or payment processor screenshots (Stripe/PayPal/similar) showing completed transactions?","3. **Are transaction dates visible and within 90 days?** Can you see dates for each transaction, and are they all within a 90-day period?","4. **Can you identify individual customer transactions?** Does each transaction show either a customer name, order ID, or transaction ID (proving these are separate customers, not test payments)?","5. **Is this clearly business revenue?** Do the transactions appear to be from customers buying a product/service (not personal transfers, loans, or money from friends/family)?"]},{"category":"Reject if","points":["- The document shows pending/promised payments instead of completed transactions","- Transactions include refunds that bring the total below €1,000","- You see the same customer name/email repeatedly making up most of the revenue (likely fake transactions)","- The document is just a spreadsheet without any bank/payment processor proof","- Transactions span more than 90 days","- Evidence shows personal transfers (Venmo/PayPal friends & family, transfers with notes like \"loan\" or \"helping out\")","- The document is obviously edited/photoshopped (misaligned text, different fonts, inconsistent formatting)"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 400,
   4200, 3360, true, 'team', true,
   false, 7, false, 122,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-10', $tj$Reach 5,000 EUR in Business Revenue$tj$, $tj$Generate €5,000 in sales from your business offering$tj$,
   $tj$# Reach 5,000 EUR in Business Revenue

## Task Description
Generate €5,000 in verified revenue from selling your product or service to customers.

## Requirements
- Must reach exactly €5,000 or more in total revenue (pre-tax)
- Revenue must come from actual customer payments, not loans, investments, grants, or personal funds
- Must be generated within the task timeframe from the date you started
- All transactions must be verifiable through official payment records or bank statements
- Revenue from friends/family does NOT count unless they are genuine customers paying market rate

## Evidence Required
- Financial documentation showing all transactions totaling €5,000+ (bank statements, payment processor reports, or invoice records with payment confirmations)
- Document must clearly show dates, amounts, and source of payments$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show a total of €5,000 or more in revenue?** Add up all transaction amounts shown - do they equal or exceed €5,000?

2. **Are these genuine customer payments?** Check that payments come from multiple different customers/sources (not just 1-2 large transfers that look like loans or investments).

3. **Is the documentation official?** Is this from a recognized source: bank statement, Stripe/PayPal dashboard, accounting software (Xero, QuickBooks), or invoices with payment confirmations?

4. **Are dates visible and within the valid timeframe?** Can you see transaction dates on the document, and do they fall after the student's task start date?

5. **Do the payments appear to be for products/services sold?** Look for payment descriptions, invoice numbers, or customer names - do they indicate actual sales rather than personal transfers, refunds received, or "gift" notes?

**Reject if:**

- The document shows only 1-2 large transfers (likely investment/loan, not multiple customer sales)
- Screenshots are from editable sources like Excel/Google Sheets without bank/payment processor verification
- Payment notes say things like "loan," "gift," "helping out," "paying you back," or include family names
- The document is clearly photoshopped or edited (misaligned text, different fonts, inconsistent formatting)
- Total is less than €5,000 or math doesn't add up
- No dates shown, or dates are before the student started this task
- Document is just invoices sent without proof they were actually paid$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show a total of €5,000 or more in revenue?** Add up all transaction amounts shown - do they equal or exceed €5,000?","2. **Are these genuine customer payments?** Check that payments come from multiple different customers/sources (not just 1-2 large transfers that look like loans or investments).","3. **Is the documentation official?** Is this from a recognized source: bank statement, Stripe/PayPal dashboard, accounting software (Xero, QuickBooks), or invoices with payment confirmations?","4. **Are dates visible and within the valid timeframe?** Can you see transaction dates on the document, and do they fall after the student's task start date?","5. **Do the payments appear to be for products/services sold?** Look for payment descriptions, invoice numbers, or customer names - do they indicate actual sales rather than personal transfers, refunds received, or \"gift\" notes?"]},{"category":"Reject if","points":["- The document shows only 1-2 large transfers (likely investment/loan, not multiple customer sales)","- Screenshots are from editable sources like Excel/Google Sheets without bank/payment processor verification","- Payment notes say things like \"loan,\" \"gift,\" \"helping out,\" \"paying you back,\" or include family names","- The document is clearly photoshopped or edited (misaligned text, different fonts, inconsistent formatting)","- Total is less than €5,000 or math doesn't add up","- No dates shown, or dates are before the student started this task","- Document is just invoices sent without proof they were actually paid"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 1200,
   12200, 9760, true, 'team', true,
   false, 7, false, 123,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-13', $tj$Review Funnel Metrics & Fix Key Bottleneck$tj$, $tj$Track conversion rates across signup-onboard-value-pay. Fix worst performer.$tj$,
   $tj$# Review Funnel Metrics & Fix Key Bottleneck

## Task Description
Identify and improve the worst-performing stage in your startup's conversion funnel (signup → onboarding → value delivery → payment).

## Requirements
- Track conversion rates for all 4 funnel stages: signup, onboarding, value delivery, and payment
- Identify the stage with the lowest conversion rate (the bottleneck)
- Implement at least one specific fix to improve that bottleneck stage
- Measure the conversion rate improvement after implementing your fix (minimum 5% relative improvement OR 50 data points through the funnel, whichever comes first)
- Friends and family testing does not count - must be real potential customers

## Evidence Required
- Document showing before/after conversion rates for each funnel stage
- Description of what you identified as the bottleneck and why
- Explanation of the specific change(s) you made to fix it
- Screenshots or data proving the improvement (analytics dashboard, database queries, or spreadsheet with raw data)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show BEFORE conversion rates for all 4 funnel stages?** (signup → onboarding → value delivery → payment - should see percentages or raw numbers for each stage)

2. **Is there clear AFTER data showing improvement in the bottleneck stage?** (Must show at least 5% relative improvement OR data from minimum 50 users who entered the funnel)

3. **Did they identify which stage was the bottleneck and explain a specific fix?** (Should name the worst-performing stage and describe what change they made - not just "improved UX" but actual concrete actions)

4. **Does the evidence include actual data/screenshots?** (Analytics dashboard, spreadsheet with numbers, or database query results - not just written claims)

5. **Does the data appear to be from real potential customers?** (Numbers should show some variety in behavior; reject if it looks like 5-10 friends testing)

**Reject if:**

- Only shows "after" metrics without baseline "before" data to compare against
- Shows improvement of less than 5% AND fewer than 50 users in the dataset
- Data appears fabricated (all perfect conversions, suspiciously round numbers, or obvious test accounts like "test@test.com")
- Only describes what they plan to do, without evidence of actual implementation and results
- No actual fix is described (just says "we improved it" without explaining what changed)
- Evidence is just friends/family testing (look for signs like: very small sample size with 100% engagement, comments like "thanks for testing!", or obviously fake data)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show BEFORE conversion rates for all 4 funnel stages?** (signup → onboarding → value delivery → payment - should see percentages or raw numbers for each stage)","2. **Is there clear AFTER data showing improvement in the bottleneck stage?** (Must show at least 5% relative improvement OR data from minimum 50 users who entered the funnel)","3. **Did they identify which stage was the bottleneck and explain a specific fix?** (Should name the worst-performing stage and describe what change they made - not just \"improved UX\" but actual concrete actions)","4. **Does the evidence include actual data/screenshots?** (Analytics dashboard, spreadsheet with numbers, or database query results - not just written claims)","5. **Does the data appear to be from real potential customers?** (Numbers should show some variety in behavior; reject if it looks like 5-10 friends testing)"]},{"category":"Reject if","points":["- Only shows \"after\" metrics without baseline \"before\" data to compare against","- Shows improvement of less than 5% AND fewer than 50 users in the dataset","- Data appears fabricated (all perfect conversions, suspiciously round numbers, or obvious test accounts like \"test@test.com\")","- Only describes what they plan to do, without evidence of actual implementation and results","- No actual fix is described (just says \"we improved it\" without explaining what changed)","- Evidence is just friends/family testing (look for signs like: very small sample size with 100% engagement, comments like \"thanks for testing!\", or obviously fake data)"]}]$tj$::jsonb,
   'repeatable-tasks', 'high', 1, 6,
   210, 168, true, 'team', true,
   true, 28, false, 124,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-11', $tj$Setup Automatic Email Sequences$tj$, $tj$Create email sequences that send automatically when customers take specific actions$tj$,
   $tj$# Setup Automatic Email Sequences

## Task Description
Create and activate at least one automated email sequence that triggers and sends emails based on a specific customer action.

## Requirements
- Must include a minimum of 3 emails in the sequence
- Must have a clear trigger event (e.g., signup, purchase, abandoned cart, inactivity)
- Emails must send automatically without manual intervention
- Must include time delays between emails (e.g., immediate, +2 days, +5 days)
- Test emails or sequences in draft mode do NOT count

## Evidence Required
- Documentation showing your complete email sequence setup (screenshot or exported document showing trigger, all emails, and timing delays)
- Proof that the sequence is active/published (not in draft mode)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the documentation show at least 3 emails in the sequence?** Count the emails visible in the screenshot/document - there must be 3 or more separate emails.

2. **Is there a clear trigger event shown?** Look for a trigger like "when someone signs up", "after purchase", "abandoned cart", or similar automatic action (not "manual send").

3. **Are time delays visible between the emails?** Check if delays are specified (examples: "immediately", "wait 2 days", "+5 days", "after 1 week"). Each email should have timing information.

4. **Is the sequence marked as active/published/live?** Look for status indicators like "Active", "Published", "Live", "On", or a toggle switch in the "on" position. Must NOT say "Draft", "Paused", or "Inactive".

5. **Can you identify the email automation tool being used?** The screenshot should show a recognizable email platform interface (Mailchimp, Klaviyo, ActiveCampaign, ConvertKit, HubSpot, etc.) - not just a text document describing what they plan to do.

**Reject if:**

- The sequence only has 1-2 emails (requirement is minimum 3)
- The sequence status shows "Draft", "Paused", "Inactive", or is clearly not live
- No timing delays are shown between emails (all emails would send at once)
- The trigger is "manual send" or requires human action each time
- Only a written description or plan is provided (not actual platform documentation/screenshot)
- The documentation shows a test/example sequence from a tutorial rather than their own setup$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the documentation show at least 3 emails in the sequence?** Count the emails visible in the screenshot/document - there must be 3 or more separate emails.","2. **Is there a clear trigger event shown?** Look for a trigger like \"when someone signs up\", \"after purchase\", \"abandoned cart\", or similar automatic action (not \"manual send\").","3. **Are time delays visible between the emails?** Check if delays are specified (examples: \"immediately\", \"wait 2 days\", \"+5 days\", \"after 1 week\"). Each email should have timing information.","4. **Is the sequence marked as active/published/live?** Look for status indicators like \"Active\", \"Published\", \"Live\", \"On\", or a toggle switch in the \"on\" position. Must NOT say \"Draft\", \"Paused\", or \"Inactive\".","5. **Can you identify the email automation tool being used?** The screenshot should show a recognizable email platform interface (Mailchimp, Klaviyo, ActiveCampaign, ConvertKit, HubSpot, etc.) - not just a text document describing what they plan to do."]},{"category":"Reject if","points":["- The sequence only has 1-2 emails (requirement is minimum 3)","- The sequence status shows \"Draft\", \"Paused\", \"Inactive\", or is clearly not live","- No timing delays are shown between emails (all emails would send at once)","- The trigger is \"manual send\" or requires human action each time","- Only a written description or plan is provided (not actual platform documentation/screenshot)","- The documentation shows a test/example sequence from a tutorial rather than their own setup"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 4,
   140, 112, true, 'team', true,
   false, 7, false, 125,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-12', $tj$Create a Product Satisfaction Survey$tj$, $tj$Measure how much customers would miss your product if gone$tj$,
   $tj$# Create a Product Satisfaction Survey

## Task Description
Create and deploy a survey asking customers "How would you feel if you could no longer use [product name]?" and collect at least 30 responses.

## Requirements
- Survey must include the core question: "How would you feel if you could no longer use [product name]?" with answer options: "Very disappointed", "Somewhat disappointed", "Not disappointed"
- Must collect at least 30 responses from actual users (not friends/family/teammates)
- Survey must include at least 2 follow-up questions asking why they selected their answer or what the primary benefit is
- Must calculate the percentage who answered "Very disappointed" (this is your PMF score)
- Responses from people who never used your product do NOT count

## Evidence Required
- Public link to survey results dashboard or spreadsheet showing all responses
- Screenshot showing total response count (must show 30+)
- Your calculated PMF score (% who answered "Very disappointed")$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the survey include the exact core question?** Open the survey link and verify it asks "How would you feel if you could no longer use [product name]?" with three answer options: "Very disappointed", "Somewhat disappointed", and "Not disappointed"

2. **Are there at least 30 total responses visible?** Check the results dashboard or spreadsheet - count or verify the total shows 30 or more responses

3. **Does the survey include at least 2 follow-up questions?** Verify there are additional questions asking respondents WHY they selected their answer or what the PRIMARY BENEFIT of the product is

4. **Is the PMF score calculated and shown?** Confirm the student has calculated and displayed the percentage of respondents who answered "Very disappointed"

5. **Do the responses appear to be from real users?** Look at the follow-up answers - do they reference specific features or use cases? (Not generic answers like "it's good" or "I like it")

**Reject if:**

- The survey link is not accessible or requires login credentials to view results
- Fewer than 30 responses are shown in the results
- The core question wording is significantly different or missing the three required answer options
- All responses came in within a very short time window (suggests fake/bulk responses from same person)
- Follow-up answers are suspiciously similar, generic, or clearly not from people who've used the product (e.g., "N/A", "Nice product", repeated identical answers)
- No PMF score percentage is calculated or shown
- The survey is missing the required follow-up questions$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the survey include the exact core question?** Open the survey link and verify it asks \"How would you feel if you could no longer use [product name]?\" with three answer options: \"Very disappointed\", \"Somewhat disappointed\", and \"Not disappointed\"","2. **Are there at least 30 total responses visible?** Check the results dashboard or spreadsheet - count or verify the total shows 30 or more responses","3. **Does the survey include at least 2 follow-up questions?** Verify there are additional questions asking respondents WHY they selected their answer or what the PRIMARY BENEFIT of the product is","4. **Is the PMF score calculated and shown?** Confirm the student has calculated and displayed the percentage of respondents who answered \"Very disappointed\"","5. **Do the responses appear to be from real users?** Look at the follow-up answers - do they reference specific features or use cases? (Not generic answers like \"it's good\" or \"I like it\")"]},{"category":"Reject if","points":["- The survey link is not accessible or requires login credentials to view results","- Fewer than 30 responses are shown in the results","- The core question wording is significantly different or missing the three required answer options","- All responses came in within a very short time window (suggests fake/bulk responses from same person)","- Follow-up answers are suspiciously similar, generic, or clearly not from people who've used the product (e.g., \"N/A\", \"Nice product\", repeated identical answers)","- No PMF score percentage is calculated or shown","- The survey is missing the required follow-up questions"]}]$tj$::jsonb,
   'customer-acquisition', 'high', 1, 8,
   230, 184, true, 'team', true,
   false, 7, false, 126,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-14', $tj$Develop a Compelling New Feature for Users$tj$, $tj$Build a feature that solves a real problem your users face today.$tj$,
   $tj$# Develop a Compelling New Feature for Users

## Task Description
Build and deploy a new feature that solves a documented user problem and is actively used by real users.

## Requirements
- Feature must be fully functional and deployed to production (not staging/test environments)
- Must solve a problem validated through at least 3 user interviews or support tickets documented before development started
- Feature must be used by at least 10 unique users within 7 days of launch
- Simple UI changes, bug fixes, or configuration updates do NOT count as new features
- Must be a net-new capability that users could not do before

## Evidence Required
- Document containing: problem statement from user research, feature description, deployment date, and usage metrics showing 10+ unique users
- Link to the live feature in your production application$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document include a clear problem statement with references to at least 3 user interviews OR support tickets dated BEFORE the feature was built?** (Check for dates, user quotes, or ticket numbers)

2. **Is there a live, working link to the feature in a production application?** (Click the link yourself - does it load and function? Is it clearly not a test/staging environment?)

3. **Does the document show usage metrics proving at least 10 unique users used the feature within 7 days of launch?** (Look for a table, screenshot, or analytics showing user count and dates)

4. **Is this a NEW capability users couldn't do before?** (Based on the description, could users already do this with existing features? Would this be considered just a UI tweak or bug fix?)

5. **Does the document include a specific deployment/launch date?** (There should be a clear date when the feature went live to production)

**Reject if:**

- The document references user research dated AFTER the feature was built (they made it up after the fact)
- The feature link goes to localhost, a staging site, or doesn't work at all
- Usage metrics show fewer than 10 unique users, or the time period is longer than 7 days after launch
- The "feature" is just a UI color change, text update, bug fix, or minor configuration change
- No deployment date is provided, or dates are inconsistent/impossible (launch date before research date)
- The document is clearly AI-generated fluff without real data or specific details$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document include a clear problem statement with references to at least 3 user interviews OR support tickets dated BEFORE the feature was built?** (Check for dates, user quotes, or ticket numbers)","2. **Is there a live, working link to the feature in a production application?** (Click the link yourself - does it load and function? Is it clearly not a test/staging environment?)","3. **Does the document show usage metrics proving at least 10 unique users used the feature within 7 days of launch?** (Look for a table, screenshot, or analytics showing user count and dates)","4. **Is this a NEW capability users couldn't do before?** (Based on the description, could users already do this with existing features? Would this be considered just a UI tweak or bug fix?)","5. **Does the document include a specific deployment/launch date?** (There should be a clear date when the feature went live to production)"]},{"category":"Reject if","points":["- The document references user research dated AFTER the feature was built (they made it up after the fact)","- The feature link goes to localhost, a staging site, or doesn't work at all","- Usage metrics show fewer than 10 unique users, or the time period is longer than 7 days after launch","- The \"feature\" is just a UI color change, text update, bug fix, or minor configuration change","- No deployment date is provided, or dates are inconsistent/impossible (launch date before research date)","- The document is clearly AI-generated fluff without real data or specific details"]}]$tj$::jsonb,
   'repeatable-tasks', 'high', 1, 12,
   270, 216, true, 'team', true,
   true, 14, false, 127,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-13', $tj$Reach 10 Sales$tj$, $tj$Complete 10 verified sales of your product or service to paying customers.$tj$,
   $tj$# Reach 10 Sales

## Task Description

## Requirements
- Must complete at least 10 successful customer transactions
- All sales must involve real payments for legitimate products or services
- Transactions must occur within the task timeframe from the date you started
- All sales must be verifiable through official transaction records
- Refunded, cancelled, fake, or test purchases do NOT count
- Multiple purchases from the same customer are allowed if they are separate legitimate transactions
- Friends/family transactions only count if they are genuine customer purchases at fair market value

## Evidence Required
- Documentation proving at least 10 completed customer transactions
- Bank statements, payment processor reports, invoices, or sales records with payment confirmations
- Evidence must clearly show dates, payment amounts, and transaction completion$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there at least 10 completed sales?** Count the paid transactions in the records, or use the total in the payment report. Leave out refunded, cancelled and test payments. Are there still 10 or more?

2. **Do the records come from an official source?** Is the proof a bank statement, a payment processor report (e.g., Stripe or PayPal), or invoices with payment confirmations?

3. **Can you see the date, amount and payment status of each sale?** Pick 5 sales at random. Does each one show when it was paid, how much, and that the payment went through?

4. **Were the sales made during the task?** Are all 10 sales dated after the team started this task?

5. **Are these real customers buying the startup's product or service?** Do the descriptions and amounts fit what the startup sells? Repeat customers count if each purchase is separate. Friends and family count only if they paid the normal price.

**Note for reviewers:**
- **Do NOT ask for** full customer names, contact details, account numbers or card details. Hidden personal details are correct, as long as you can tell the transactions apart.

**Reject if:**

- Fewer than 10 completed sales are left after removing refunded, cancelled and test payments
- The only proof is the team's own spreadsheet or list, with no payment records behind it
- Invoices were sent, but there is no proof that they were paid
- Dates, amounts or payment confirmations are missing, or the sales were made before the team started the task
- One purchase was split into several payments to reach 10
- Payments come from team members, or look like gifts, loans, donations or money sent back and forth between the same people
- The records are clearly edited, or the document link doesn't work$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there at least 10 completed sales?** Count the paid transactions in the records, or use the total in the payment report. Leave out refunded, cancelled and test payments. Are there still 10 or more?","2. **Do the records come from an official source?** Is the proof a bank statement, a payment processor report (e.g., Stripe or PayPal), or invoices with payment confirmations?","3. **Can you see the date, amount and payment status of each sale?** Pick 5 sales at random. Does each one show when it was paid, how much, and that the payment went through?","4. **Were the sales made during the task?** Are all 10 sales dated after the team started this task?","5. **Are these real customers buying the startup's product or service?** Do the descriptions and amounts fit what the startup sells? Repeat customers count if each purchase is separate. Friends and family count only if they paid the normal price."]},{"category":"Note for reviewers","points":["- **Do NOT ask for** full customer names, contact details, account numbers or card details. Hidden personal details are correct, as long as you can tell the transactions apart."]},{"category":"Reject if","points":["- Fewer than 10 completed sales are left after removing refunded, cancelled and test payments","- The only proof is the team's own spreadsheet or list, with no payment records behind it","- Invoices were sent, but there is no proof that they were paid","- Dates, amounts or payment confirmations are missing, or the sales were made before the team started the task","- One purchase was split into several payments to reach 10","- Payments come from team members, or look like gifts, loans, donations or money sent back and forth between the same people","- The records are clearly edited, or the document link doesn't work"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 40,
   600, 480, true, 'team', true,
   false, 7, false, 128,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-14', $tj$Reach 30 Sales$tj$, $tj$Complete 30 verified sales of your product or service to real paying customers.$tj$,
   $tj$# Reach 30 Sales

## Task Description

## Requirements
- Must complete at least 30 successful customer transactions
- All sales must involve legitimate customer payments
- Transactions must be completed within the task timeframe from the date you started
- Every transaction must be verifiable through official financial records
- Cancelled, refunded, fake, or internal/test purchases do NOT count
- Revenue may come from repeat or new customers
- Friends/family purchases only count if they are legitimate purchases at standard market pricing

## Evidence Required
- Financial documentation showing at least 30 completed customer transactions
- Payment processor exports, invoices, receipts, or bank/payment records confirming all sales
- Documentation must clearly display transaction dates, amounts, and payment confirmations$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there at least 30 completed sales?** Count the paid transactions in the records, or use the total in the payment report. Leave out refunded, cancelled and test payments. Are there still 30 or more?

2. **Do the records come from an official source?** Is the proof a bank statement, a payment processor report (e.g., Stripe or PayPal), or invoices with payment confirmations?

3. **Can you see the date, amount and payment status of each sale?** Pick 10 sales at random. Does each one show when it was paid, how much, and that the payment went through?

4. **Were the sales made during the task?** Are all 30 sales dated after the team started this task?

5. **Are these real customers buying the startup's product or service?** Do the descriptions and amounts fit what the startup sells? Repeat customers count if each purchase is separate. Friends and family count only if they paid the normal price.

**Note for reviewers:**
- **Do NOT ask for** full customer names, contact details, account numbers or card details. Hidden personal details are correct, as long as you can tell the transactions apart.

**Reject if:**

- Fewer than 30 completed sales are left after removing refunded, cancelled and test payments
- The only proof is the team's own spreadsheet or list, with no payment records behind it
- Invoices were sent, but there is no proof that they were paid
- Dates, amounts or payment confirmations are missing, or the sales were made before the team started the task
- One purchase was split into several payments to reach 30
- Payments come from team members, or look like gifts, loans, donations or money sent back and forth between the same people
- The records are clearly edited, or the document link doesn't work$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there at least 30 completed sales?** Count the paid transactions in the records, or use the total in the payment report. Leave out refunded, cancelled and test payments. Are there still 30 or more?","2. **Do the records come from an official source?** Is the proof a bank statement, a payment processor report (e.g., Stripe or PayPal), or invoices with payment confirmations?","3. **Can you see the date, amount and payment status of each sale?** Pick 10 sales at random. Does each one show when it was paid, how much, and that the payment went through?","4. **Were the sales made during the task?** Are all 30 sales dated after the team started this task?","5. **Are these real customers buying the startup's product or service?** Do the descriptions and amounts fit what the startup sells? Repeat customers count if each purchase is separate. Friends and family count only if they paid the normal price."]},{"category":"Note for reviewers","points":["- **Do NOT ask for** full customer names, contact details, account numbers or card details. Hidden personal details are correct, as long as you can tell the transactions apart."]},{"category":"Reject if","points":["- Fewer than 30 completed sales are left after removing refunded, cancelled and test payments","- The only proof is the team's own spreadsheet or list, with no payment records behind it","- Invoices were sent, but there is no proof that they were paid","- Dates, amounts or payment confirmations are missing, or the sales were made before the team started the task","- One purchase was split into several payments to reach 30","- Payments come from team members, or look like gifts, loans, donations or money sent back and forth between the same people","- The records are clearly edited, or the document link doesn't work"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 80,
   1000, 800, true, 'team', true,
   false, 7, false, 129,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-15', $tj$Reach 60 Sales$tj$, $tj$Complete 60 verified sales of your product or service to real paying customers.$tj$,
   $tj$# Reach 60 Sales

## Task Description

## Requirements
- Must complete at least 60 successful customer transactions
- All sales must involve legitimate customer payments
- Transactions must be completed within the task timeframe from the date you started
- Every transaction must be verifiable through official financial records
- Cancelled, refunded, fake, or internal/test purchases do NOT count
- Revenue may come from repeat or new customers
- Friends/family purchases only count if they are legitimate purchases at standard market pricing

## Evidence Required
- Financial documentation showing at least 60 completed customer transactions
- Payment processor exports, invoices, receipts, or bank/payment records confirming all sales
- Documentation must clearly display transaction dates, amounts, and payment confirmations$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there at least 60 completed sales?** Count the paid transactions in the records, or use the total in the payment report. Leave out refunded, cancelled and test payments. Are there still 60 or more?

2. **Do the records come from an official source?** Is the proof a bank statement, a payment processor report (e.g., Stripe or PayPal), or invoices with payment confirmations?

3. **Can you see the date, amount and payment status of each sale?** Pick 10 sales at random. Does each one show when it was paid, how much, and that the payment went through?

4. **Were the sales made during the task?** Are all 60 sales dated after the team started this task?

5. **Are these real customers buying the startup's product or service?** Do the descriptions and amounts fit what the startup sells? Repeat customers count if each purchase is separate. Friends and family count only if they paid the normal price.

**Note for reviewers:**
- **Do NOT ask for** full customer names, contact details, account numbers or card details. Hidden personal details are correct, as long as you can tell the transactions apart.

**Reject if:**

- Fewer than 60 completed sales are left after removing refunded, cancelled and test payments
- The only proof is the team's own spreadsheet or list, with no payment records behind it
- Invoices were sent, but there is no proof that they were paid
- Dates, amounts or payment confirmations are missing, or the sales were made before the team started the task
- One purchase was split into several payments to reach 60
- Payments come from team members, or look like gifts, loans, donations or money sent back and forth between the same people
- The records are clearly edited, or the document link doesn't work$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there at least 60 completed sales?** Count the paid transactions in the records, or use the total in the payment report. Leave out refunded, cancelled and test payments. Are there still 60 or more?","2. **Do the records come from an official source?** Is the proof a bank statement, a payment processor report (e.g., Stripe or PayPal), or invoices with payment confirmations?","3. **Can you see the date, amount and payment status of each sale?** Pick 10 sales at random. Does each one show when it was paid, how much, and that the payment went through?","4. **Were the sales made during the task?** Are all 60 sales dated after the team started this task?","5. **Are these real customers buying the startup's product or service?** Do the descriptions and amounts fit what the startup sells? Repeat customers count if each purchase is separate. Friends and family count only if they paid the normal price."]},{"category":"Note for reviewers","points":["- **Do NOT ask for** full customer names, contact details, account numbers or card details. Hidden personal details are correct, as long as you can tell the transactions apart."]},{"category":"Reject if","points":["- Fewer than 60 completed sales are left after removing refunded, cancelled and test payments","- The only proof is the team's own spreadsheet or list, with no payment records behind it","- Invoices were sent, but there is no proof that they were paid","- Dates, amounts or payment confirmations are missing, or the sales were made before the team started the task","- One purchase was split into several payments to reach 60","- Payments come from team members, or look like gifts, loans, donations or money sent back and forth between the same people","- The records are clearly edited, or the document link doesn't work"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 160,
   1800, 1440, true, 'team', true,
   false, 7, false, 130,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-16', $tj$Reach 100 Sales$tj$, $tj$Complete 100 verified sales of your product or service to real paying customers.$tj$,
   $tj$# Reach 100 Sales

## Task Description

## Requirements
- Must complete at least 100 successful customer transactions
- All sales must involve legitimate customer payments
- Transactions must be completed within the task timeframe from the date you started
- Every transaction must be verifiable through official financial records
- Cancelled, refunded, fake, or internal/test purchases do NOT count
- Revenue may come from repeat or new customers
- Friends/family purchases only count if they are legitimate purchases at standard market pricing

## Evidence Required
- Financial documentation showing at least 100 completed customer transactions
- Payment processor exports, invoices, receipts, or bank/payment records confirming all sales
- Documentation must clearly display transaction dates, amounts, and payment confirmations$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there at least 100 completed sales?** Count the paid transactions in the records, or use the total in the payment report. Leave out refunded, cancelled and test payments. Are there still 100 or more?

2. **Do the records come from an official source?** Is the proof a bank statement, a payment processor report (e.g., Stripe or PayPal), or invoices with payment confirmations?

3. **Can you see the date, amount and payment status of each sale?** Pick 10 sales at random. Does each one show when it was paid, how much, and that the payment went through?

4. **Were the sales made during the task?** Are all 100 sales dated after the team started this task?

5. **Are these real customers buying the startup's product or service?** Do the descriptions and amounts fit what the startup sells? Repeat customers count if each purchase is separate. Friends and family count only if they paid the normal price.

**Note for reviewers:**
- **Do NOT ask for** full customer names, contact details, account numbers or card details. Hidden personal details are correct, as long as you can tell the transactions apart.

**Reject if:**

- Fewer than 100 completed sales are left after removing refunded, cancelled and test payments
- The only proof is the team's own spreadsheet or list, with no payment records behind it
- Invoices were sent, but there is no proof that they were paid
- Dates, amounts or payment confirmations are missing, or the sales were made before the team started the task
- One purchase was split into several payments to reach 100
- Payments come from team members, or look like gifts, loans, donations or money sent back and forth between the same people
- The records are clearly edited, or the document link doesn't work$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there at least 100 completed sales?** Count the paid transactions in the records, or use the total in the payment report. Leave out refunded, cancelled and test payments. Are there still 100 or more?","2. **Do the records come from an official source?** Is the proof a bank statement, a payment processor report (e.g., Stripe or PayPal), or invoices with payment confirmations?","3. **Can you see the date, amount and payment status of each sale?** Pick 10 sales at random. Does each one show when it was paid, how much, and that the payment went through?","4. **Were the sales made during the task?** Are all 100 sales dated after the team started this task?","5. **Are these real customers buying the startup's product or service?** Do the descriptions and amounts fit what the startup sells? Repeat customers count if each purchase is separate. Friends and family count only if they paid the normal price."]},{"category":"Note for reviewers","points":["- **Do NOT ask for** full customer names, contact details, account numbers or card details. Hidden personal details are correct, as long as you can tell the transactions apart."]},{"category":"Reject if","points":["- Fewer than 100 completed sales are left after removing refunded, cancelled and test payments","- The only proof is the team's own spreadsheet or list, with no payment records behind it","- Invoices were sent, but there is no proof that they were paid","- Dates, amounts or payment confirmations are missing, or the sales were made before the team started the task","- One purchase was split into several payments to reach 100","- Payments come from team members, or look like gifts, loans, donations or money sent back and forth between the same people","- The records are clearly edited, or the document link doesn't work"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 200,
   2200, 1760, true, 'team', true,
   false, 7, false, 131,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-17', $tj$Gather & Publish 3 Customer Testimonials$tj$, $tj$Get 3 customers to share their experience with your business publicly$tj$,
   $tj$# Gather & Publish 3 Customer Testimonials

## Task Description
Collect testimonials from 3 different customers and publish them on a publicly accessible platform where they are visible and attributed to real people.

## Requirements
- Must have exactly 3 testimonials from 3 different customers (not friends, family, or test users)
- Each testimonial must be at least 50 words long
- Each testimonial must include the customer's full name and be publicly visible
- Must have written permission from each of the 3 customers, given before you publish, to use their full name and their words publicly
- Testimonials must be published on your website, social media, or a third-party review platform (Google Reviews, Trustpilot, etc.)
- Screenshots or fake testimonials do NOT count - must be live and verifiable

## Evidence Required
- Single document URL containing links to all 3 published testimonials (Google Doc, Notion page, or similar)
- Each testimonial link must be clickable and publicly accessible without login
- Proof of permission from each of the 3 customers (e.g., screenshot of an email or chat message where they agree to have their full name and words published). Submit these separately, not in the public document, and hide private details such as phone numbers and email addresses$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** Open the submitted URL without needing to log in or request access - does it load?

2. **Are there 3 clickable testimonial links?** Click each link in the document - do all 3 links work and lead to publicly visible testimonials?

3. **Are testimonials from 3 different people?** Check that each testimonial shows a different full name (first + last name visible).

4. **Is each testimonial at least 50 words?** Count the words in each testimonial - do all 3 meet the minimum length?

5. **Are testimonials on legitimate platforms?** Verify each is published on: the startup's website, a recognized social media platform (LinkedIn, Facebook, Instagram, Twitter), OR a third-party review site (Google Reviews, Trustpilot, Yelp, G2, etc.)

6. **Do testimonials mention actual experience?** Read each one - does it describe using the product/service (not just generic praise like "Great company!")?

7. **Is there proof of permission from all 3 customers?** Did they submit written permission from each customer (such as an email or chat message), given before the testimonial was published, agreeing to have their full name and words made public? The published testimonial is not enough on its own.

**Reject if:**

- The document requires login, access request, or permissions to view
- Fewer than 3 testimonials or links are provided
- Any testimonial is under 50 words long
- Proof of permission is missing for any of the 3 customers
- Testimonials are only screenshots or images (must be live text on a platform)
- Any testimonial appears on a personal blog, a "fake review" site, or an unverifiable platform
- Testimonials show only first names or are anonymous
- Links lead to private/deleted content or error pages
- All testimonials are posted within the same 24-hour period (likely coordinated, not organic)
- The testimonials appear to be from the same person using different names (similar writing style, grammar patterns, or posted from same account)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** Open the submitted URL without needing to log in or request access - does it load?","2. **Are there 3 clickable testimonial links?** Click each link in the document - do all 3 links work and lead to publicly visible testimonials?","3. **Are testimonials from 3 different people?** Check that each testimonial shows a different full name (first + last name visible).","4. **Is each testimonial at least 50 words?** Count the words in each testimonial - do all 3 meet the minimum length?","5. **Are testimonials on legitimate platforms?** Verify each is published on: the startup's website, a recognized social media platform (LinkedIn, Facebook, Instagram, Twitter), OR a third-party review site (Google Reviews, Trustpilot, Yelp, G2, etc.)","6. **Do testimonials mention actual experience?** Read each one - does it describe using the product/service (not just generic praise like \"Great company!\")?","7. **Is there proof of permission from all 3 customers?** Did they submit written permission from each customer (such as an email or chat message), given before the testimonial was published, agreeing to have their full name and words made public? The published testimonial is not enough on its own."]},{"category":"Reject if","points":["- The document requires login, access request, or permissions to view","- Fewer than 3 testimonials or links are provided","- Any testimonial is under 50 words long","- Proof of permission is missing for any of the 3 customers","- Testimonials are only screenshots or images (must be live text on a platform)","- Any testimonial appears on a personal blog, a \"fake review\" site, or an unverifiable platform","- Testimonials show only first names or are anonymous","- Links lead to private/deleted content or error pages","- All testimonials are posted within the same 24-hour period (likely coordinated, not organic)","- The testimonials appear to be from the same person using different names (similar writing style, grammar patterns, or posted from same account)"]}]$tj$::jsonb,
   'customer-acquisition', 'high', 1, 3,
   180, 144, true, 'team', true,
   false, 7, false, 132,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-18', $tj$Craft a Client Case Study Story$tj$, $tj$Document how your client solved a problem and achieved measurable results.$tj$,
   $tj$# Craft a Client Case Study Story

## Task Description
Create a documented case study showing how a real client used your product/service to solve a specific problem and achieve measurable results.

## Requirements
- Must feature a real client (not hypothetical or anonymous)
- Must have the client's written permission, given before you publish, to name them and publish their story and results
- Must identify one specific problem the client faced before using your solution
- Must include at least 2 quantifiable metrics showing results (e.g., "increased revenue by 30%", "reduced time by 5 hours/week")
- Must be at least 500 words
- Does NOT count: testimonials without metrics, generic praise, or AI-generated content without real data

## Evidence Required
- URL to published document (Google Doc, Notion page, PDF, or blog post)
- Document must be publicly accessible or shared with viewing permissions
- Proof of the client's permission (e.g., screenshot of an email or chat message where they agree to be named and have their results published). Submit this separately, not in the published document, and hide private details such as phone numbers and email addresses$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is there a real, named client?** Open the document and check if it includes the client's name, company name, or identifiable business (not just "a client" or "someone").

2. **Does it describe one specific problem?** Read the story - is there a clear "before" situation explaining what problem the client faced before using this solution?

3. **Are there at least 2 measurable results?** Look for specific numbers like percentages, dollar amounts, time saved, or quantities (e.g., "grew from 50 to 200 users" or "saved $5,000"). Vague claims like "much better" or "significant improvement" don't count.

4. **Is the document at least 500 words?** Copy the text and paste it into a word counter tool (like wordcounter.net) to verify length.

5. **Can you actually access and read the document?** Click the URL - does it open without requiring login credentials or special permissions?

6. **Is there proof of the client's permission?** Did they submit written permission from the client (such as an email or chat message), given before the case study was published, agreeing to be named and to have their story and results published? A client quote in the case study is not enough on its own.

**Reject if:**

- The document is just a testimonial quote or review without a detailed story
- The client is anonymous, hypothetical, or clearly fictional ("John D." or "a startup founder")
- No proof of the client's permission is provided
- Results mentioned are vague without specific numbers ("better performance", "great results")
- The document is under 500 words or appears to be AI-generated template content with placeholder data
- The link is broken, requires login, or you get a permission denied error$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is there a real, named client?** Open the document and check if it includes the client's name, company name, or identifiable business (not just \"a client\" or \"someone\").","2. **Does it describe one specific problem?** Read the story - is there a clear \"before\" situation explaining what problem the client faced before using this solution?","3. **Are there at least 2 measurable results?** Look for specific numbers like percentages, dollar amounts, time saved, or quantities (e.g., \"grew from 50 to 200 users\" or \"saved $5,000\"). Vague claims like \"much better\" or \"significant improvement\" don't count.","4. **Is the document at least 500 words?** Copy the text and paste it into a word counter tool (like wordcounter.net) to verify length.","5. **Can you actually access and read the document?** Click the URL - does it open without requiring login credentials or special permissions?","6. **Is there proof of the client's permission?** Did they submit written permission from the client (such as an email or chat message), given before the case study was published, agreeing to be named and to have their story and results published? A client quote in the case study is not enough on its own."]},{"category":"Reject if","points":["- The document is just a testimonial quote or review without a detailed story","- The client is anonymous, hypothetical, or clearly fictional (\"John D.\" or \"a startup founder\")","- No proof of the client's permission is provided","- Results mentioned are vague without specific numbers (\"better performance\", \"great results\")","- The document is under 500 words or appears to be AI-generated template content with placeholder data","- The link is broken, requires login, or you get a permission denied error"]}]$tj$::jsonb,
   'customer-acquisition', 'high', 1, 5,
   200, 160, true, 'team', true,
   false, 7, false, 133,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-15', $tj$Showcase Customer Wins on Social Media$tj$, $tj$Post a customer success story to your social media channels$tj$,
   $tj$# Showcase Customer Wins on Social Media

## Task Description
Post a customer success story to your social media channels that highlights a real result your customer achieved.

## Requirements
- Post must feature a specific, real customer (not hypothetical or generic)
- Must include a measurable result or outcome the customer achieved (e.g., "increased sales by 30%", "saved 5 hours per week", "gained 1000 followers")
- Must be published on a public social media platform (LinkedIn, Twitter/X, Instagram, Facebook, or TikTok)
- Must have the customer's written permission, given before you publish, to name them and share their story and results
- A customer quote or testimonial is a good addition, but it does NOT replace permission
- Personal profiles or test accounts with fewer than 50 followers do NOT count

## Evidence Required
- URL to the published social media post
- Screenshot showing the post is live and publicly visible
- Proof of the customer's permission (e.g., screenshot of an email or chat message where they agree to be named and have their story and results shared)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is this a real social media post on a recognized platform?** Click the URL - does it go to a live, public post on LinkedIn, Twitter/X, Instagram, Facebook, or TikTok (not a screenshot or draft)?

2. **Does the post name a specific customer?** Look at the post content - is there a real customer name, company name, or identifiable person mentioned (not "a customer" or "one client")?

3. **Is there a measurable result included?** Does the post mention a specific outcome with numbers or clear metrics (like "30% increase", "saved 5 hours", "$10K revenue", "1000 new followers")?

4. **Is there proof of customer permission?** Did they submit written permission from the customer (such as an email or chat message), given before the post was published, agreeing to be named and to have their story and results shared? A quote, testimonial, or tag in the post is not enough on its own.

5. **Does the account have legitimate following?** Check the poster's profile - do they have at least 50 followers/connections? (This ensures it's not a throwaway test account)

**Reject if:**

- The URL leads to a private/locked post, a deleted post, or doesn't work
- The post talks about customers in general terms without naming anyone specific ("our customers love us", "clients have seen great results")
- No numbers or specific outcomes are mentioned - only vague claims like "got better results" or "was very happy"
- No proof of the customer's permission is provided, even if the post includes a customer quote or testimonial
- The account was clearly just created (has default profile picture, fewer than 50 followers, and only 1-2 posts total)
- The post appears to be about a fake/test customer (customer name is generic like "John Smith from Test Company" or "Sample Customer")$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is this a real social media post on a recognized platform?** Click the URL - does it go to a live, public post on LinkedIn, Twitter/X, Instagram, Facebook, or TikTok (not a screenshot or draft)?","2. **Does the post name a specific customer?** Look at the post content - is there a real customer name, company name, or identifiable person mentioned (not \"a customer\" or \"one client\")?","3. **Is there a measurable result included?** Does the post mention a specific outcome with numbers or clear metrics (like \"30% increase\", \"saved 5 hours\", \"$10K revenue\", \"1000 new followers\")?","4. **Is there proof of customer permission?** Did they submit written permission from the customer (such as an email or chat message), given before the post was published, agreeing to be named and to have their story and results shared? A quote, testimonial, or tag in the post is not enough on its own.","5. **Does the account have legitimate following?** Check the poster's profile - do they have at least 50 followers/connections? (This ensures it's not a throwaway test account)"]},{"category":"Reject if","points":["- The URL leads to a private/locked post, a deleted post, or doesn't work","- The post talks about customers in general terms without naming anyone specific (\"our customers love us\", \"clients have seen great results\")","- No numbers or specific outcomes are mentioned - only vague claims like \"got better results\" or \"was very happy\"","- No proof of the customer's permission is provided, even if the post includes a customer quote or testimonial","- The account was clearly just created (has default profile picture, fewer than 50 followers, and only 1-2 posts total)","- The post appears to be about a fake/test customer (customer name is generic like \"John Smith from Test Company\" or \"Sample Customer\")"]}]$tj$::jsonb,
   'repeatable-tasks', 'medium', 1, 3,
   130, 104, true, 'team', true,
   true, 14, false, 134,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-19', $tj$Turbocharge Your Site for a 90+ PageSpeed Score$tj$, $tj$Optimize your site speed and measure performance improvements$tj$,
   $tj$# Turbocharge Your Site for a 90+ PageSpeed Score

## Task Description
Optimize your website to achieve a PageSpeed Insights score of 90 or higher on mobile.

## Requirements
- Site must score 90+ on Google PageSpeed Insights (mobile version)
- Must be a real website with actual content (not a single "Hello World" page)
- Site must have at least 3 different pages with navigation between them
- Improvements must include at least 2 of these optimizations: image compression, code minification, caching implementation, or lazy loading
- Sites using only pre-optimized templates without custom improvements do NOT count

## Evidence Required
- URL of your optimized website
- Screenshot of Google PageSpeed Insights showing 90+ mobile score with your URL visible
- Brief explanation (100-200 words) listing which specific optimizations you implemented$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Test the URL yourself** - Does the submitted website load and have at least 3 different pages you can navigate between (e.g., Home, About, Contact)?

2. **Run PageSpeed test yourself** - Go to pagespeed.web.dev, enter their URL, and test mobile performance. Does it score 90 or higher?

3. **Check content substance** - Does the site have real content on multiple pages (paragraphs, images, real information), not just "Hello World" or placeholder text?

4. **Verify the screenshot** - Does the uploaded screenshot show Google PageSpeed Insights with a 90+ mobile score AND match the submitted URL?

5. **Review optimizations explanation** - Did they list at least 2 specific optimization techniques they used (image compression, code minification, caching, or lazy loading)?

**Reject if:**

- PageSpeed score is below 90 when you test it yourself
- The site is just a blank page, single "Hello World", or obvious template with no real content
- Screenshot doesn't match the submitted URL or shows desktop score instead of mobile
- They didn't explain which optimizations they used, or explanation is under 100 words
- It's clearly an unmodified template site (like default Wix/Squarespace) with zero custom optimization work$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Test the URL yourself** - Does the submitted website load and have at least 3 different pages you can navigate between (e.g., Home, About, Contact)?","2. **Run PageSpeed test yourself** - Go to pagespeed.web.dev, enter their URL, and test mobile performance. Does it score 90 or higher?","3. **Check content substance** - Does the site have real content on multiple pages (paragraphs, images, real information), not just \"Hello World\" or placeholder text?","4. **Verify the screenshot** - Does the uploaded screenshot show Google PageSpeed Insights with a 90+ mobile score AND match the submitted URL?","5. **Review optimizations explanation** - Did they list at least 2 specific optimization techniques they used (image compression, code minification, caching, or lazy loading)?"]},{"category":"Reject if","points":["- PageSpeed score is below 90 when you test it yourself","- The site is just a blank page, single \"Hello World\", or obvious template with no real content","- Screenshot doesn't match the submitted URL or shows desktop score instead of mobile","- They didn't explain which optimizations they used, or explanation is under 100 words","- It's clearly an unmodified template site (like default Wix/Squarespace) with zero custom optimization work"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 5,
   150, 120, true, 'team', true,
   false, 7, false, 135,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-20', $tj$Develop a Strategic SEO Plan for Page 2$tj$, $tj$Optimize your site structure and content to rank on search engine first pages$tj$,
   $tj$# Develop a Strategic SEO Plan for Page 2

## Task Description
Create and implement an SEO optimization plan that moves one of your website pages from search engine results page 2 (or lower) to page 1 for a specific keyword.

## Requirements
- Must identify a specific target keyword where your page currently ranks on page 2 or lower (positions 11-50)
- Must document your starting ranking position with dated proof
- Must achieve page 1 ranking (positions 1-10) for that keyword within the task period
- SEO plan must include at least 3 specific optimization actions taken (e.g., on-page content changes, backlinks acquired, technical improvements)
- Keyword must have search volume (searches from real users, not branded terms only you would search)

## Evidence Required
- Document (PDF or Google Doc) containing:
  - Screenshots showing before ranking (page 2+) and after ranking (page 1) with dates visible
  - The specific target keyword and your page URL
  - List of 3+ optimization actions you implemented with brief descriptions$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document show clear BEFORE and AFTER ranking screenshots with visible dates?** Look for two screenshots: one showing the page ranking on page 2 or lower (position 11+), and another showing it on page 1 (position 1-10). Dates must be visible in the screenshots.

2. **Can you verify the keyword has real search volume?** Search the keyword yourself on Google. Does it appear to be a real keyword people would search (not just a brand name or random phrase only the student would search)?

3. **Is the target page clearly identified and does it match the rankings shown?** Check that the same URL appears consistently in the before/after screenshots and in the document description.

4. **Are at least 3 specific SEO optimization actions listed with explanations?** Count the optimization actions. Each should describe what was actually done (e.g., "Added 800 words of content about X", "Acquired backlink from Y website", "Improved page speed from 4s to 2s").

5. **Do the before and after dates show a reasonable timeframe?** The "before" date should come before the "after" date, with enough time between them to be realistic (at least a few days apart).

**Reject if:**

- Screenshots are missing dates, or dates are clearly photoshopped/edited
- The keyword is obviously branded (only includes the student's company name) or appears to have zero search volume when you test it yourself
- Before and after screenshots show the same ranking position, or the "before" isn't actually page 2 or lower
- Fewer than 3 optimization actions are listed, or they're too vague (e.g., just "did SEO")
- The document is clearly fabricated (different URLs in before/after, impossible ranking jumps in 1 day, fake screenshot overlays)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document show clear BEFORE and AFTER ranking screenshots with visible dates?** Look for two screenshots: one showing the page ranking on page 2 or lower (position 11+), and another showing it on page 1 (position 1-10). Dates must be visible in the screenshots.","2. **Can you verify the keyword has real search volume?** Search the keyword yourself on Google. Does it appear to be a real keyword people would search (not just a brand name or random phrase only the student would search)?","3. **Is the target page clearly identified and does it match the rankings shown?** Check that the same URL appears consistently in the before/after screenshots and in the document description.","4. **Are at least 3 specific SEO optimization actions listed with explanations?** Count the optimization actions. Each should describe what was actually done (e.g., \"Added 800 words of content about X\", \"Acquired backlink from Y website\", \"Improved page speed from 4s to 2s\").","5. **Do the before and after dates show a reasonable timeframe?** The \"before\" date should come before the \"after\" date, with enough time between them to be realistic (at least a few days apart)."]},{"category":"Reject if","points":["- Screenshots are missing dates, or dates are clearly photoshopped/edited","- The keyword is obviously branded (only includes the student's company name) or appears to have zero search volume when you test it yourself","- Before and after screenshots show the same ranking position, or the \"before\" isn't actually page 2 or lower","- Fewer than 3 optimization actions are listed, or they're too vague (e.g., just \"did SEO\")","- The document is clearly fabricated (different URLs in before/after, impossible ranking jumps in 1 day, fake screenshot overlays)"]}]$tj$::jsonb,
   'customer-acquisition', 'medium', 1, 16,
   260, 208, true, 'team', true,
   false, 7, false, 136,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-21', $tj$[SEO] Rank in the first page on Google$tj$, $tj$Optimize your site structure and content to rank on search engine first pages$tj$,
   $tj$# [SEO] Rank in the first page on Google

## Task Description
Achieve a first-page ranking on Google for a relevant search query related to your product or service.

## Requirements
- The search query must be relevant to your product/business
- The query **cannot** be your brand name or product name
- The ranking must be organic (not paid ads)

## Evidence Required
- Screenshot of Google search results showing your page on the first page
- The exact search query used
- Direct link to your ranked page
- Screenshot must be dated within the last 7 days$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. Is the ranked page on Google's first page (positions 1-10)?
2. Is the search query relevant to the student's product or service?
3. Is the query a generic/keyword search, **not** the brand or product name?

**Reject if:**
- Query is just the brand name or product name
- Result is a paid ad, not organic ranking$tj$,
   $tj$[{"category":"What to evaluate","points":["1. Is the ranked page on Google's first page (positions 1-10)?","2. Is the search query relevant to the student's product or service?","3. Is the query a generic/keyword search, **not** the brand or product name?"]},{"category":"Reject if","points":["- Query is just the brand name or product name","- Result is a paid ad, not organic ranking"]}]$tj$::jsonb,
   'customer-acquisition', 'medium', 1, 12,
   220, 176, true, 'team', true,
   false, 7, false, 137,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-22', $tj$Elevate to Top SEO Rankings for Keywords$tj$, $tj$Optimize your site structure and content to rank on search engine first pages$tj$,
   $tj$# Elevate to Top SEO Rankings for Keywords

## Task Description
Achieve first-page search engine rankings for at least 3 relevant keywords related to your startup's core offering.

## Requirements
- Must rank on page 1 (positions 1-10) for at least 3 different keywords
- Keywords must be relevant to your startup's product or service (no unrelated/low-competition keywords)
- Rankings must be verifiable in Google search results (incognito mode)
- Must maintain rankings for at least 7 consecutive days
- Personal brand names or made-up terms do NOT count as valid keywords

## Evidence Required
- Document (PDF or Google Doc) containing:
  - List of 3+ keywords you're ranking for
  - Screenshots of search results showing your site on page 1 for each keyword (taken in incognito mode)
  - Date stamps proving 7-day consistency (before/after screenshots)
  - Your website URL and relevant landing pages for each keyword$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are there at least 3 different keywords listed?** Check that the submission includes 3 or more distinct keyword phrases.

2. **Are the keywords actual search terms (not just brand names)?** The keywords should be generic terms people would search (like "project management tool" or "vegan meal delivery"). Reject if they're just the startup's name or made-up phrases.

3. **Can you verify the rankings yourself?** Open an incognito/private browser window, search each keyword on Google, and check if their website appears in positions 1-10 on the first page right now.

4. **Are there date-stamped screenshots showing 7-day consistency?** Look for "before" and "after" screenshots (or multiple dated screenshots) spanning at least 7 days, proving the rankings held steady.

5. **Do the screenshots show incognito mode and include visible dates?** Screenshots should show they were taken in private/incognito browsing (check for the incognito icon) and include a visible date/timestamp.

6. **Is the website URL clearly visible in the search results?** Confirm the domain shown in the search results matches the startup's actual website.

**Reject if:**

- Keywords are only the company's brand name, founder's name, or made-up terms with zero competition
- Screenshots are from logged-in Google accounts (not incognito mode) - these show personalized results
- Only current rankings shown without proof of 7-day consistency (missing the before/after dates)
- Keywords are completely unrelated to the startup's actual product (like ranking for random low-competition terms)
- Screenshots appear edited, manipulated, or show rankings from paid ads instead of organic results$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are there at least 3 different keywords listed?** Check that the submission includes 3 or more distinct keyword phrases.","2. **Are the keywords actual search terms (not just brand names)?** The keywords should be generic terms people would search (like \"project management tool\" or \"vegan meal delivery\"). Reject if they're just the startup's name or made-up phrases.","3. **Can you verify the rankings yourself?** Open an incognito/private browser window, search each keyword on Google, and check if their website appears in positions 1-10 on the first page right now.","4. **Are there date-stamped screenshots showing 7-day consistency?** Look for \"before\" and \"after\" screenshots (or multiple dated screenshots) spanning at least 7 days, proving the rankings held steady.","5. **Do the screenshots show incognito mode and include visible dates?** Screenshots should show they were taken in private/incognito browsing (check for the incognito icon) and include a visible date/timestamp.","6. **Is the website URL clearly visible in the search results?** Confirm the domain shown in the search results matches the startup's actual website."]},{"category":"Reject if","points":["- Keywords are only the company's brand name, founder's name, or made-up terms with zero competition","- Screenshots are from logged-in Google accounts (not incognito mode) - these show personalized results","- Only current rankings shown without proof of 7-day consistency (missing the before/after dates)","- Keywords are completely unrelated to the startup's actual product (like ranking for random low-competition terms)","- Screenshots appear edited, manipulated, or show rankings from paid ads instead of organic results"]}]$tj$::jsonb,
   'customer-acquisition', 'high', 1, 24,
   390, 312, true, 'team', true,
   false, 7, false, 138,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-23', $tj$[SEO] Rank in the Top 3 on Google$tj$, $tj$Optimize your site structure and content to rank on search engine first pages$tj$,
   $tj$# [SEO] Rank in the Top 3 on Google

## Task Description
Achieve a top 3 ranking on Google for a relevant search query related to your product or service.

## Requirements
- The search query must be relevant to your product/business
- The query **cannot** be your brand name or product name
- The ranking must be organic (not paid ads)
- Your page must appear in positions 1-3

## Evidence Required
- The exact search query used
- Direct link to your ranked page$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. Search the provided query on Google yourself
2. Is the ranked page in positions 1-3?
3. Is the search query relevant to the student's product or service?
4. Is the query a generic/keyword search, **not** the brand or product name?
5. Does the provided link match the result you see?

**Reject if:**
- Query is just the brand name or product name
- Page ranks below position 3
- Result is a paid ad, not organic ranking
- Link doesn't appear in the top 3 when you search$tj$,
   $tj$[{"category":"What to evaluate","points":["1. Search the provided query on Google yourself","2. Is the ranked page in positions 1-3?","3. Is the search query relevant to the student's product or service?","4. Is the query a generic/keyword search, **not** the brand or product name?","5. Does the provided link match the result you see?"]},{"category":"Reject if","points":["- Query is just the brand name or product name","- Page ranks below position 3","- Result is a paid ad, not organic ranking","- Link doesn't appear in the top 3 when you search"]}]$tj$::jsonb,
   'customer-acquisition', 'medium', 1, 18,
   280, 224, true, 'team', true,
   false, 7, false, 139,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-24', $tj$Calculate Your Unit Economics (CAC, LTV, Margin)$tj$, $tj$Calculate what one customer costs to acquire and what they are worth, to check if growth makes money.$tj$,
   $tj$# Calculate Your Unit Economics (CAC, LTV, Margin)

## Task Description
Calculate the economics of one customer: how much it costs to get them (CAC), how much money they bring over time (LTV) and how much you keep after direct costs (gross margin). Use real data from your sales and marketing so far wherever possible. Check whether each new customer makes or loses money.

## Requirements
- CAC = total sales & marketing spend / number of new customers in the same period (include paid tools and ad spend)
- LTV = average revenue per customer per month x gross margin x average months a customer stays
- Gross margin = (price - direct cost per customer) / price
- Calculate the LTV : CAC ratio and the payback period (months to earn back CAC)
- Mark which numbers are real data and which are assumptions
- Write 2-3 sentences on what you must change to improve the numbers

## Evidence Required
- Spreadsheet with inputs, formulas and results for CAC, LTV, gross margin, LTV:CAC and payback period
- Notes showing which numbers are real and which are assumptions
- Short conclusion and improvement plan
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Are all metrics calculated?** Are CAC, LTV, gross margin, LTV:CAC and payback period all present?
2. **Are formulas correct?** Do the calculations follow the definitions in the task?
3. **Is real data used where possible?** Are real and assumed numbers clearly marked?
4. **Is there a conclusion?** Does the team explain what the numbers mean and what to improve?

**Reject if:**

- Any of the required metrics is missing
- Numbers are typed in without formulas or inputs
- CAC ignores marketing spend or tools, or LTV ignores margin
- All numbers are assumptions even though the team has sales data
- No conclusion or improvement plan$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Are all metrics calculated?** Are CAC, LTV, gross margin, LTV:CAC and payback period all present?","2. **Are formulas correct?** Do the calculations follow the definitions in the task?","3. **Is real data used where possible?** Are real and assumed numbers clearly marked?","4. **Is there a conclusion?** Does the team explain what the numbers mean and what to improve?"]},{"category":"Reject if","points":["- Any of the required metrics is missing","- Numbers are typed in without formulas or inputs","- CAC ignores marketing spend or tools, or LTV ignores margin","- All numbers are assumptions even though the team has sales data","- No conclusion or improvement plan"]}]$tj$::jsonb,
   'legal-finance', 'high', 1, 5,
   200, 160, true, 'team', true,
   false, 7, false, 140,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-25', $tj$Create Revenue Model and Financial Forecast$tj$, $tj$Build financial projections showing revenue, costs, and unit economics for 12-24 months$tj$,
   $tj$# Create Revenue Model and Financial Forecast

## Task Description
Build a financial model that projects your startup's revenue, costs, and unit economics for the next 12-24 months.

## Requirements
- Must include monthly projections for at least 12 months (maximum 24 months)
- Must define at least one revenue stream with clear pricing and volume assumptions
- Must include both fixed costs (e.g., salaries, rent) and variable costs (e.g., cost per customer)
- Must calculate unit economics: Customer Acquisition Cost (CAC) and Lifetime Value (LTV) or contribution margin per unit
- Spreadsheet templates without your own assumptions do NOT count

## Evidence Required
- Link to financial model document (Google Sheets, Excel, or PDF)
- Document must be viewable/downloadable without login$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** Open the link - does it load a financial spreadsheet or PDF without requiring login or special permissions?
2. **Does it cover 12+ months?** Check the columns/timeline - are there monthly projections for at least 12 months (up to 24 months maximum)?
3. **Are there specific revenue assumptions?** Look for at least one revenue stream with clear numbers for pricing (e.g., "$50/month subscription") and volume projections (e.g., "100 customers in month 1, 150 in month 2")
4. **Are costs broken down into fixed and variable?** Verify the model shows both types: fixed costs like salaries/rent AND variable costs that change with sales/customers
5. **Are unit economics calculated?** Check if the document calculates at least one of these: Customer Acquisition Cost (CAC), Lifetime Value (LTV), OR contribution margin per unit/customer
6. **Is this their own work?** Look at the assumptions and numbers - do they reflect a specific startup idea, or is this just a blank/generic template with placeholder text?

**Reject if:**

- Link requires login, special access, or doesn't open
- Shows fewer than 12 months of projections
- Only has total revenue without any pricing or volume assumptions explained
- Missing either fixed costs OR variable costs entirely
- No unit economics calculations present (no CAC, LTV, or margin calculations)
- Clearly a blank template or uses only example data (like "Company X" or "Product Y" without real details)
- Document is not a financial spreadsheet/model (e.g., just a text description of finances)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** Open the link - does it load a financial spreadsheet or PDF without requiring login or special permissions?","2. **Does it cover 12+ months?** Check the columns/timeline - are there monthly projections for at least 12 months (up to 24 months maximum)?","3. **Are there specific revenue assumptions?** Look for at least one revenue stream with clear numbers for pricing (e.g., \"$50/month subscription\") and volume projections (e.g., \"100 customers in month 1, 150 in month 2\")","4. **Are costs broken down into fixed and variable?** Verify the model shows both types: fixed costs like salaries/rent AND variable costs that change with sales/customers","5. **Are unit economics calculated?** Check if the document calculates at least one of these: Customer Acquisition Cost (CAC), Lifetime Value (LTV), OR contribution margin per unit/customer","6. **Is this their own work?** Look at the assumptions and numbers - do they reflect a specific startup idea, or is this just a blank/generic template with placeholder text?"]},{"category":"Reject if","points":["- Link requires login, special access, or doesn't open","- Shows fewer than 12 months of projections","- Only has total revenue without any pricing or volume assumptions explained","- Missing either fixed costs OR variable costs entirely","- No unit economics calculations present (no CAC, LTV, or margin calculations)","- Clearly a blank template or uses only example data (like \"Company X\" or \"Product Y\" without real details)","- Document is not a financial spreadsheet/model (e.g., just a text description of finances)"]}]$tj$::jsonb,
   'legal-finance', 'high', 1, 16,
   310, 248, true, 'team', true,
   false, 7, false, 141,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-26', $tj$Redefine Your Business Model for Success$tj$, $tj$Test how your business performs under different revenue and cost structures.$tj$,
   $tj$# Redefine Your Business Model for Success

## Task Description
Test and document how your business performs under at least 3 different revenue or cost structure scenarios.

## Requirements
- Must test minimum 3 distinct business model scenarios (e.g., subscription vs one-time payment, different pricing tiers, varying cost structures)
- Each scenario must include specific numbers for key metrics (revenue projections, costs, profit margins, break-even point)
- Must clearly identify which scenario performs best and explain why using concrete data
- Comparisons between friends/family or hypothetical customers do NOT count - must use realistic market assumptions
- Document must be at least 2 pages or 1,000 words

## Evidence Required
- A document (PDF, Google Doc, or presentation) comparing all 3+ business model scenarios
- Document must include financial projections with specific numbers for each scenario
- Must contain your final recommendation with data-driven reasoning$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document compare at least 3 different business model scenarios?** (e.g., subscription vs one-time payment, freemium vs paid, different pricing tiers, or varying cost structures - each should be distinctly different)

2. **Does each scenario include specific numbers for key financial metrics?** (Check that you can find actual numbers like "$X revenue", "Y% profit margin", "$Z break-even point" or similar - not just vague descriptions)

3. **Is there a clear final recommendation stating which scenario is best?** (Look for a conclusion that picks one scenario and explains why using the numbers/data from their analysis)

4. **Does the document meet the minimum length requirement?** (Document should be at least 2 pages if PDF/presentation, or approximately 1,000 words if text document - scroll through to verify it's substantive, not just padded with large fonts or images)

**Reject if:**

- Only 1-2 scenarios are analyzed (need minimum of 3 distinct business models)
- Scenarios lack specific numbers (phrases like "probably around..." or "could be high" without actual figures)
- No clear final recommendation, or recommendation doesn't reference the data from their scenarios
- Document is obviously padded (huge fonts, excessive spacing, mostly images) and doesn't contain substantive analysis
- Scenarios compare "friends vs family" or other non-business variations instead of actual business model alternatives$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document compare at least 3 different business model scenarios?** (e.g., subscription vs one-time payment, freemium vs paid, different pricing tiers, or varying cost structures - each should be distinctly different)","2. **Does each scenario include specific numbers for key financial metrics?** (Check that you can find actual numbers like \"$X revenue\", \"Y% profit margin\", \"$Z break-even point\" or similar - not just vague descriptions)","3. **Is there a clear final recommendation stating which scenario is best?** (Look for a conclusion that picks one scenario and explains why using the numbers/data from their analysis)","4. **Does the document meet the minimum length requirement?** (Document should be at least 2 pages if PDF/presentation, or approximately 1,000 words if text document - scroll through to verify it's substantive, not just padded with large fonts or images)"]},{"category":"Reject if","points":["- Only 1-2 scenarios are analyzed (need minimum of 3 distinct business models)","- Scenarios lack specific numbers (phrases like \"probably around...\" or \"could be high\" without actual figures)","- No clear final recommendation, or recommendation doesn't reference the data from their scenarios","- Document is obviously padded (huge fonts, excessive spacing, mostly images) and doesn't contain substantive analysis","- Scenarios compare \"friends vs family\" or other non-business variations instead of actual business model alternatives"]}]$tj$::jsonb,
   'legal-finance', 'medium', 1, 8,
   180, 144, true, 'team', true,
   false, 7, false, 142,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-27', $tj$Designate Bookkeeper & Set Outsourcing Metrics$tj$, $tj$Define who tracks finances and when to hire a professional bookkeeper.$tj$,
   $tj$# Designate Bookkeeper & Set Outsourcing Metrics

## Task Description
Assign a team member to handle bookkeeping and create written criteria for when you'll hire a professional bookkeeper.

## Requirements
- Name a specific person (founder or team member) responsible for bookkeeping until outsourcing
- Define at least 3 measurable triggers for hiring a professional bookkeeper (e.g., "$50K monthly revenue", "Series A funding", "20+ employees")
- Set a maximum number of hours per week the designated person should spend on bookkeeping before outsourcing becomes necessary
- Generic statements like "when we need help" or "when it gets too complex" do NOT count

## Evidence Required
- A document (Google Doc, Notion page, or PDF) containing the designated bookkeeper's name and your outsourcing criteria
- Document must be accessible via the provided URL$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** Open the provided URL - does it load a Google Doc, Notion page, PDF, or similar document (not just a screenshot)?

2. **Is a specific person named as bookkeeper?** Does the document clearly state who will handle bookkeeping (actual name or role like "Founder Jane" - not vague terms like "finance team")?

3. **Are there at least 3 measurable outsourcing triggers?** Does the document list 3+ specific, number-based criteria like "$50K monthly revenue", "Series A closed", or "15+ employees" (not vague phrases like "when it gets complex" or "when needed")?

4. **Is there a time-based threshold?** Does the document specify a maximum number of hours per week (e.g., "10 hours/week") that indicates when outsourcing becomes necessary?

5. **Are the metrics actually measurable?** Can each trigger be objectively verified with a number, event, or clear milestone (not subjective opinions)?

**Reject if:**

- The URL leads to an image/screenshot instead of an editable or viewable document
- No specific person is named (vague terms like "someone on the team" or "TBD")
- Fewer than 3 outsourcing triggers are listed
- Triggers are vague or subjective (e.g., "when things get busy", "if we need help", "when it's too much")
- No weekly hour limit is mentioned for the designated bookkeeper
- Document appears to be AI-generated template text with no customization to their actual startup
- The same generic document has been submitted by multiple students (compare names/details if suspicious)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** Open the provided URL - does it load a Google Doc, Notion page, PDF, or similar document (not just a screenshot)?","2. **Is a specific person named as bookkeeper?** Does the document clearly state who will handle bookkeeping (actual name or role like \"Founder Jane\" - not vague terms like \"finance team\")?","3. **Are there at least 3 measurable outsourcing triggers?** Does the document list 3+ specific, number-based criteria like \"$50K monthly revenue\", \"Series A closed\", or \"15+ employees\" (not vague phrases like \"when it gets complex\" or \"when needed\")?","4. **Is there a time-based threshold?** Does the document specify a maximum number of hours per week (e.g., \"10 hours/week\") that indicates when outsourcing becomes necessary?","5. **Are the metrics actually measurable?** Can each trigger be objectively verified with a number, event, or clear milestone (not subjective opinions)?"]},{"category":"Reject if","points":["- The URL leads to an image/screenshot instead of an editable or viewable document","- No specific person is named (vague terms like \"someone on the team\" or \"TBD\")","- Fewer than 3 outsourcing triggers are listed","- Triggers are vague or subjective (e.g., \"when things get busy\", \"if we need help\", \"when it's too much\")","- No weekly hour limit is mentioned for the designated bookkeeper","- Document appears to be AI-generated template text with no customization to their actual startup","- The same generic document has been submitted by multiple students (compare names/details if suspicious)"]}]$tj$::jsonb,
   'legal-finance', 'medium', 1, 3,
   130, 104, true, 'team', true,
   false, 7, false, 143,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-28', $tj$Create Internal Documentation$tj$, $tj$Map out and write down how your business actually works day-to-day$tj$,
   $tj$# Create Internal Documentation

## Task Description
Create written documentation that maps out the specific steps and workflows your business uses to operate on a daily basis.

## Requirements
- Must document at least 3 distinct business processes (e.g., customer onboarding, order fulfillment, customer support)
- Each process must include step-by-step instructions that someone new could follow
- Must be a permanent document (Google Doc, Notion page, wiki, or similar) - not just notes or chat messages
- Screenshots, temporary documents, or personal notes do NOT count
- Document must be accessible to your team members

## Evidence Required
- URL to your process documentation that is viewable by instructors
- Brief description (1-2 sentences) of which processes you documented$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** Open the provided URL - does it load a viewable document (Google Doc, Notion page, wiki, or similar permanent documentation tool)?

2. **Are there at least 3 distinct business processes documented?** Skim the document - can you identify 3 separate processes with clear titles or sections (e.g., "Customer Onboarding," "Order Fulfillment," "Handling Support Tickets")?

3. **Does each process have step-by-step instructions?** Check each of the 3 processes - does each one include numbered or bulleted steps that explain how to complete that process?

4. **Could someone new follow these instructions?** Read through one complete process - are the steps specific enough that someone unfamiliar with the business could understand what to do (includes what actions to take, not just vague descriptions)?

5. **Is this a permanent document format?** Confirm the format - is it in a documentation tool like Google Docs, Notion, Confluence, or a wiki (NOT a screenshot, PDF of handwritten notes, or chat message)?

**Reject if:**

- The URL doesn't work or requires special login credentials that weren't provided
- Only 1-2 processes are documented (need at least 3 distinct processes)
- The "processes" are just topic headings without actual step-by-step instructions
- It's submitted as screenshots, images of handwritten notes, or temporary formats (chat messages, direct messages, temporary pads)
- The steps are too vague to be actionable (e.g., "Handle customer complaints" without explaining HOW to handle them)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** Open the provided URL - does it load a viewable document (Google Doc, Notion page, wiki, or similar permanent documentation tool)?","2. **Are there at least 3 distinct business processes documented?** Skim the document - can you identify 3 separate processes with clear titles or sections (e.g., \"Customer Onboarding,\" \"Order Fulfillment,\" \"Handling Support Tickets\")?","3. **Does each process have step-by-step instructions?** Check each of the 3 processes - does each one include numbered or bulleted steps that explain how to complete that process?","4. **Could someone new follow these instructions?** Read through one complete process - are the steps specific enough that someone unfamiliar with the business could understand what to do (includes what actions to take, not just vague descriptions)?","5. **Is this a permanent document format?** Confirm the format - is it in a documentation tool like Google Docs, Notion, Confluence, or a wiki (NOT a screenshot, PDF of handwritten notes, or chat message)?"]},{"category":"Reject if","points":["- The URL doesn't work or requires special login credentials that weren't provided","- Only 1-2 processes are documented (need at least 3 distinct processes)","- The \"processes\" are just topic headings without actual step-by-step instructions","- It's submitted as screenshots, images of handwritten notes, or temporary formats (chat messages, direct messages, temporary pads)","- The steps are too vague to be actionable (e.g., \"Handle customer complaints\" without explaining HOW to handle them)"]}]$tj$::jsonb,
   'product-foundation', 'medium', 1, 4,
   140, 112, true, 'team', true,
   false, 7, false, 144,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-29', $tj$Map Your Team Gaps & Hiring Triggers$tj$, $tj$Identify skill gaps and set measurable hiring triggers for your first employee$tj$,
   $tj$# Map Your Team Gaps & Hiring Triggers

## Task Description
Create a document that identifies your startup's current skill gaps and defines specific, measurable triggers for when to make your first hire

## Requirements
- List at least 2 critical skill gaps your team currently has
- For each skill gap, specify whether you'll hire, outsource, or learn it yourself
- Include a proposed role title and 3-5 key responsibilities for your first hire
- Define at least 2 measurable hiring triggers (e.g., "when revenue hits $10K/month" or "when support tickets exceed 50/week")
- Friends or advisors helping occasionally do NOT count as filling skill gaps

## Evidence Required
- A link containing your skill gap analysis and hiring triggers
- Document must be viewable by instructors$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Can you access the document?** Open the link - does it load without requesting access?

2. **Does it list at least 3 specific skill gaps?** Look for concrete skills the team is missing (e.g., "iOS development", "paid advertising", "sales calls") - not vague terms like "marketing" or "growth"

3. **Are there at least 2 measurable hiring triggers with specific numbers?** Check for concrete metrics like "when revenue hits $X", "when we reach X customers", or "when weekly hours on X task exceed Y" - not vague statements like "when we're ready" or "when we can afford it"

4. **Does it include one proposed role with a title and 3-5 responsibilities?** Confirm there's a job title and a clear list of at least 3 specific tasks this person would do

5. **Does each skill gap show a plan?** For each gap listed, is there a decision stated: hire someone, outsource it, or learn it themselves?

**Reject if:**

- The document link doesn't work or requires access permission
- Skill gaps are too vague (just says "marketing" instead of specific skills like "SEO" or "email campaigns")
- Hiring triggers have no numbers (phrases like "when we feel ready" or "soon" instead of "$10K MRR" or "100 users")
- Lists friends, advisors, or occasional helpers as solving skill gaps (these don't count)
- Document is clearly a template that wasn't customized (generic placeholder text, no startup-specific details)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Can you access the document?** Open the link - does it load without requesting access?","2. **Does it list at least 3 specific skill gaps?** Look for concrete skills the team is missing (e.g., \"iOS development\", \"paid advertising\", \"sales calls\") - not vague terms like \"marketing\" or \"growth\"","3. **Are there at least 2 measurable hiring triggers with specific numbers?** Check for concrete metrics like \"when revenue hits $X\", \"when we reach X customers\", or \"when weekly hours on X task exceed Y\" - not vague statements like \"when we're ready\" or \"when we can afford it\"","4. **Does it include one proposed role with a title and 3-5 responsibilities?** Confirm there's a job title and a clear list of at least 3 specific tasks this person would do","5. **Does each skill gap show a plan?** For each gap listed, is there a decision stated: hire someone, outsource it, or learn it themselves?"]},{"category":"Reject if","points":["- The document link doesn't work or requires access permission","- Skill gaps are too vague (just says \"marketing\" instead of specific skills like \"SEO\" or \"email campaigns\")","- Hiring triggers have no numbers (phrases like \"when we feel ready\" or \"soon\" instead of \"$10K MRR\" or \"100 users\")","- Lists friends, advisors, or occasional helpers as solving skill gaps (these don't count)","- Document is clearly a template that wasn't customized (generic placeholder text, no startup-specific details)"]}]$tj$::jsonb,
   'team-growth', 'medium', 1, 2,
   120, 96, true, 'team', true,
   false, 7, false, 145,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-30', $tj$Build Your First Advisory Board & Cadence$tj$, $tj$Recruit advisors and schedule monthly check-ins for expert guidance.$tj$,
   $tj$# Build Your First Advisory Board & Cadence

## Task Description
Attract at least 2 qualified mentors and establish a documented monthly meeting schedule with each one.

## Requirements
- 2 advisors with relevant expertise (startup experience, industry knowledge, or functional skills your team lacks)
- Each advisor must have agreed to monthly check-ins for at least 3 months
- At least one meeting must have already occurred with each advisor
- Friends or family members do NOT count unless they have relevant professional experience

## Evidence Required
- Document containing: (1) names and credentials of each advisor, (2) their areas of expertise, (3) scheduled meeting cadence with dates for next 3 months, and (4) brief summary of first meeting with each advisor
- Document must be publicly accessible via the provided URL$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document list at least 3 advisors with their full names and credentials?** (Check that each advisor has a name and some professional background/title listed)

2. **Are the advisors qualified professionals?** (Each advisor should have startup experience, industry expertise, or functional skills mentioned - NOT just friends/family without relevant credentials)

3. **Is there a specific meeting schedule showing dates for the next 3 months for each advisor?** (Look for actual dates or a calendar - not just "we'll meet monthly")

4. **Does the document include a summary of a first meeting that already happened with each advisor?** (Should mention what was discussed or advice given - must be for ALL 3+ advisors)

5. **Can you access the document at the provided URL?** (Click the link yourself - it should open without requiring login or special permissions)

**Reject if:**

- Fewer than 3 advisors are listed
- Advisors are clearly friends/family with no relevant professional experience mentioned (look for phrases like "my friend", "my dad", generic descriptions with no real credentials)
- No specific meeting dates provided, or only vague statements like "monthly meetings"
- Missing first meeting summaries for one or more advisors, or summaries are suspiciously generic (could apply to anyone)
- Document is not accessible, requires login, or the URL is broken$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document list at least 3 advisors with their full names and credentials?** (Check that each advisor has a name and some professional background/title listed)","2. **Are the advisors qualified professionals?** (Each advisor should have startup experience, industry expertise, or functional skills mentioned - NOT just friends/family without relevant credentials)","3. **Is there a specific meeting schedule showing dates for the next 3 months for each advisor?** (Look for actual dates or a calendar - not just \"we'll meet monthly\")","4. **Does the document include a summary of a first meeting that already happened with each advisor?** (Should mention what was discussed or advice given - must be for ALL 3+ advisors)","5. **Can you access the document at the provided URL?** (Click the link yourself - it should open without requiring login or special permissions)"]},{"category":"Reject if","points":["- Fewer than 3 advisors are listed","- Advisors are clearly friends/family with no relevant professional experience mentioned (look for phrases like \"my friend\", \"my dad\", generic descriptions with no real credentials)","- No specific meeting dates provided, or only vague statements like \"monthly meetings\"","- Missing first meeting summaries for one or more advisors, or summaries are suspiciously generic (could apply to anyone)","- Document is not accessible, requires login, or the URL is broken"]}]$tj$::jsonb,
   'team-growth', 'medium', 1, 8,
   180, 144, true, 'team', true,
   false, 7, false, 146,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-31', $tj$Decide if and how to fundraise for your startup$tj$, $tj$Plan your fundraising needs: amount, equity trade-off, runway, and goals.$tj$,
   $tj$# Decide if and how to fundraise for your startup

## Task Description
Create a fundraising plan that defines your funding needs, equity structure, runway calculation, and specific milestones you'll achieve with the capital.

## Requirements
- Calculate exact funding amount needed with itemized breakdown (salaries, marketing, infrastructure, etc.)
- Define runway in months and burn rate per month based on your budget
- Specify equity percentage you're willing to offer (or state "bootstrapping" with explanation)
- List 3-5 concrete milestones you'll reach with this funding (must be measurable outcomes, not activities)
- Include decision rationale: why fundraising vs bootstrapping, or if bootstrapping, how you'll achieve profitability

## Evidence Required
- URL to document containing your fundraising plan with all requirements above
- Document must show calculations (not just final numbers)$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Does the document include a specific funding amount with an itemized breakdown?** (Check for individual line items like salaries, marketing, infrastructure, etc. - not just one total number)
2. **Are runway (in months) and monthly burn rate both clearly stated and do the numbers match the budget?** (Divide the funding amount by burn rate - does it equal the stated runway?)
3. **Is there a clear equity decision?** (Either a specific equity percentage offered OR a "bootstrapping" statement with explanation of why)
4. **Are there 3-5 specific, measurable milestones listed?** (Look for numbers/metrics like "reach 1,000 users" or "achieve $10K MRR" - NOT vague activities like "improve marketing" or "build features")
5. **Is there a rationale explaining the fundraising decision?** (Student explains WHY they chose fundraising vs bootstrapping, or if bootstrapping, HOW they'll reach profitability)

**Reject if:**

- The document is incomplete (missing any of the 5 requirements above)
- Numbers don't add up (runway calculation is wrong, or breakdown doesn't match total amount)
- Milestones are activities instead of measurable outcomes (e.g., "hire team" instead of "grow team to 5 people")
- The URL doesn't work or leads to a document you cannot access
- The plan is clearly generic/template text not customized to their actual startup$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Does the document include a specific funding amount with an itemized breakdown?** (Check for individual line items like salaries, marketing, infrastructure, etc. - not just one total number)","2. **Are runway (in months) and monthly burn rate both clearly stated and do the numbers match the budget?** (Divide the funding amount by burn rate - does it equal the stated runway?)","3. **Is there a clear equity decision?** (Either a specific equity percentage offered OR a \"bootstrapping\" statement with explanation of why)","4. **Are there 3-5 specific, measurable milestones listed?** (Look for numbers/metrics like \"reach 1,000 users\" or \"achieve $10K MRR\" - NOT vague activities like \"improve marketing\" or \"build features\")","5. **Is there a rationale explaining the fundraising decision?** (Student explains WHY they chose fundraising vs bootstrapping, or if bootstrapping, HOW they'll reach profitability)"]},{"category":"Reject if","points":["- The document is incomplete (missing any of the 5 requirements above)","- Numbers don't add up (runway calculation is wrong, or breakdown doesn't match total amount)","- Milestones are activities instead of measurable outcomes (e.g., \"hire team\" instead of \"grow team to 5 people\")","- The URL doesn't work or leads to a document you cannot access","- The plan is clearly generic/template text not customized to their actual startup"]}]$tj$::jsonb,
   'legal-finance', 'medium', 1, 16,
   260, 208, true, 'team', true,
   false, 7, false, 147,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-REC-16', $tj$Get Pitch Feedback & Refine Your Deck$tj$, $tj$Exchange pitches with another team and revise your deck based on their feedback$tj$,
   $tj$# Get Pitch Feedback & Refine Your Deck

## Task Description
Exchange pitch decks with another team, provide them with written feedback, receive their feedback on your deck, and create a revised version incorporating 2-5 specific improvements.

## Requirements
- Must exchange with a real team (not friends/family pretending to be a team)
- Must provide the other team with 2-5 specific, actionable feedback points in writing
- Must receive 2-5 written feedback points from the other team
- Must create a new version of your pitch deck with 2-5 visible changes based on feedback received
- Self-feedback does NOT count - must be from an external team

## Evidence Required
- Link to revised pitch deck with clear version number or date showing it's new
- Screenshot or document showing the written feedback you received from the other team
- Screenshot or document showing the written feedback you provided to the other team$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. Can you access a revised pitch deck at the provided link that has a clear version number or date (like "v2", "revised", or a recent date in the filename/title)?

2. Is there evidence of feedback RECEIVED from another team with at least 5 specific, actionable points (not generic comments like "looks good" - should mention specific slides, content, or design elements)?

3. Is there evidence of feedback GIVEN to another team with at least 5 specific, actionable points about their pitch deck?

4. Can you identify at least 3 clear changes in the revised deck that connect to the feedback received (compare feedback points to visible changes in slides)?

5. Does the feedback appear to come from a real external team working on their own startup (not just friends giving quick comments)?

**Reject if:**

- The pitch deck link is broken, password-protected without providing the password, or shows no version indicator suggesting it's been revised
- Fewer than 5 feedback points in either direction, or feedback is too vague (like "great job!", "needs work", "good design")
- The feedback received and feedback given appear to be from the same person/team (self-review or circular fake exchange)
- Cannot identify 3 specific changes between the feedback and the revised deck, or changes appear unrelated to the feedback received
- Evidence looks fabricated (identical writing styles in both feedback documents, unrealistic timestamps, feedback that doesn't match the deck content)$tj$,
   $tj$[{"category":"What to evaluate","points":["1. Can you access a revised pitch deck at the provided link that has a clear version number or date (like \"v2\", \"revised\", or a recent date in the filename/title)?","2. Is there evidence of feedback RECEIVED from another team with at least 5 specific, actionable points (not generic comments like \"looks good\" - should mention specific slides, content, or design elements)?","3. Is there evidence of feedback GIVEN to another team with at least 5 specific, actionable points about their pitch deck?","4. Can you identify at least 3 clear changes in the revised deck that connect to the feedback received (compare feedback points to visible changes in slides)?","5. Does the feedback appear to come from a real external team working on their own startup (not just friends giving quick comments)?"]},{"category":"Reject if","points":["- The pitch deck link is broken, password-protected without providing the password, or shows no version indicator suggesting it's been revised","- Fewer than 5 feedback points in either direction, or feedback is too vague (like \"great job!\", \"needs work\", \"good design\")","- The feedback received and feedback given appear to be from the same person/team (self-review or circular fake exchange)","- Cannot identify 3 specific changes between the feedback and the revised deck, or changes appear unrelated to the feedback received","- Evidence looks fabricated (identical writing styles in both feedback documents, unrealistic timestamps, feedback that doesn't match the deck content)"]}]$tj$::jsonb,
   'repeatable-tasks', 'medium', 1, 3,
   130, 104, true, 'team', true,
   true, 14, false, 148,
   array['stage-recurring'], (select id from public.achievements where context = 'team' and active and name = 'Recurring Tasks'));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-32', $tj$Build Your Demo Day Pitch Deck (10 slides)$tj$, $tj$Create a 10-slide pitch deck that tells your startup story with evidence from your validation and traction.$tj$,
   $tj$# Build Your Demo Day Pitch Deck (10 slides)

## Task Description
Create a pitch deck of about 10 slides for Demo Day, investors or partners. Every claim should be backed by evidence your team has collected: interviews, LOIs, pre-sales, users, revenue or metrics. Present it to at least one person outside your team and improve it based on feedback.

## Requirements
- About 10 slides covering: problem, customer, solution, validation evidence, product/demo, market size, business model, traction, team, ask (what you need)
- At least 3 slides must show real evidence (numbers, quotes, screenshots, results)
- Use your brand elements (logo, colours, fonts)
- Pitch it to at least 1 person outside the team (mentor, another team, potential customer) and note their feedback
- Make at least 2 changes based on that feedback

## Evidence Required
- Link to the final pitch deck
- Feedback notes from the test pitch and a list of changes made
- Document URL with all items above$tj$,
   $tj$## Review Instructions

**What to evaluate:**

1. **Is the deck complete?** Does it cover problem, customer, solution, validation, product, market, business model, traction, team and ask?
2. **Is it backed by evidence?** Do at least 3 slides show real numbers, quotes or results?
3. **Was it tested?** Are there feedback notes from someone outside the team?
4. **Was it improved?** Are at least 2 changes listed based on the feedback?

**Reject if:**

- Major sections missing (e.g. no problem, no ask)
- No real evidence - only claims and stock images
- No feedback notes or no changes made
- The link is broken or requires access$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the deck complete?** Does it cover problem, customer, solution, validation, product, market, business model, traction, team and ask?","2. **Is it backed by evidence?** Do at least 3 slides show real numbers, quotes or results?","3. **Was it tested?** Are there feedback notes from someone outside the team?","4. **Was it improved?** Are at least 2 changes listed based on the feedback?"]},{"category":"Reject if","points":["- Major sections missing (e.g. no problem, no ask)","- No real evidence - only claims and stock images","- No feedback notes or no changes made","- The link is broken or requires access"]}]$tj$::jsonb,
   'pitch', 'high', 1, 6,
   210, 168, true, 'team', true,
   false, 7, false, 149,
   array['stage-5'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

insert into public.tasks
  (template_code, title, description, detailed_instructions, review_instructions,
   peer_review_criteria, category, priority, difficulty_level, estimated_hours,
   base_xp_reward, base_points_reward, requires_review, activity_type, is_active,
   is_recurring, cooldown_days, is_mandatory, sort_order, tags, achievement_id)
values
  ('TJ-S5-33', $tj$5. Achievement: Growth Validated$tj$, $tj$Prove customers pay and you can improve growth with measured results.$tj$,
   $tj$# 5. Achievement: Growth Validated

## What this achievement proves
Customers pay for your product, you track the metrics that matter, and you have improved growth with a measured change.

## Requirements
- Mandatory stage tasks completed: Generate Your First 500 EUR in Sales, Define Key Metrics & Build KPI Dashboard, Review Funnel Metrics & Fix Key Bottleneck
- Revenue from real paying customers (not friends, family or test purchases)
- A KPI dashboard with a north star metric tracked for at least 4 weeks
- One funnel metric improved, with before and after data

## Evidence Required
- Payment proof: invoices, payment processor export or bank records
- Link or screenshots of the KPI dashboard covering at least 4 weeks
- Before/after data for the improved funnel metric and what you changed
- Document URL with all items above$tj$,
   $tj$## Review Instructions (StartSchool)

**What to evaluate:**

1. **Is the revenue real?** Do invoices or payment records show payments from real customers?
2. **Is the dashboard real and ongoing?** Does it show a north star metric with data across at least 4 weeks?
3. **Was a metric improved?** Is there before/after data and a clear description of the change made?

**Reject if:**

- Payments are from friends, family, refunds or test purchases
- Dashboard has fewer than 4 weeks of data or no north star metric
- The improvement has no before/after numbers$tj$,
   $tj$[{"category":"What to evaluate","points":["1. **Is the revenue real?** Do invoices or payment records show payments from real customers?","2. **Is the dashboard real and ongoing?** Does it show a north star metric with data across at least 4 weeks?","3. **Was a metric improved?** Is there before/after data and a clear description of the change made?"]},{"category":"Reject if","points":["- Payments are from friends, family, refunds or test purchases","- Dashboard has fewer than 4 weeks of data or no north star metric","- The improvement has no before/after numbers"]}]$tj$::jsonb,
   'customer-acquisition', 'urgent', 1, 0,
   200, 160, true, 'team', true,
   false, 7, true, 150,
   array['stage-5', 'mandatory', 'stage-achievement'], (select id from public.achievements where context = 'team' and active and stage_number = 5));

do $check$
begin
  if (select count(*) from public.tasks where template_code like 'TJ-%') <> 150 then
    raise exception 'seed count mismatch';
  end if;
  if exists (select 1 from public.tasks where template_code like 'TJ-%' and achievement_id is null) then
    raise exception 'task without stage';
  end if;
end
$check$;

commit;
