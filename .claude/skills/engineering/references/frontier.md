# Frontier: how agents stay at the edge

Agents write most of Funda's code for teammates. In the hard areas (personalisation, adaptation, mastery, memory, planning, the tutor), the median approach from 2023 is easy to produce and it loses. This file is how an agent prepares, so its work matches the current state of the art and not just its training data.

## The frontier check (before any work in a hard area)

Run it before writing the 5-line plan. It takes about 10 minutes.

1. **Read what we already know.** The relevant reading list (table below), plus `entire brain recall "<area>"` for what the team already tried or decided.
2. **Look for anything newer.** Search the web for work from the last 12 months on the area: papers, engineering posts, library releases, model capabilities. Your training data is stale by definition, so assume there's something newer and go and find it.
3. **Name three approaches:** the median one, the current best one, and one bleeding-edge option. For each, give a source, what it costs us on CPU and in under 5 GB, and whether it fits the PS constraints (LiteLLM only, no other outbound calls).
4. **Recommend one, and say why** in the plan. If it's not the median one, say what evidence would make us fall back.
5. **Leave the map better.** Add each new source you relied on to the reading list with its date and one line on why it matters. Post a finding on the trail of any stream it helps.

## Hard areas and where to start

| Area | Starting point in our lists | What "current" means to check |
| --- | --- | --- |
| Personalisation and planning | engineering reading list (CP-SAT, LiteLLM) | LLM proposes, code validates and repairs; constraint solvers for hard rules; preference learning from edits |
| Adaptive diagnostic and mastery | `docs/reading/learning-science.md` | BKT vs newer knowledge-tracing models (attention-based KT, IRT-based adaptive testing); calibration on few items; CPU cost |
| Learner memory and context | `docs/reading/agent-memory.md` | Agent memory systems (memory blocks, temporal knowledge graphs, evidence ledgers); context engineering; what to forget |
| Tutor agent | `docs/reading/learning-science.md` and `docs/reading/engineering.md` | Pedagogy-tuned models and tutoring studies; hint ladders; answer-leak prevention; tool use and MCP-style tool design |
| Generative and adaptive UI | `design` reading list | Generative UI patterns, streamed UI components, agent-native interfaces |
| Evals | `docs/reading/engineering.md` (Husain, Shankar, Yan) | Error analysis first, LLM-as-judge validated against humans, eval-first ratchet (`references/evals.md`) |

## The framework: how to research a hard area

Personalisation and adaptation are mostly deterministic systems with an LLM at the edges, the way large recommenders work. Research them in this order, and don't skip a rung.

1. **Name the decision.** What gets decided, for whom, and how often. For example: "which next activity for this student, now", or "is this skill mastered".
2. **Deterministic core first.** Climb a baseline ladder, and only go up a rung when the eval shows the lower one fails:
   - rules
   - a classic algorithm (BKT or IRT for mastery, a scoring function for ranking, CP-SAT for plans)
   - a learned model
   - LLM-assisted

   The LLM explains, proposes and handles open text. It never computes what code can check.
3. **Log before you model.** Define the event schema first: anonymous id, event, time, context, outcome. Make logs replayable offline, because every later rung is trained and judged on them.
4. **Personalisation is a pipeline.** Shape it like multi-stage recommenders (Instagram Explore, YouTube):
   1. candidate generation
   2. hard filters (prerequisites, already mastered, credit caps)
   3. scoring (goal relevance, expected learning gain, due for review, difficulty fit)
   4. re-ranking (spacing, variety, a little exploration)
   5. a "why" for each pick
5. **Adaptation is a loop.** Update learner state after every event, with uncertainty. Explore (bandit-style) only where the model is unsure.
6. **Evaluate offline, then live.**
   - Replay on logged and synthetic profiles.
   - Measure validity (100% of plans valid), calibration (Brier score or ECE on mastery), ranking quality (hit rate or NDCG against what helped), and stability (same input, same output: fixed seeds, temperature 0).
   - Then run a small live test against the control group (product skill `references/research.md`, "Testing cadence").
7. **Explain and let the student steer.** Trace every decision to its inputs. Let the student override, and log the override as a signal.

Starting sources for the deterministic side (all checked to load):
- [Eugene Yan, System design for recommendations and search](https://eugeneyan.com/writing/system-design-for-discovery/)
- [Meta AI, Instagram Explore recommender system](https://ai.meta.com/blog/powered-by-ai-instagrams-explore-recommender-system/)
- [Covington et al., Deep Neural Networks for YouTube Recommendations](https://research.google/pubs/deep-neural-networks-for-youtube-recommendations/)
- [Piech et al., Deep Knowledge Tracing (2015)](https://arxiv.org/abs/1506.05908), to compare against BKT
- [Kohavi et al., Trustworthy Online Controlled Experiments](https://experimentguide.com/)
- [Lattimore and Szepesvári, Bandit Algorithms (book PDF)](https://tor-lattimore.com/downloads/book/book.pdf)

## Rules

- Never present training-data knowledge as current without a dated source.
- Bleeding edge is welcome only if it runs on CPU in under 5 GB and passes the eval. Otherwise, keep it as a "future" note.
- Share what you learn. A frontier find that stays in one session is wasted.
