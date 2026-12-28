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
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache_2.0-blue" alt="License: Apache 2.0"></a>
</p>

<p align="center">
  <a href="#quick-start">Quick start</a> ·
  <a href="#why-plux">Why Plux</a> ·
  <a href="#see-it-work">Screens</a> ·
  <a href="#what-it-does">Features</a> ·
  <a href="#benchmarks">Benchmarks</a> ·
  <a href="#what-it-costs">Cost</a> ·
  <a href="#architecture">Architecture</a> ·
  <a href="#faq">FAQ</a> ·
  <a href="#team">Team</a>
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

## See it work

**"I have a hackathon this Saturday, can you move my plan around it?"**

| Plux proposes the change and waits | You approve, and the week moves |
| --- | --- |
| <img src="docs/img/app/replan-before.jpg" alt="Chat proposal to keep Saturday free, with Approve and Not now buttons"> | <img src="docs/img/app/replan-after.jpg" alt="The same week with Saturday kept free and its study moved to other days"> |

Saturday is kept free, its 1 h 8 min of study moves to Friday and Sunday, and the week still adds up to 8 hours. This is the live app with a real model and a synthetic student.

| | |
| --- | --- |
| <img src="docs/img/app/onboarding.jpg" alt="Onboarding chat filling in a student pass"><br>**Onboarding.** A short chat fills in your pass as you talk. | <img src="docs/img/app/today.jpg" alt="Today screen with one next step"><br>**Today.** One next step, sized to the time you have. |
| <img src="docs/img/app/degree.jpg" alt="Eight semesters with grades and the goal at the end"><br>**Plan, whole degree.** Each semester, the CPI it needs and how ready you are for the goal. | <img src="docs/img/app/every-card.jpg" alt="A drawer of skill cards sorted by state"><br>**Every card.** A card is proven by a check, never by saying so. |
| <img src="docs/img/app/arena.jpg" alt="Arena with a scoreboard and opponents"><br>**Arena.** Practice, customer interviews, vivas and pitches against a clock. | <img src="docs/img/app/talk.jpg" alt="Pitching aloud to two investor personas"><br>**Talk.** Pitch out loud to an angel and a seed fund. |
| <img src="docs/img/app/skill-card.jpg" alt="The Recursion card in five states"><br>**Skill cards.** The art gains colour as the proof builds. | <img src="docs/img/app/proof-calendar.jpg" alt="Calendar heatmap of proofs over 12 weeks"><br>**Proof calendar.** Every day you proved something, and what it was. |

<details>
<summary><b>A lesson on the Board</b></summary>

<img src="docs/img/app/board.jpg" alt="Board lesson asking where key 7 goes in a search tree">

The Board asks before it teaches. Get the first question right and it skips ahead.

</details>

<sub>Students shown are synthetic. Today, Talk, Skill cards, Proof calendar and Board show the app's built-in sample data; the rest come from the running backend.</sub>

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

## Architecture

One Compose stack, one PostgreSQL store, and one guarded exit to a language model.

