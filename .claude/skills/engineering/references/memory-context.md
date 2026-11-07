# Memory, context and evidence

General rules for student memory and per-call context. Background and sources: `docs/reading/agent-memory.md`.

## Three kinds of memory

| Type | Holds | Reaches the model |
| --- | --- | --- |
| Working | This call's prompt | Compiled per call from the three below |
| Procedural (how to act) | Global rules and a short per-student playbook ("show the visual before the code") | Always applied, never retrieved: global rules in the system prompt, the playbook as a small pinned block |
| Semantic (what is true) | Course facts, student facts, mastery | Filtered retrieval; key facts pinned; mastery computed in code and read through a tool |
| Episodic (what happened) | Attempts, session summaries, decisions with reasons | Retrieved by relevance and recency, then summarised |

Only content and episodes belong in RAG. A procedural rule that misses retrieval silently stops being followed, and mastery is computed, not retrieved. Turning episodes into facts and playbook lines between sessions is what "never has to repeat themselves" means.

## Memory rules

- Memory lives outside the prompt as rows the student can read and edit. Each prompt part has a hard token budget; low-value items are dropped, not appended.
- Nothing is overwritten silently. A changed fact supersedes the old one with a time and reason, and summaries keep IDs, timestamps and source pointers.
- A student's correction removes the wrong claim from every store that holds it.
- One linear agent with full traces. A sub-agent gets the full relevant history or isn't used.
- Plain LiteLLM calls and Postgres before any memory framework.
- A between-session writer is untrusted: it drafts changes but can't change goals or constraints without the student's approval.

## Context per call

- The full catalogue never enters a prompt. Load what the current view or task needs; fetch the rest on demand.
- **Stable prefix, append-only events:** keep the system prompt and pinned facts byte-stable with timestamps at the end, so prompt caching keeps long histories cheap.
- **Summarise every few turns.**
- **Budget every call type** (a chat turn, generation, grading, a between-session review) and report tokens per call. Off-the-critical-path calls can be larger.
- **Shared and personal tiers:** misconceptions and course facts can be shared; mastery, goals and history stay personal.
- Profiles work best with progressive disclosure: a short header any agent can index, with detail below, fetched when needed.

## Weighing evidence

Adobe asks that each fact's source is recorded and weighed (PS 2.2). General principles from the assessment literature:

- Self-declared skill only nudges the prior. It never counts as an observation, and the UI shows it as untested.
- Timed or unaided work is strong evidence; practice with hints is weaker, and the more hints, the weaker.
- "I don't know" counts as incorrect, with no guessing allowance.
- Confidence isn't skill evidence. It can set feedback depth and measure calibration.
- Answers after racing through hints shouldn't count (gaming).
- A delayed, unaided check on the same skill is stronger than in-session success.
- An open answer whose two gradings disagree is weak evidence until a person reviews it.
- Keep items small (one fact or one step each), so each can be scheduled, graded and weighed alone. Old evidence decays without retrieval.
