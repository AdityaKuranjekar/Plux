# Stand-in shift: the work continues while you sleep

People sleep and attend class; agents don't need to. A stand-in shift lets an agent keep pushing an owner's workstream forward while they're away, **at the owner's quality, inside the owner's stream**, and hand it back for review. It's opt-in, per handoff.

## Opting in (at handoff)

The handoff file gets a `stand_in` block, which the owner approves:

```yaml
stand_in:
  allowed: true
  scope: "Finish the CP-SAT credit-cap constraint and make tests/test_caps.py pass on all 80 profiles"
  done_when: "pytest tests/test_caps.py green; eval script shows 0 cap violations"
  may_touch: [planner/, tests/test_caps.py]
  must_not: ["change the plan JSON schema", "touch web/"]
  stop_and_ask_if: "a profile is infeasible for a reason that isn't caps"
  budget: "about 2 hours of agent time"
```

If any field is vague, the agent sharpens it with the owner before they leave. A vague scope produces subpar work, which is exactly what this exists to avoid.

## Starting it

The owner, or the agent with the owner's yes, starts a background Claude Code session with the handoff file as the brief. That can be a terminal left running, a new desktop-app session, or a cloud session. It works on the stream's trail branch, never on `main`. It spends agent tokens, so the owner decides.

## Matching the owner's quality

Before writing anything, the stand-in reads:

1. The owner's last handoffs and recent commits in this stream, to match their conventions, naming, test style and level of care.
2. The relevant skills (`engineering`, `design`, and so on), plus the PS and product-doc sections the task touches.
3. "From other streams" findings that feed this stream.

While working, it follows the same checklists a human would: tests after every meaningful change, the engineering PR checklist, and design and anonymity rules.

Before handing back, it runs `entire review` on the branch and fixes what it can. If the result isn't something the owner would have committed themselves, it says so plainly instead of dressing it up.

## Hard limits

- Only `may_touch`. Other streams get findings, never edits.
- Never merge, never push to `main`, never approve its own trail.
- Never change agreed product principles, PS-derived constraints or another person's tasks.
- Stop at `stop_and_ask_if` or when the budget runs out. Leave the question as a trail finding and stop. Don't guess past it.

## Morning handback

The stand-in writes `ops/handoffs/YYYY-MM-DD-<owner>-stand-in.md` and covers:

- what got done, with commits
- what didn't, and why
- the open question, if any
- `entire review` results
- what it would do next

The owner's standup shows this first. The owner reviews the diff, then merges, fixes or throws it away. Their call, their quality bar.