```mermaid
flowchart TB
    subgraph CLIENT["CLIENT · Next.js, React, TypeScript"]
        direction LR
        ONB["Onboarding<br/>and adaptive check"]
        TODAY["Today<br/>and Plan"]
        PRACT["Arena<br/>and Board"]
        TALK["Talk<br/>speech to text in the browser"]
        YOU["Notebook<br/>and You"]
        CONSOLE["Admin view<br/>courses, turns, questions"]
    end

    PROXY["Next.js API proxy :3000"]

    subgraph API["API · FastAPI :8001"]
        direction TB
        subgraph CONV["Conversation"]
            direction LR
            GUARD["Safety guard"]
            LANES["Lane router"]
            CTX["Context builder<br/>and compaction"]
            AGENT["Agent loop<br/>typed tools"]
            VALID["Sentence validator<br/>and claim check"]
            LEDGER["Write ledger"]
        end
        subgraph LEARN["Learning and planning"]
            direction LR
            DIAG["Adaptive<br/>diagnostic"]
            GRADE["Server-side<br/>grading"]
            LOOP["Core loop<br/>IRT, proof rule, FSRS-7"]
            TRIG["Trigger<br/>switchboard"]
            CPSAT["Semester solver<br/>OR-Tools CP-SAT"]
            WEEK["Week planner<br/>and remediation"]
            VERIFY["Independent<br/>plan verifier"]
        end
        subgraph KNOW["Knowledge and memory"]
            direction LR
            RETR["Hybrid retrieval<br/>full text + vectors, RRF"]
            MEM["Long-term memory<br/>gate, recall, forget"]
            CHANGE["Course-change pipeline<br/>preview, apply, revert"]
        end
        subgraph OPS["Operations"]
            direction LR
            PROPOSE["Proposals<br/>dry run, approve, undo"]
            JOBS["Job queue<br/>and nightly calibration"]
            SIM["Simulator<br/>and time machine"]
            RESET["Seed and reset"]
        end
    end

    subgraph DOOR["MODEL DOOR · the only way out"]
        direction LR
        REG["Call registry"] --> REDACT["PII<br/>redaction"] --> CACHE["Cache and<br/>daily cap"] --> SLOTS["Concurrency<br/>slots"] --> BREAK["Circuit breaker<br/>and retries"] --> LITE["LiteLLM"]
    end

    subgraph STORE["POSTGRESQL 16 + PGVECTOR"]
        direction LR
        KG[("Knowledge graph<br/>and question bank")]
        VEC[("Vectors<br/>768 dimensions")]
        EVID[("Answer log<br/>and skill states")]
        PLANS[("Plan versions<br/>and change log")]
        CHAT[("Threads, turns<br/>and memory")]
        CALLS[("Model call log<br/>tokens, latency, cost")]
    end

    TTS["Voice service<br/>Supertonic on CPU"]
    PROVIDER(["Configured model provider"])
    TEMPLATE["Template fallback<br/>keeps the app working offline"]
    ADMINER["Adminer :8080"]

    CLIENT --> PROXY --> API
    CONV <--> LEARN
    CONV <--> KNOW
    LEARN <--> KNOW
    OPS --> LEARN
    CONV --> DOOR
    KNOW --> DOOR
    API <--> STORE
    API --> TTS
    DOOR --> CALLS
    LITE --> PROVIDER
    BREAK -. "model down or no key" .-> TEMPLATE
    ADMINER --> STORE

    classDef client fill:#1e3a5f,stroke:#7fb2e5,color:#ffffff
    classDef conv fill:#4a2c6b,stroke:#b794e0,color:#ffffff
    classDef learn fill:#1f5140,stroke:#7ed0ab,color:#ffffff
    classDef know fill:#5c4413,stroke:#e0b95c,color:#ffffff
    classDef ops fill:#3d4451,stroke:#a3adbf,color:#ffffff
    classDef door fill:#6b2430,stroke:#ec94a2,color:#ffffff
    classDef store fill:#17494f,stroke:#74cbd4,color:#ffffff
    class ONB,TODAY,PRACT,TALK,YOU,CONSOLE,PROXY client
    class GUARD,LANES,CTX,AGENT,VALID,LEDGER conv
    class DIAG,GRADE,LOOP,TRIG,CPSAT,WEEK,VERIFY learn
    class RETR,MEM,CHANGE know
    class PROPOSE,JOBS,SIM,RESET,ADMINER,TEMPLATE,TTS ops
    class REG,REDACT,CACHE,SLOTS,BREAK,LITE,PROVIDER door
    class KG,VEC,EVID,PLANS,CHAT,CALLS store
```

### How a skill gets proven

Only server-graded answers move this. Chatting or finishing a lesson doesn't.

```mermaid
stateDiagram-v2
    direction LR
    [*] --> Practising: first question
    Practising --> Confirm: score ready, 2 clean passes<br/>from 2 question families
    Confirm --> Proven: fresh question, right first try, no hint
    Proven --> Advanced: 2 hard questions unaided,<br/>1 of them timed
    Proven --> AtRisk: review answered wrong
    AtRisk --> Proven: fresh check right
    AtRisk --> Practising: fresh check wrong
    Confirm: Confirm pending
    Advanced: Advanced proven
    AtRisk: At risk
```

