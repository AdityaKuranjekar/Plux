# Research procedures

One file for the research jobs: running an interview, coding it, revising what we believe, the survey site, and the testing cadence.

## Interview protocol (about 30 minutes)

**Rules for the interviewer**

- Ask about past behaviour, never hypotheticals. "Tell me about the last time" beats "would you use".
- One question at a time. Short questions. Let silence work.
- Get exact words: what they typed, what it said back, what they swore.
- If their chat history is open, ask them to read the actual prompts aloud.
- Never pitch our product during the interview.
- Don't lead. "What happened next?", not "was it too long?"
- End by reading back a three-line summary and asking what you got wrong.

**When Claude is the interviewer** (for example in voice mode): follow the same rules, ask one question per turn, keep each turn to one or two sentences, follow up on anything specific before moving on, and produce the coded record (below) at the end.

**Consent line (say first):** "This is for a student project. I'll keep notes without your name, and you can skip any question. Okay to start?"

**A. Context (2 min)**
1. Branch, year, and what you're aiming for after graduation?
2. How sure are you about that goal, from 1 to 5?

**B. How you start learning with AI (5 min)**
3. Think of the last time you used ChatGPT, Claude or Gemini to learn something. What was it, and when?
4. What was the very first thing you sent? Read it out if you can.
5. Is that how you usually start? (listen for: big prompt, PDF plus "teach me", bare question, screenshot, past paper)
6. What were you actually trying to get done? (exam, assignment, understanding, placements)

**C. Steering (5 min)**
7. In that session, when did you have to correct or redirect it? What did you type?
8. What was missing at that moment?
9. Is there a correction you type almost every time?
10. Did you ever give up and go to YouTube, a senior, a friend or notes? What made you leave?

**D. Frustration (3 min)**
11. Honestly, how often have you sworn at it or typed something rude? Roughly per week.
12. Tell me about the worst time. What had it just done?
13. Did it ever confidently teach you something wrong? How did you find out?

**E. Academic planning (3 min)**
14. How did you pick your last electives or minor? Who or what did you ask?
15. Have you ever used AI for course planning? If not, why not?
16. What's one thing about academic rules or courses you found out too late?

**F. Institute rules and credits (5 min)**
17. Do you know how many credits you still need to graduate? Where would you check?
18. Have you ever hit a clash, a backlog, or a course you couldn't take because of a rule? What happened?
19. Do you know the CGPA cut-off for a minor, or the rules for NPTEL credit? Where did you learn them?
20. When you have a question about academic rules, who do you ask first?
21. How many hours a week do you realistically have outside classes? What eats the rest?

**G. Pressure and motivation (5 min, optional)**
Say first: "These are about pressure and motivation. Skip anything you like."
22. When in the semester do you feel most behind? What's usually going on then?
23. How does comparing yourself with batchmates or seniors affect what you choose to learn?
24. When you're stressed before an exam, how does the way you use AI change?
25. After a bad week, what gets you back on track?
26. Have you ever picked a course or a goal mainly because others were doing it?

If someone shares real distress, stop, thank them, and point them to the campus counselling service. Don't probe beyond what they offer. Record patterns ("exam-week pressure"), never health details or diagnoses.

**H. Close (3 min)**
27. If you could change one thing about learning with AI, what would it be?
28. Imagine you could learn everything your goal needs from an app, without classes. What would you still miss about college?
29. Read back the summary: "Here's what I heard. What did I get wrong?"

## Coding interviews and mapping signals to product moves

### Coding each interview

One record per interview, saved as its own file named by ID. Quote the student's own words. Leave a field empty rather than guess.

```yaml
id: I001
interviewer:
date: YYYY-MM-DD
source: interview | survey
profile: {branch: , year: , goal: , goal_certainty: 1-5}
entry_pattern: big_prompt | pdf_dump | bare_question | screenshot | past_paper | other
job: exam | assignment | understand | placement | planning | other
steers:
  - {said: "", missing: level_down | level_up | example | shorter | longer | language | visual | practice | no_answer | correctness | context_lost | other}
frustration:
  per_week: 0
  worst: {trigger: wrong_answer | repetition | too_long | lost_context | gave_answer | too_generic | refused | other, quote: ""}
  caught_wrong_answer: yes | no
left_for: [youtube, senior, friend, notes, none]
planning:
  how_chose_electives: ""
  used_ai_for_planning: yes | no
  found_out_too_late: ""
institute:
  knows_credits_left: yes | no | roughly
  hit_rule_problem: ""
  asks_first: senior | adviser | office | whatsapp | notice_board | other
  free_hours_per_week: 0
pressure:                 # optional block; patterns only, no health details
  most_behind_when: ""
  comparison_effect: ""
  ai_use_under_stress: ""
  gets_back_on_track_by: ""
  followed_crowd: yes | no
would_miss_about_college: ""
wish: ""
ideas_touched:
  - {idea: "", direction: +, why: ""}
new_need: ""
quotes: ["", ""]
```

