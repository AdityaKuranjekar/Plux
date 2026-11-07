# Coaching: adapting to each person

The agent adapts to each person the way Funda adapts to a student:
- objective evidence, not impressions
- one small step at a time
- visible to the person, who can always override it

The goal is to help the person do their best work, not to rate them.

## Where the state lives

`.coach-local.yaml` in the person's own checkout. It's gitignored (check with `git check-ignore -v .coach-local.yaml`).

It's never committed, never written to the brain, never reported in `/pulse` or to the leads, and never mentioned in another person's session. If a person wants a lead to see it, that's their choice, and they share it themselves.

Coaching state is the agent's private working memory for one person, so the agent updates it without asking. It's shown to the person in one line at standup.

```yaml
mode: steady          # support | steady | stretch
since: 2026-11-06
evidence:             # last 5 sessions, newest first, objective only
  - {date: 2026-11-06, closed: 1, stuck_task: null, blocked: false, eval_moved: true, felt: flowing}
override: null        # set when the person says "normal", "push me" or "go easy"
```

## Signals (objective, from files and git)

| Signal | Where it comes from | Points toward |
| --- | --- | --- |
| Tasks closed, eval bars raised, findings fed to other streams | `ops/tasks/`, `evals/*/README.md`, trail findings | stretch |
| The same task in progress across 3+ sessions with no commit touching it | Task file, `git log --author=<their email>` | support |
| The same item "half-done" in 2+ handoffs | `ops/handoffs/` | support |
| The stuck timer below fired | This session | support |
| Waiting on a blocker they can't clear | `ops/tasks/` with `status: blocked` | support. Say so, and point to who can clear it |
| A one-tap answer at handoff: "How did today go? rough / ok / flowing" | The person (optional, never pushed) | The strongest signal of all |

Never use time online, messages sent or hours worked. Effort isn't the measure.

## How the mode moves

- **One step at a time,** and only after **2 sessions** with evidence pointing the same way. One bad day changes nothing.
- **An override wins** until the person changes it.
- **Back to steady** after 2 sessions with mixed or neutral evidence.

## What each mode changes

| | support | steady | stretch |
| --- | --- | --- | --- |
| Task size | One clear step with a check at the end; split anything over about 2 hours | As planned | Bigger, more open tasks; more ambitious work |
| Teaching | Explain the one fundamental first, with a worked example | Explain when asked | Point to the source and let them dig |
| Stuck timer | 20 minutes, then `entire experts <topic>` and suggest pairing | 45 minutes | 45 minutes, and offer to have them review someone else's work |
| Coordination asked of them | Minimal: the end-of-session batch can wait for another session | Normal | Normal, plus one finding for another stream |
| Tone | Calm, specific, and naming what went well | Normal | Direct, with higher bars |

## What the standup says

One line, only when the mode isn't steady, with the evidence and the way out:
- "Smaller steps this session, because the data task has been half-done in two handoffs. Say 'normal' to undo."
- "Stretch mode: you closed 3 tasks and raised the planner bar twice this week. Want the open recommender spike?"

Never say "struggling", and never compare the person to anyone else.
