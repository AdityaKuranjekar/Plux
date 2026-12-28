# Benchmarks

Every number here comes from a result file or a script in this repository. Each section says what was measured, on what, and where the source is. 

Three kinds of evidence appear, and they aren't interchangeable:

| Label | Meaning |
| --- | --- |
| **Live** | Real calls to `openrouter/openai/gpt-5.6-terra` at low effort |
| **Real data** | Offline replay over a public dataset of real students |
| **Simulated** | Synthetic students or a faked model. Good for comparing versions, not a claim about real students |

## Cost of a chat turn (live)

88 scripted turns on 3 December 2026 through the running app, with the response cache off so that every turn paid for its own calls. Cost is what the provider billed, as logged by the model door.

| Turn kind | Turns | Mean cost | p50 | p95 | Max |
| --- | ---: | ---: | ---: | ---: | ---: |
| Open conversation | 45 | $0.0056 | $0.0059 | $0.0099 | $0.0162 |
| Study help (explain, hint, progress) | 15 | $0.0037 | $0.0041 | $0.0078 | $0.0078 |
| Plan change | 28 | $0.0055 | $0.0058 | $0.0093 | $0.0123 |
| **All** | **88** | **$0.0052** | **$0.0055** | **$0.0097** | **$0.0162** |

The whole run cost $0.46 over 171 chat calls: 1.94 calls a turn and $0.0027 a call. Embeddings added about $0.0002 in total.

**Projected from that mean** (chat turns only, an estimate and not a measurement):

| Usage | Cost |
| --- | ---: |
| 1,000 turns | $5.25 |
| One student, 20 turns a day | $0.105 a day |
| The same student, 4 active days a week for 4 weeks | $1.68 a month |

Plans, grading, mastery and reviews run in code and cost nothing per use. A day of heavy use is bounded by `LLM_DAILY_CAP` (500 calls by default) and `LLM_EMBED_DAILY_CAP` (5,000).

Rebuild the tables, or change the usage assumption, without spending anything:

```sh
python evals/tool_rounds/cost_report.py --turns-per-day 30
```

Source: [`evals/tool_rounds`](../evals/tool_rounds/README.md). The run used `POST /api/professor/turn` with the loop cap raised to 10 calls. No turn used more than 4, which is the shipped cap.

### Cost of single jobs (live)

| Job | Cost | Quality in the same run | Source |
| --- | ---: | --- | --- |
| Safety classifier, one message | about $0.0006 | 20 of 20 right | [I-606](../ops/insights/I-606-tune-plan.md) |
| Extract a memory, one call | about $0.0013 | recall 0.857, 0 false facts | [I-606](../ops/insights/I-606-tune-plan.md) |
| Word the reason for a plan change | about $0.001 | 0 invented codes or numbers in 40 tries | [I-603](../ops/insights/I-603-p3-why-explanations.md) |
| Read one transcript page | about $0.012 | 100% of fields on 10 clean PDFs and 10 phone-style photos, all made up | [T205](../evals/t205/results/RESULTS.md) |

### Two settings that were tested to save money

| Choice | Result | Source |
| --- | --- | --- |
| Low reasoning effort instead of medium | No measured quality gain from medium on any of four call types | [I-606](../ops/insights/I-606-tune-plan.md) |
| Running summary instead of the full chat | 851 input tokens against 2,120 (40%), 45 of 48 facts recalled, no stale answers | [I-602](../ops/insights/I-602-p1-context-per-call.md) |

The summary only saves money in long chats. In that test's short ones, the extra summary call cost more than it saved ($0.50 against $0.23).

## Latency

| Path | n | Mean | p50 | p95 | Max | Evidence |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| Chat turn, all kinds | 88 | 3.7 s | 3.8 s | 7.1 s | 15.2 s | Live |
| Chat turn, plan change | 28 | 4.4 s | 3.7 s | 11.7 s | 15.2 s | Live |
| Submit an answer | 12 | | 114 ms | 184 ms | 184 ms | Faked model |
| Load the week's plan | 6 | | 10 ms | 12 ms | 12 ms | Faked model |
| Re-plan the week | 1,142 | | 343 ms | 436 ms | 617 ms | Simulated |
| Switch goal, semesters re-solved | 3 | | 1.39 s | 1.52 s | 1.52 s | Simulated |

The chat times are for the full reply, not the first word. The re-plan timings are from the November engine on one machine.

Sources: [`evals/tool_rounds`](../evals/tool_rounds/README.md), [`cost_latency.md`](../evals/out/cost_latency.md), [I-504](../ops/insights/I-504-plan-change-latency.md).