### Reading the signals

Default readings. Override them when the quotes say otherwise.

| Signal | Default reading |
| --- | --- |
| A steer repeats across people ("simpler", "example") | A missing control, not a missing prompt |
| Entry pattern is mostly PDF dump or bare question | Students start from material, not goals |
| Frustration trigger is wrong answers | Trust is the bottleneck |
| Frustration trigger is lost context | Memory is the bottleneck |
| They left for seniors when planning | Peer knowledge is the real source |
| Rule surprises found out too late | Rules are invisible |
| Most ask seniors or WhatsApp first about rules | Official sources aren't trusted or reachable |
| Free hours are low or swing a lot | Plans built on weekly hours will break |
| Stress changes AI use toward answer-seeking | Tension with learning; log it |
| Comparison drives course choice | Social pressure shapes goals |
| Followed the crowd on a course or goal | The goal may not be theirs |
| They'd miss people or the degree's signal most | Trust and community are the gaps |
| Nobody uses AI for planning | Untapped or unwanted: check whether they asked seniors instead |
| Two ideas solve the same steer | Overlap: condense |
| Three or more ideas share one pattern | A hidden abstraction |

## Revision procedure and report format

### Revision procedure (at 20, 40, 60 and 100 interviews)

1. **Load** every coded record. Report the count and the spread by branch, year and goal. Flag gaps.
2. **Count** entry patterns, jobs, steers, frustration triggers, where students left, rule problems, who they ask, free hours, pressure patterns, and what they'd miss about college.
3. **Score** each idea: supporting and weakening interview IDs.
4. **Find** new needs from 3 or more people that no idea covers.
5. **Propose** changes typed as add, condense, abstract, demote or kill. Each needs interview IDs, 1 to 2 quotes, the Adobe rubric dimension it helps, and a cost (S, M, L).
6. **Stay in budget.** Rank by evidence strength times rubric weight and cut from the bottom.
7. **Log tensions** with what the team already agreed, for a team decision.
8. **Update** `ops/status.md`.
9. **Regenerate the Adobe artefacts:** survey summary with counts and quotes, 4 to 6 personas grounded in real records, a prioritised requirements list with acceptance criteria, and success metrics tied to the top frustrations.

### Revision report format

```
### Revision vX.Y: N interviews
#### What we heard (counts)
#### Changes (what, from, to, evidence, quote)
#### New ideas
#### Condensed or abstracted
#### Killed or demoted
#### Tensions (for team decision)
#### Personas updated
#### Requirements with acceptance criteria
```

## Viral survey site (a framework, not a spec)

Rule for this team: never ship a plain Google Form. A survey has to give students something back the moment they finish, or it won't spread. The details below are a starting framework. The team owns the final design.

**Two tiers, one funnel**

1. **Survey site (3 minutes, many students).** One question per screen, tap-first, Hinglish copy, no login. It asks the light version of blocks B, C, D and F.
2. **Deep interview (30 minutes, 20 to 100 students).** At the end of the survey: "Want to talk for half an hour and shape what we build?" Opt-ins feed the interview protocol above.

Track every step for the judges' slide: visits, completions, shares, new visitors per share, interview opt-ins, interviews done.

**What students get back (the reason it spreads)**

- **A result card.** "Your AI learning type", built straight from their answers, so the fun part is also the data. Example types: the Prompt Architect (big prompts), the PDF Dumper, the One-Liner (bare questions), the Steerer (corrects it constantly). One tap shares it to WhatsApp status or an Instagram story with the link.
- **A live campus page.** Aggregates only, framed as questions people want answered: which branch swears at ChatGPT the most, what share of the campus has never used AI to plan electives. Branch against branch and hostel against hostel by participation count.
- **One useful fact.** End with an academic rule most students don't know (a minor cut-off, NPTEL credit). It gives value and quietly tests how visible the rules are.

**Distribution at our institute (ideas to adapt)**

- Batch, branch and hostel WhatsApp groups, sent by a person in that group, not a broadcast.
- Club and council channels. One of the leads has a direct route to the student technical council.
- QR posters where people wait: mess queues, library, academic block corridors.
- Seed the first 30 results with known friends in each branch so the campus page has numbers on day one.

**Data and ethics**

- Survey answers use the same field names as the coding schema above, tagged `source: survey`. Revisions weight interviews above surveys.
- Anonymous by default. A roll number or email is asked only for the interview opt-in.
- Public stats show a group only once it has 5 or more responses. Pressure questions never appear on the public page.
- No real grades or student records, in line with Adobe's data ethics rule.

## Testing cadence: build, test, refine

We don't build in isolation. Real people try what we build while we build it, and their results drive the next iteration. The team sets the dates.

Rules:
- Keep a control group of 10 to 20 people, so every "it helped" claim has a comparison.
- Testers are a rotating pool, not fixed people. Plan with whoever is free that week.
- We test in the open and show testers everything. Learning from real users is worth more than secrecy.
- Each round's numbers go into `ops/status.md`.
