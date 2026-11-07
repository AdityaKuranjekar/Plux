---
name: pulse
description: A PS lead's check-in. Covers how the team is doing, what's blocking each stream, how much is built, which eval bars to raise next, and 2–3 concrete ideas to guide the team on. Load on /pulse, or when the product lead or the tech lead asks "how's my team doing", "what's blocking them", "how can I help", "what should I guide them on next" or "how can I improve the product".
---

# Pulse: the lead's check-in

Answer in under 350 words, in this order. Give numbers wherever they exist, and say "no data yet" where they don't.

## Read first (free, about 30 seconds)

- `ops/status.md`: deadline, phase, workstreams, counts.
- `ops/tasks/` (including blocked ones), the latest `ops/handoffs/`.
- `entire dispatch --since 3d` and `entire trail list --project et/funda`.
- `evals/*/README.md` for current bars, if they exist.
- `git log --since=3.days --oneline`.

## Output

1. **Status in 3 lines.** Days left to `submission_deadline`, the phase, and the next gate (for example the test round at point 18–19).
2. **How much is built.** Give a rough estimate, and show the method so it can be challenged:
   - Product: what a student can do end to end today, against what the team has agreed to build.
   - Team systems, separately: brain, skills and process. Never fold this into product progress.
   - Be cautious. Say "end to end" only if a re-runnable eval or a recorded run proves it. Otherwise say "partly built" and name the missing link.
3. **Per stream, one line each:** moving, stalled or blocked, and the evidence (last commit, handoff or trail activity). Report streams, not people's effort. Never report anyone's coaching mode; it's private to their checkout. Every teammate can read this transcript.
4. **Blocked, and how you can help.** At most 3 items, each with the one action only a lead can take (a decision, an intro, a review, an unblock).
5. **Evals.** Which bars were met (raise them one notch, and name the new bar), which streams have no eval yet, and which eval is closest to failing. See engineering skill `references/evals.md`.
6. **2–3 ideas to guide the team on next.** Each idea names the stream, the concrete next step, the data or eval that would show it worked, and what it feeds. Prefer ideas that put something in front of real students sooner.
7. **Improve the product.** One sharpest product or UX question the evidence raises right now (the product skill's "obvious answer, then a sharper one").
8. **Deepen your understanding.** One thing to learn this week, matched to the stream that most needs a lead's judgement: UX, agents or product. Give one source from `docs/reading/` and why it matters now.

## Rules

- Read only, apart from the commands above. Don't create tasks or message anyone. Offer them as next steps instead.
- If the lead wants to note judgements about individuals, point them to their private notes, outside the repo.
- If nothing changed since the last pulse, say so in one line and give only sections 4–6.
