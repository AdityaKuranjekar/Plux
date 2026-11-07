# PS checklist: what the brief asks for, line by line

A working checklist of `docs/PS.md`, so nothing small gets missed. It says what Adobe asks, not how we answer it. When this file and `docs/PS.md` disagree, the PS wins.

## Deliverables (PS section 6)

| Deliverable | What a judge will look for |
| --- | --- |
| 1. Working prototype | `docker compose up` works, `.env.example` names the tested model, seed data and a reset, an admin page and a database viewer, a README with run steps and a data guide, a 3 to 5 minute demo video |
| 2. Data and knowledge base | Seed data with sources, the schema, a data-quality note, 50 to 100+ profiles, the survey summary |
| 3. Product experience | The student flow end to end: onboarding, plan, learn and practise, progress, feedback, mastery |
| 4. Technical solution | Architecture; how the profile updates; how plans are made and validated; request handling; memory, context, the LLM and code split, and data flow |
| 5. Product rationale | Users, problem, survey findings, design decisions, metrics, evaluation, trade-offs |

Every deliverable a judge reads gets a `/humanizer` pass and an anonymity check (`docs/anonymity.md`, `scripts/anonymity-check.sh`) before it ships.

## The small things (easy to miss)

| PS line | It asks for |
| --- | --- |
| 2.1 | Data ethics: public info, open licences, consent; an anonymised survey; no real records |
| 2.1 | Data traceable to its source |
| 2.1 | The rules on earning credit through online courses |
| 2.2 | Each fact's source recorded and weighed |
| 2.2 | Learning pace and behaviour taken into account |
| 2.3 | Plans valid against every constraint, and nothing already mastered |
| 2.4 | Timed mock tests as goal-level mastery evidence |
| 2.5 | Why content was recommended |
| 2.5 | Side questions handled fluidly, then back to the plan; memory never lost |
| 3 | Defined learning objectives |
| 3 | UX: a feedback experience |
| 3 | UX: an explanation of why the system recommends or changes content |
| 3 | UX: onboarding as a funnel to first value |
| 3 | Personas, requirements, metrics, evaluation, trade-offs |
| 5 | All LLM and embedding calls through LiteLLM; env vars only; the tested model stated |
| 5 | Allowed methods only, with the LLM and code split justified |
| 5 | Context per call |
| 5, 6 | No secrets; no other network calls |
| 6 | Admin page and database viewer; edits reprocessed |
| 7 | Say clearly when a request isn't possible, and offer the best valid option |
| 7 | Plans realistic for the semester calendar and weekly time |
| 7 | Latency, cost, rate limits, consistent results on re-runs |
| 7 | Graceful timeouts and rate limits |
| 7 | Off-topic requests and prompt injection handled |
| 7 | Scalability |
| 7 | Generated questions and grading reliable |
| 7 | Simulated persona journeys, including strong and weak quiz performance |
| 7 | Data accurate, complete, consistent, current, traceable |
| 7 | UX: memory, side questions, clarifying questions |

## Constraint gotchas

Ways a reasonable build quietly breaks PS sections 5 and 6:

- **Fonts, icons and scripts from a CDN** are outbound calls. Bundle them.
- **Open courses** (NPTEL, OCW) can be stored as metadata, notes and links; nothing streams live.
- **Browser speech recognition** in Chrome sends audio to Google. Keep it off by default; for spoken output use only voices marked local (`SpeechSynthesisVoice.localService`).
- **Speech, OCR, video and avatars** can't use a third-party service. Use the provider through LiteLLM, or a small CPU model inside compose.
- **Hosted guards and free-tier models** are other network calls. Guards, rerankers and PII detectors run locally (int8 ONNX, no PyTorch, baked into the image, switchable off by env var).
- **LiteLLM itself** fetches a price map unless `LITELLM_LOCAL_MODEL_COST_MAP=True`; Hugging Face libraries phone home unless `HF_HUB_OFFLINE=1` and `TRANSFORMERS_OFFLINE=1`.
- **Database-viewer edits** bypass the API. A database trigger has to catch them, so they're reprocessed like admin-page edits.
- **Licences:** every library and model needs one that allows commercial use, listed in the README.
- **A CI egress test** that fails if any host but the provider is contacted catches all of the above.
