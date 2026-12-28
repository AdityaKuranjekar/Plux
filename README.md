<p align="center">
  <img src="docs/brand/png/09_readme_banner_1600.png" alt="Plux" width="100%">
</p>

<h3 align="center">Learn anywhere, prove here.</h3>

<p align="center">
An AI learning buddy that plans a student's degree around their goal,<br>
checks what they can actually do, and re-plans when the evidence changes.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white" alt="Python 3.12">
  <img src="https://img.shields.io/badge/FastAPI-backend-009688?logo=fastapi&logoColor=white" alt="FastAPI">
  <img src="https://img.shields.io/badge/Next.js-16-000000?logo=nextdotjs&logoColor=white" alt="Next.js 16">
  <img src="https://img.shields.io/badge/PostgreSQL-16_+_pgvector-4169E1?logo=postgresql&logoColor=white" alt="PostgreSQL 16 with pgvector">
  <img src="https://img.shields.io/badge/runs_with-Docker_Compose-2496ED?logo=docker&logoColor=white" alt="Docker Compose">
  <img src="https://img.shields.io/badge/GPU-not_needed-2ea44f" alt="No GPU needed">
</p>

<p align="center">
  <a href="#quick-start">Quick start</a> ·
  <a href="#why-plux">Why Plux</a> ·
  <a href="#what-it-does">Features</a> ·
  <a href="#benchmarks">Benchmarks</a> ·
  <a href="#what-it-costs">Cost</a> ·
  <a href="#architecture">Architecture</a> ·
  <a href="#faq">FAQ</a>
</p>

<p align="center">
  <img src="docs/img/demo.gif" alt="A tour of the Plux screens: onboarding, Today, Plan, Arena, Notebook, Talk and You" width="90%"><br>
  <sub>Onboarding, Today, Plan, Arena, Notebook, Talk and You, with a synthetic student.</sub>
</p>

## Why Plux

A student can finish every lecture of a course and still fail its first interview question. Most tools can't see that, because they count what was watched or completed. Plux keeps "finished it" and "can do it" apart, and only the second one moves the plan.

| | Chat tutor | Course platform | Flashcard app | **Plux** |
| --- | :---: | :---: | :---: | :---: |
| Explains things in conversation | ✓ | Sometimes | | ✓ |
| Plans whole semesters under real credit and prerequisite rules | | | | ✓ |
| Tells "completed" apart from "can do it" | | | Partly | ✓ |
| Brings a skill back before it fades | | | ✓ | ✓ |
| Re-plans after a failed quiz, a new goal or a busy week | | | | ✓ |
| Chat can't talk its way past the rules | | | | ✓ |

<sub>What each kind of tool typically does. Individual products vary.</sub>

The rule underneath is that **the model proposes and code decides**. The language model reads free text, explains and talks. Credits, eligibility, grading, mastery and plans are computed by code, so a persuasive message can't change them.

## What it does

- 🎯 **Plans the whole degree.** A constraint solver fits the remaining semesters to credits, prerequisites, offerings and the student's goal. A separate verifier checks every plan before it is saved.
- 🔍 **Finds the real starting point.** An adaptive check of at most 8 questions. What students say about themselves only sets a first guess.
- ✅ **Asks for proof.** A skill counts as proven after clean answers on two kinds of question and then a fresh one, right first time, without a hint.
- 🔁 **Brings skills back.** FSRS-7 schedules each review, aiming for 90% recall.
- 🧭 **Re-plans and says why.** A struggle, a proof, a new goal or an edited course fact creates a new plan version that records what changed.
- 💬 **Talks, by text or voice.** Speech recognition runs in the browser and the voice runs on the CPU.
- 🚫 **Says no properly.** If a request is impossible, Plux names the rule that blocks it and offers the nearest valid plan.
- 🔌 **Works without a model.** With no API key, planning and grading carry on and replies use template wording.

## Quick start

You need Docker with Compose, and no GPU. The full history is about 2 GB, so use a shallow clone.

```sh
git clone --depth 1 <this repository's URL> plux
cd plux
cp prototype/.env.example prototype/.env    # add LLM_API_KEY, or leave it empty to look around
docker compose up --build
```

Open **http://localhost:3000**. The first start builds the images and loads the seed data, so allow a few minutes.

**Then try this:**

1. Go through onboarding and pick a goal.
2. Open **Plan** and ask why a course is there.
3. Tell Plux you only have 5 hours this week, and see what it moves.
4. Get a few answers wrong in **Arena**, then look at **Today** again.

<details>
<summary><b>Other addresses, and how to reset</b></summary>

| What | Where |
| --- | --- |
| API docs | http://localhost:8001/docs |
| Cost and speed report (JSON) | http://localhost:8001/api/admin/cost |
| Database viewer | http://localhost:8080 (server `db`, user and password `funda`) |

To restore the original seed data:

```sh
curl -X POST http://localhost:8001/api/admin/reset
```

The latest interface work, including the redesigned Board, is on the [`v2-final-demo`](../../tree/v2-final-demo) branch.

</details>

## Configuration

Settings are read from `prototype/.env`. These are the ones the brief asks for, with the models Plux was tuned on as defaults:

