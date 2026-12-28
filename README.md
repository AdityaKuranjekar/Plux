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
