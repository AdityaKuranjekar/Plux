# Architecture

How Plux is put together. For a short version, see [How it works](../README.md#how-it-works) in the README.

## System map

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

## How a skill gets proven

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

## How a plan changes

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

## Who decides what

| The model | Code |
| --- | --- |
| Conversation, explanations, hints | Credits, prerequisites, offerings, eligibility, hours |
| Turning free text into schema fields | Checking those fields, or asking a clarifying question |
| Writing questions offline | Checking questions, grading answers |
| Summaries and memory suggestions | Mastery, proof, planning, what memory may keep |

More detail: [LLM or deterministic, feature by feature](LLM_VS_DETERMINISTIC.md).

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
| Agent | Guard, lanes, typed tools, staged writes, sentence-level validation | [`prototype/api/plux`](../prototype/api/plux) |
| Model door | Call registry, redaction, cache, caps, concurrency slots, circuit breaker | [`prototype/api/modeldoor`](../prototype/api/modeldoor) |
| Learning engine | Question choice, proof, reviews and nightly calibration | [`experiments/core_loop_final`](../experiments/core_loop_final) |
| Planning engine | Triggers, CP-SAT semester planner, week planner, verifier | [`experiments/prototype_1_3`](../experiments/prototype_1_3) |
| Retrieval | Graph lookup, full-text and vector search fused by reciprocal rank | [`kb/src/kb`](../kb/src/kb) |
| Memory | Gated writes, hybrid recall, and a forget that covers every store | [`memory_store.py`](../prototype/api/memory_store.py), [`forget.py`](../prototype/api/forget.py) |
| Course changes | Preview, apply, revert and replay catalogue edits, then re-plan affected students | [`course_changes.py`](../prototype/api/course_changes.py) |
| Cost and speed | Per-request timing and per-call cost, served at `/api/admin/cost` | [`perf.py`](../prototype/api/perf.py) |
| Question factory | Generation, code checks, blind solving and judging | [`app/qgen`](../app/qgen) |
| Evaluation | Scripted suites, synthetic students, simulator and time machine | [`evals`](../evals), [`timemachine.py`](../prototype/api/timemachine.py) |

</details>