| Decision | Method | When it updates |
| --- | --- | --- |
| Which question next | 1PL item-response theory, starting from the student's ability on other skills | After every first try |
| How hard a question is | Authored level, then calibrated from real answers | Nightly |
| Whether a skill is proven | A Bayesian estimate of ability on the skill, using hints, retries and time, plus the confirm step above | After every answer |
| When to review | FSRS-7, aiming for 90% recall | After every answer once proven |

### How a plan changes

T1 to T4 rebuild the week and keep the semester plan. T5 to T7 solve the semesters again. A plan that fails verification is never saved.

```mermaid
flowchart LR
    subgraph IN["EVENTS"]
        direction TB
        E1["Diagnostic answer"]
        E2["Practice, project<br/>or exam result"]
        E3["Goal switch"]
        E4["Course rejected<br/>or hours changed"]
        E5["Admin edits<br/>a course fact"]
    end

    LOG[("Append-only<br/>evidence log")]
    STATE["Skill state<br/>ability, proof, review date"]

    subgraph WEEKLY["REBUILD THE WEEK"]
        direction TB
        T1["T1 Skill proven"]
        T2["T2 Struggle"]
        T3["T3 Completed, not proven"]
        T4["T4 Interest and<br/>evidence disagree"]
    end

    subgraph SEMESTER["SOLVE THE SEMESTERS"]
        direction TB
        T5["T5 Student override"]
        T6["T6 Goal switch"]
        T7["T7 Admin edit"]
    end

    MACRO["Semester planner<br/>CP-SAT, named rule groups"]
    MUS["Minimal conflict search<br/>and closest valid plan"]
    MICRO["Week planner<br/>reviews, repairs, lessons"]
    CHECK{"Independent<br/>verifier"}
    SAVE[("New plan version<br/>with its diff")]
    WHY["Explanation<br/>model wording, checked by code"]
    STOP["Rejected<br/>never saved"]

    E1 & E2 --> LOG --> STATE
    STATE --> WEEKLY --> MICRO
    E4 --> T5
    E3 --> T6
    E5 --> T7
    SEMESTER --> MACRO
    MACRO -- "impossible" --> MUS --> CHECK
    MACRO --> MICRO --> CHECK
    CHECK -- "valid" --> SAVE --> WHY
    CHECK -- "invalid" --> STOP

    classDef ev fill:#1e3a5f,stroke:#7fb2e5,color:#ffffff
    classDef st fill:#17494f,stroke:#74cbd4,color:#ffffff
    classDef tr fill:#5c4413,stroke:#e0b95c,color:#ffffff
    classDef so fill:#1f5140,stroke:#7ed0ab,color:#ffffff
    classDef bad fill:#6b2430,stroke:#ec94a2,color:#ffffff
    class E1,E2,E3,E4,E5 ev
    class LOG,STATE,SAVE,WHY st
    class T1,T2,T3,T4,T5,T6,T7 tr
    class MACRO,MUS,MICRO,CHECK so
    class STOP bad
```

### Who decides what

| The model | Code |
| --- | --- |
| Conversation, explanations, hints | Credits, prerequisites, offerings, eligibility, hours |
| Turning free text into schema fields | Checking those fields, or asking a clarifying question |
| Writing questions offline | Checking questions, grading answers |
| Summaries and memory suggestions | Mastery, proof, planning, what memory may keep |

More detail: [LLM or deterministic, feature by feature](docs/LLM_VS_DETERMINISTIC.md).

<details>
<summary><b>One conversation turn, step by step</b></summary>

The model picks tools and words the reply. Code picks the lane, runs every tool, checks every sentence and decides what is saved.