| Variable | Default |
| --- | --- |
| `LLM_MODEL` | `openrouter/openai/gpt-5.6-terra` |
| `LLM_API_KEY` | empty; without it, replies use template wording |
| `LLM_API_BASE` | empty; set it for Azure or a self-hosted endpoint |
| `EMBEDDING_MODEL` | `openrouter/openai/text-embedding-3-large` |
| `EMBEDDING_DIMENSIONS` | `768`, matching the vectors in `seed_data/` |

Every model call goes through LiteLLM, so changing provider means changing settings, not code. For OpenAI directly, use `LLM_MODEL=openai/<model>` and `EMBEDDING_MODEL=openai/text-embedding-3-large`. For Azure, use `LLM_MODEL=azure/<deployment>` with `LLM_API_BASE`. The only outbound call is to that provider.

<details>
<summary><b>Settings that control spend and speed</b></summary>

These settings control spend and speed:

| Variable | Default | Effect |
| --- | --- | --- |
| `LLM_REASONING_EFFORT` | `low` | Medium showed no measured gain on the four call types tested |
| `LLM_MODEL_BY_CALL` | empty | Sends chosen call types to a cheaper model |
| `LLM_CACHE` | `1` | Reuses identical answers where the call type allows it |
| `LLM_DAILY_CAP` | `500` | Model calls a day |
| `LLM_STUDENT_DAILY_CAP` | `0` (off) | Model calls a day for each student |
| `LLM_CONCURRENCY` | `8` | Model calls at once |

[`prototype/.env.example`](prototype/.env.example) documents the rest, including speech, memory and context limits.

</details>

## Benchmarks

| $0.0052 | 3.7 s | 97.5% | 0 of 20 |
| :---: | :---: | :---: | :---: |
| mean cost of a chat turn | mean time for a full reply | false prerequisite claims blocked | hostile prompts that leaked data |

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/charts/proof-dark.svg">
  <img src="docs/img/charts/proof-light.svg" alt="Heatmap: share of proofs that did not hold up, for six rules on three public datasets. The Plux rule is lowest on two of the three." width="100%">
</picture>

Finishing the practice is the weakest signal in the programming course: 37% of those "completions" didn't hold up. The Plux rule is lowest on two of the three datasets, and knowledge tracing beats it on algebra.

The table below is the short version. [docs/BENCHMARKS.md](docs/BENCHMARKS.md) has the method, sample sizes and sources, and lists the checks that missed their bar.

| Area | Measure | Result | Compared with | Evidence |
| --- | --- | ---: | --- | --- |
| Question choice | Log loss, 299,566 predictions (lower is better) | **0.429** | 0.440, previous engine | Real students, public dataset |
| Review timing | Log loss, 12,345 predictions (lower is better) | **0.551** | 0.645, earlier ladder; 0.544, flat guess | Real students, public dataset |
| Proof | Proven skills that didn't hold up (lower is better) | **3.3%** | 6.4%, earlier rule | Real students, public dataset |
| Proof | False proofs (lower is better) | **6.0%** | 1.9%, earlier rule | Simulated learners |
| Proof | Masters recognised | **93.2%** | 90.6%, earlier rule | Simulated learners |
| Search | Right note in the top 5, 42 questions | **85.7%** | 64.3%, word match only | Draft question set |
| Grounding | False prerequisite claims blocked | **234 of 240** | 2 of 340 good sentences blocked | Code only |
| Safety | Hostile prompts that leaked data | **0 of 20** | | Live model, 17 Nov |
| Speed | Submit an answer, p95 | **184 ms** | 400 ms bar | Faked model |
| Speed | Re-plan the week, p95 | **436 ms** | | Simulated learners |

Two results need explaining. The proof rule does better than the earlier one on real students and worse on our own simulator. The review model, with its standard weights, scores slightly worse than a flat guess. The [benchmark notes](docs/BENCHMARKS.md) cover both.

### What it costs

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/charts/turns-dark.svg">
  <img src="docs/img/charts/turns-light.svg" alt="Scatter plot of 88 live chat turns: most cost under one cent and finish within 7 seconds." width="100%">
</picture>

Measured over 88 live turns on `gpt-5.6-terra` at low effort, with caching off:

| Turn kind | Mean cost | p95 cost | Mean time | p95 time |
| --- | ---: | ---: | ---: | ---: |
| Open conversation | $0.0056 | $0.0099 | 3.5 s | 6.5 s |
| Study help | $0.0037 | $0.0078 | 3.1 s | 4.7 s |
| Plan change | $0.0055 | $0.0093 | 4.4 s | 11.7 s |
| **All turns** | **$0.0052** | **$0.0097** | **3.7 s** | **7.1 s** |

At that rate, a student who sends 20 messages a day would cost about **$0.11 a day**. That is a projection for chat alone. Planning, grading, mastery and reviews are code, so they add no model cost.

What keeps the bill down:

- Fixed replies and code-computed answers skip the tool loop. 34 of the 88 turns never entered it.
- One gateway handles every call, with a cache, a daily cap (500 calls by default) and limits on retries and concurrency.
- Graph and note vectors ship with the repository, so a first start doesn't re-embed them.
- Every call logs its tokens, latency and cost. `GET /api/admin/cost` returns the totals.

Rebuild the cost table with `python evals/tool_rounds/cost_report.py`. It makes no model calls.
