---
name: engineering
description: How our code gets built. Load before writing, reviewing or planning any code; choosing a library; adding an LLM call, prompt, tool or eval; touching Docker, seed data, the admin page, retrieval, student memory or any learning logic; or debugging.
---

# engineering: a system that runs, checks itself and survives judges

If `docker compose up` fails, nothing else gets seen. Engineers here are co-owners: push back on a vague idea with a fix, ask for the design states you need (empty, loading, error, partial), and build the foundation so the next five features are cheap. Prefer boring tech; every dependency justifies itself against the CPU-only, 5 GB limit (PS section 6). Before hard work on personalisation, adaptation, mastery, memory, planning or a tutor, run the frontier check in `references/frontier.md`.

## Before code: the 5-line plan

For anything over about 30 minutes, write it and get a yes from the owner:
1. **Goal:** what it's for, and who agreed to it.
2. **Who decides:** which parts are code and which are LLM. If the LLM is about to compute something checkable (a count, an eligibility rule, a score, a schedule, a grade with a key), stop and do it in code.
3. **Files** you'll touch.
4. **The check:** the test or eval case that fails now and will pass when you're done.
5. **Rubric line** it moves (`docs/PS.md` section 7).

## The checks

These belong in `make check` and CI as they get built. Until then, check each by hand on every PR.

- **The gate** (`docs/PS.md` sections 5 and 6; gotchas in `docs/ps-checklist.md`): every LLM and embedding call goes through LiteLLM with config only from env vars (`LLM_MODEL`, `LLM_API_KEY`, `LLM_API_BASE`, and `EMBEDDING_MODEL` if used); no model names in code; no outbound call except the provider; CPU-only linux/amd64 images under 5 GB; no secrets in Git or the image; seed data with a working reset; admin edits take effect; every licence allows commercial use.
- **Supply chain and egress:** LiteLLM pinned by hash to an advisory-safe version, `LITELLM_LOCAL_MODEL_COST_MAP=True`, `HF_HUB_OFFLINE=1` and `TRANSFORMERS_OFFLINE=1` in every image, lockfiles with hashes, `pip-audit` and `npm audit`, base images by digest, and a CI egress test.
- **Every model call is wrapped:** a declared call type, prompt version, schema, timeout and priority; retries that honour `Retry-After`; a circuit breaker; a cached or rule-based fallback. Structured output is validated, then repaired or replaced, never re-prompted until it happens to pass.
- **Model proposes, code checks:** anything with a right answer is computed or verified in code, and every reply is checked against the data before it shows (IDs exist, numbers match a tool result).
- **Same input, same output:** temperature 0 where the answer should be stable, seeded randomness, responses cached by prompt version, model and input hash.
- **Untrusted text is data:** label it, guard-score it, redact PII before any provider call, and never let one call mix untrusted input, private memory and an outward tool. The real gate is the tool permission check in code.
- **Small local models are production-grade** if we use them: pinned and hashed, inside the compute budget, each with its own eval.
- **Generate ahead, verify, cache:** whatever can be generated before a student sees it passes a verifier first; only truly live questions run live.
- **Works without the model:** core flows keep working when the provider is down, every action is acknowledged within about 400 ms, and each new dependency gets a planned degraded mode.
- **Seed data** cites sources by title, section, date and hash, with no institute name (`docs/anonymity.md`).

## Reviewing learning and memory logic

Ask these on any change to assessment, practice, mastery, tutoring or student memory:
- What evidence does it write, at what weight? Could the LLM end up computing mastery?
- Can the student get the answer without thinking?
- How would a judge see that the student learned, and not just clicked?
- Which memory store does it write, and can the student see, edit and delete it?
- Does it ask for something we already know, or write a fact about the student without their say?
- What does it cost in tokens per call, and does it break the stable prompt prefix?

Turn each answer into a test where you can. A rule a test covers doesn't need repeating anywhere else. Memory, context and how to weigh evidence: `references/memory-context.md`. Safety and privacy: `references/safety-privacy.md`. Background: `docs/reading/learning-science.md`, `docs/reading/agent-memory.md`.

## Evals

Write the eval before the feature, then climb: `references/evals.md` (families, bars, the ratchet, hill climbs and `fresh-eyes` taste reviews).
- Read 20 to 30 real outputs first, and build cases for the failures you see.
- Code checks before LLM judges. A judge is trusted only after it agrees with 20 or more human labels.
- Simulated students test the machinery, never learning. Learning claims need real students and a no-AI post-test.
- Keep a prompt-injection set that grows: strings in pages, uploads, images and notes.

## Working with coding agents

- Small steps, each verified by running the check. One branch or worktree per piece of work.
- When an agent makes the same mistake twice, add a check (a test, a lint rule, a hook). Add prose only when no check can catch it.
- Review your own diff before anyone else does. Explain every line you'd defend in a judge Q&A.
- Before editing a shared file, `entire brain inspect impact <file> --json`. Work longer than a day gets an Entire trail (`team-ops` references, Entire playbook).
- `entire review` runs agents and costs tokens; use it before merging code, not for docs.

## Escalate

Architecture, stack, data model, provider and evals: **the tech lead**. Anything that changes what the student sees: also **the product lead**.