```mermaid
sequenceDiagram
    autonumber
    actor S as Student
    participant W as Web
    participant G as Guard and lanes
    participant C as Context builder
    participant A as Agent loop
    participant D as Model door
    participant T as Tools
    participant V as Validator
    participant L as Ledger
    participant P as PostgreSQL

    S->>W: Message, by text or voice
    W->>G: POST /api/plux/turn
    alt Abuse, distress or "are you human?"
        G-->>S: Fixed reply, no model call
    else Normal turn
        G->>C: Lane chosen by code
        C->>P: Plan, page, memory, recent turns
        P-->>C: Student state
        C->>A: Prompt cut to the token budget
        loop At most 4 rounds, 20 s deadline
            A->>D: Registered call type
            D->>D: Redact, check cap, take a slot
            D-->>A: Tool calls or reply
            A->>T: Checked arguments
            T->>P: Read data
            T->>L: Stage any write
            T-->>A: Result, treated as data
        end
        A->>V: Reply, sentence by sentence
        V->>V: Check claims, citations and leaks
        V-->>S: Streamed over SSE
        L->>P: Commit staged writes
    end
    Note over A,L: If the model fails, staged writes are dropped and code writes the reply
```

</details>

<details>
<summary><b>How the course graph and question bank are built</b></summary>

This runs offline. Students never wait on it.

```mermaid
flowchart LR
    subgraph SRC["SOURCES"]
        direction TB
        S1["Course catalogue<br/>and academic rules"]
        S2["Notes, papers<br/>and tutorials"]
        S3["Open resources"]
    end

    subgraph BUILD["GRAPH BUILD"]
        direction TB
        B1["Clean, OCR<br/>and chunk"]
        B2["Build topic trees<br/>and tag skills"]
        B3["Link prerequisites<br/>and goals"]
        B4["Reject cycles and<br/>broken links"]
        B1 --> B2 --> B3 --> B4
    end

    subgraph QGEN["QUESTION FACTORY"]
        direction TB
        Q1["Context pack"]
        Q2["Generate"]
        Q3["Code checks<br/>key, leak, numeric,<br/>licence, duplicate"]
        Q4["Blind solver<br/>and checklist judge"]
        Q5["Code counts votes"]
        Q1 --> Q2 --> Q3 --> Q4 --> Q5
        Q3 -. "one targeted repair" .-> Q2
    end

    GRAPH[("Course → Topic → Skill<br/>typed edges")]
    EMB["Embed notes,<br/>parts and skills"]
    BANK[("Question bank")]
    SEED["Seed files<br/>JSON + vectors"]
    PG[("PostgreSQL<br/>loaded at first start")]

    S1 --> B2
    S2 & S3 --> B1
    B4 --> GRAPH
    GRAPH --> EMB --> SEED
    GRAPH --> Q1
    GRAPH --> SEED
    Q5 -- "verified" --> BANK --> SEED --> PG

    classDef src fill:#1e3a5f,stroke:#7fb2e5,color:#ffffff
    classDef build fill:#5c4413,stroke:#e0b95c,color:#ffffff
    classDef q fill:#4a2c6b,stroke:#b794e0,color:#ffffff
    classDef out fill:#17494f,stroke:#74cbd4,color:#ffffff
    class S1,S2,S3 src
    class B1,B2,B3,B4 build
    class Q1,Q2,Q3,Q4,Q5 q
    class GRAPH,EMB,BANK,SEED,PG out
```

The seed data holds 592 courses, 4,577 skills, 17,734 questions, 17,184 resources and 7,198 notes, joined by 88,496 edges across seven graphs.

</details>

<details>
<summary><b>What happens when something fails</b></summary>

| Failure | What happens |
| --- | --- |
| No model key | No call is sent. Replies use template wording, and plans and grading work as usual. |
| Rate limit or timeout | Up to 2 retries inside the turn's 20 s deadline, then a reply written by code |
| Provider down | After 5 failures in 60 s, calls stop for 30 s and one probe tests the provider |
| Slow embedding | After 2.5 s, search falls back to word match |
| Model invents a prerequisite | The claim check drops the sentence if the graph has no such link |
| Turn fails halfway | Staged writes are dropped, so nothing is half-saved |

</details>

<details>
<summary><b>Subsystems and where their code lives</b></summary>

| Subsystem | What it does | Code |
| --- | --- | --- |
| Agent | Guard, lanes, typed tools, staged writes, sentence-level validation | [`prototype/api/plux`](prototype/api/plux) |
| Model door | Call registry, redaction, cache, caps, concurrency slots, circuit breaker | [`prototype/api/modeldoor`](prototype/api/modeldoor) |
| Learning engine | Question choice, proof, reviews and nightly calibration | [`experiments/core_loop_final`](experiments/core_loop_final) |
| Planning engine | Triggers, CP-SAT semester planner, week planner, verifier | [`experiments/prototype_1_3`](experiments/prototype_1_3) |
| Retrieval | Graph lookup, full-text and vector search fused by reciprocal rank | [`kb/src/kb`](kb/src/kb) |
| Memory | Gated writes, hybrid recall, and a forget that covers every store | [`memory_store.py`](prototype/api/memory_store.py), [`forget.py`](prototype/api/forget.py) |
| Course changes | Preview, apply, revert and replay catalogue edits, then re-plan affected students | [`course_changes.py`](prototype/api/course_changes.py) |
| Cost and speed | Per-request timing and per-call cost, served at `/api/admin/cost` | [`perf.py`](prototype/api/perf.py) |
| Question factory | Generation, code checks, blind solving and judging | [`app/qgen`](app/qgen) |
| Evaluation | Scripted suites, synthetic students, simulator and time machine | [`evals`](evals), [`timemachine.py`](prototype/api/timemachine.py) |

</details>

## Test and evaluate

```sh
python evals/tool_rounds/cost_report.py     # cost and latency tables, no model calls
python -m evals.claims --check              # claim check on 580 sentences, no model calls
python -m evals --quick                     # quick suites; needs the db service
pytest prototype/api/tests                  # API tests; needs the db service
```

[`evals/README.md`](evals/README.md) lists every suite. For running parts of the app outside Docker, see section 5 of [`prototype/README.md`](prototype/README.md).

<details>
<summary><b>Repository guide</b></summary>

| Path | What it holds |
| --- | --- |
| [`frontend/`](frontend) | The web app (Next.js) that Compose serves |
| [`prototype/`](prototype) | `api/` (FastAPI), `tts/` (voice service), the Compose file, and `web/`, the earlier interface |
| [`app/`](app) | Course planner, plan validator, free-text parsing, question generation |
| [`experiments/`](experiments) | The live learning and planning engines, plus earlier prototypes |
| [`kg/`](kg), [`kb/`](kb), [`pipeline/`](pipeline) | Course graph, search over notes, and the scripts that build them |
| [`bank/`](bank) | Question generators and their output |
| [`seed_data/`](seed_data) | Graph and vectors loaded at first start |
| [`evals/`](evals) | Evaluation suites and synthetic students |
| [`docs/`](docs) | Product definition, architecture, decisions, benchmarks |
| [`report/`](report) | End-term report |

</details>

## How it was built

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/charts/activity-dark.svg">
  <img src="docs/img/charts/activity-light.svg" alt="Heatmap of 3,212 commits by day and hour from 7 November to 6 December 2026" width="100%">
</picture>

The dates come from the commit history.

| Date (2026) | What happened |
| --- | --- |
| 7 Nov | First commit |
| 11 Nov | First constraint-solver planner that gives the same plan for the same input |
| 15 Nov | Prototype 1: the planner, API and web app start together with `docker compose up` |
| 17 Nov | Prototype 1.1: time machine, cost and speed reporting, first live cost and prompt-injection checks |
| 2 Dec | The conversation agent, with typed tools and staged writes |
| 3 Dec | Live run of 88 chat turns, the source of the cost figures above |
| 5 Dec | The core learning loop becomes the live engine |
| 6 Dec | Final engine (IRT, Bayesian proof rule, FSRS-7) and question bank v62. Tagged [`final-2026-12-06`](../../tree/final-2026-12-06) |
| 29 Dec | This README, the benchmarks page and the cost report script. No product code changed |

## What's next

These come from the gaps in the [benchmarks](docs/BENCHMARKS.md#what-missed-its-bar), roughly in order of how much they matter:

- [ ] Pilot with real students over a full term
- [ ] Lower the false-proof rate, then re-run the simulator on the exact rule that ships
- [ ] Get search past its bar of 72 of 86 questions
- [ ] Accept correct open answers in unexpected words
- [ ] Measure time to the first word, and behaviour with many students at once

## Limits

- All student profiles are synthetic. Plux hasn't been measured with real students over a term.
- The false-proof rate comes from a simulator the team wrote. On real course data, whether a skill was truly known can only be judged from the student's later answers.
- Open answers are graded by code against known phrasings, so a correct answer in unusual words can score too low.
- Cost and chat speed come from 88 scripted turns on one model at one effort level.

## FAQ

<details>
<summary><b>Does it work without an API key?</b></summary>

Yes. Plans, practice, grading and reviews all run in code. Replies use template wording, and search falls back to word match.

</details>

<details>
<summary><b>Can I use another model or a local one?</b></summary>

Any provider LiteLLM supports can be set in `prototype/.env`. Plux was tuned and tested on `gpt-5.6-terra` only, so expect to re-check quality on anything else. If you change the embedding model, the shipped vectors no longer match and need rebuilding.

</details>

<details>
<summary><b>Where does student data go?</b></summary>

It stays in the PostgreSQL database on your machine. The only outside call is to the model provider you configure, and personal details are redacted before a message is sent.

</details>

<details>
<summary><b>Why not let the model make the plan?</b></summary>

A plan has to satisfy hard rules, and it has to come out the same every time. A solver can guarantee the first and be made to do the second, and it can also prove when no valid plan exists. [LLM or deterministic](docs/LLM_VS_DETERMINISTIC.md) goes through this choice feature by feature.

</details>

<details>
<summary><b>Are these real students?</b></summary>

No. Every profile in the repository is synthetic.

</details>

## Contributing

Bug reports and ideas are welcome from anyone with access. [CONTRIBUTING.md](CONTRIBUTING.md) covers setup, checks and what makes a change easy to review.

## Team

Six students built Plux in 30 days.

| Name | Role | Worked on | |
| --- | --- | --- | --- |
| **Chaitanya Jha** | Product lead | Product, design and the interface | [LinkedIn](https://www.linkedin.com/in/jha-chaitanya/) |
| **Vinay Khedkar** | Tech lead | Architecture and the conversational tutor | [LinkedIn](https://www.linkedin.com/in/vinay-khedkar/) |
| **Aditya Kuranjekar** | Technical PM | Evaluations and knowledge-base quality | [LinkedIn](https://www.linkedin.com/in/aditya-kuranjekar-ba572130b/) |
| **Krish Goyal** | Engineer | Knowledge graph and retrieval | [LinkedIn](https://www.linkedin.com/in/krish-goyal-6a5362315/) |
| **Sarvesh Malpani** | Engineer | Learning algorithms: planner, mastery and personalisation | [LinkedIn](https://www.linkedin.com/in/sarvesh-malpani/) |
| **Nihar Ranjan Das** | Engineer | Sources and course catalogue, then runtime and platform | [LinkedIn](https://www.linkedin.com/in/nihar-ranjan-das-72b331341/) |

## Acknowledgements

Plux was built for Adobe's problem statement at Inter IIT Tech Meet 15.0, *Personalised Learning Buddy for Students*. It relies on [OR-Tools](https://github.com/google/or-tools), [FSRS](https://github.com/open-spaced-repetition/free-spaced-repetition-scheduler), [LiteLLM](https://github.com/BerriAI/litellm), [pgvector](https://github.com/pgvector/pgvector), [FastAPI](https://github.com/fastapi/fastapi) and [Next.js](https://github.com/vercel/next.js), and on the [DBE-KT22](https://arxiv.org/abs/2208.12651) dataset for its real-student benchmarks.

## License

The team's own code and documentation are open under the [Apache License 2.0](LICENSE): use it, change it and build on it, commercially too, as long as you keep the notices.

**The course and question data is not covered.** It comes from many sources with their own terms, several of them non-commercial, and some course notes have no open licence at all. [NOTICE](NOTICE) lists what is excluded.
