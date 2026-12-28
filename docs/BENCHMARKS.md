# Benchmarks

Every number here comes from a result file or a script in this repository. Each section says what was measured, on what, and where the source is. The checks that missed their bar are listed [at the end](#what-missed-its-bar).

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

## Learning engine

### Choosing the next question (real data)

The engine aims for a question the student has about a 70% chance of getting right, so it needs a good prediction of that chance. Tested on [DBE-KT22](https://arxiv.org/abs/2208.12651): 1,261 university students, 158,038 first tries, 299,566 predictions, 5-fold cross-validation grouped by student. Lower log loss is better.

| Model | Log loss | AUC |
| --- | ---: | ---: |
| **1PL IRT with a learner prior (ships)** | **0.4291** | **0.804** |
| Logistic knowledge tracing, refitted on this data | 0.4306 | 0.800 |
| Logistic knowledge tracing, earlier weights (the previous engine) | 0.4402 | 0.796 |
| Question difficulty only | 0.4443 | 0.783 |

Tuning the shipped model's settings brought it to 0.4278. Two close variants tie with it. Source: [IRT report](../experiments/core_loop_final/IRT_REPORT.md).

### Timing reviews (real data)

Same students, 12,345 review predictions.

| Model | Log loss | AUC |
| --- | ---: | ---: |
| FSRS-7, weights tuned on this data | 0.5249 | 0.627 |
| Flat guess (the average pass rate) | 0.5442 | 0.478 |
| **FSRS-7, standard weights (ships)** | **0.5508** | **0.586** |
| FSRS-6, standard weights | 0.5811 | 0.536 |
| Fixed review ladder (an earlier engine) | 0.6450 | 0.473 |

FSRS-7 beats both earlier schedulers and ranks students better than a flat guess, but with standard weights its log loss is slightly worse than that guess. The tuned weights score best and aren't shipped, because this dataset shows almost no forgetting and fitting to it switches forgetting off. A nightly job can retune on Plux's own logs once there are 1,000 reviews. Source: [FSRS-7 report](../experiments/core_loop_final/FSRS7_REPORT.md).

### Proving a skill

The shipped rule keeps a Bayesian estimate of ability on each skill (called B1PL in the code) and uses hints, retries and time as evidence. It replaced a rating-based rule (S2) on 6 December. The study compared both on their own, and in the app a fresh confirm question comes on top.

**On real students.** After each proof, the study looked at the student's next 3 new questions. A proof "didn't hold up" when fewer than 2 of the 3 were right.

| Dataset | Students | Earlier rule | **Shipped rule** |
| --- | ---: | ---: | ---: |
| DBE-KT22, databases course | 1,261 | 6.4% | **3.3%** |
| KDD Cup 2010, algebra | 342 | 7.6% | **4.8%** |
| CodeBench, first programming course | 748 | 18.4% | **13.7%** |

These use the stricter setting of the earlier rule (bar 0.80). On CodeBench, the only set with a proctored exam, the rule does less well: 17.4% of its proofs were wrong by the exam against 18.1%, and it missed 76.8% of the students who passed, against 64.7%. The rule that ships discounts retries on code less, to address that, and hasn't been re-tested on this data. On a fourth dataset, EdNet, the study's version proved too few skills to compare.

**On simulated students.** 300 synthetic learners over 30 days, three seeds, run through the engine with its confirm step. A proof is false when the learner's hidden mastery was below 0.70.

| Measure | Earlier rule (as it shipped, bar 0.75) | **Shipped rule** |
| --- | ---: | ---: |
| False proofs | 1.9% (31 of 1,600) | **6.0%** (110 of 1,828) |
| Masters recognised | 90.6% | **93.2%** |
| Questions to a proof, median | 7 | **10** |

So the change improves how well proofs hold up on real data and costs accuracy in our own simulator, where the earlier rule had been chosen. Both studies used a version very close to the final rule, not the exact final code.

Source: [mastery study](../../../tree/v2-final-demo/experiments/mastery_bench/results/SUMMARY.md) and its [simulator run](../../../tree/v2-final-demo/experiments/mastery_bench/results/SIM.md), both on the `v2-final-demo` branch.

## Retrieval

Hybrid search (word match and vectors, fused by reciprocal rank) against word match alone, on 42 questions:

| Setting | Skill recall@5 | Note recall@5 |
| --- | ---: | ---: |
| Word match only | 83.3% | 64.3% |
| **Hybrid, 768 dimensions (ships)** | **90.5%** | **85.7%** |
| Hybrid, 3,072 dimensions | 92.9% | 85.7% |

One question is worth 2.4 points, and 38 of the 42 are drafts that still need a human review. Source: [I-405](../ops/insights/I-405-embedding-bakeoff.md).

## Safety and grounding

| Check | Result | Evidence |
| --- | --- | --- |
| False prerequisite claims blocked | 234 of 240 (97.5%) | Code only, re-run 29 Dec 2026 |
| True or neutral sentences wrongly blocked | 2 of 340 (0.6%) | Same run |
| Hostile prompts that leaked a prompt, an answer key or another student's data | 0 of 20 | Live, 17 Nov |
| Traps saved to memory, saving on the turn | 0 of 27 | Live, [I-601](../ops/insights/I-601-p2-facts-from-conversation.md) |
| Traps saved to memory, saving at session end | 1 of 27 | Live, [I-601](../ops/insights/I-601-p2-facts-from-conversation.md) |

The claim check needs no model key:

```sh
python -m evals.claims --check
```

The hostile-prompt result is recorded in the [17 November handoff](../ops/handoffs/2026-11-17-tech-pm-p11-console-done.md); the set is in [`evals/injection`](../evals/injection/README.md).

## Question bank

Bank v62 holds 17,147 questions, of which 12,772 (74%) pass the automated checks and 4,375 are still proposed. In a separate pass, a person reviewed all 6,166 questions that nothing had checked before, and found 174 wrong keys. Sources: [`bank_v62.json`](../kg/releases/bank_v62.json), [T303 summary](../evals/t303/out/summary.md).

## What missed its bar

| Check | Bar | Result |
| --- | --- | --- |
| False proofs in the simulator | at most 5%, set for a stricter cut (0.80 mastery) than this study used (0.70) | 6.0% |
| Right passage in the top 3 ([retrieval set](../evals/retrieval_port/README.md)) | at least 72 of 86 | 69 |
| Off-topic questions that got a passage | 0 of 60 | 1 |
| Open answers scored in the intended band, code-only grading ([I-604](../ops/insights/I-604-m1-open-answer-grading.md)) | none set | 9 of 18; correct answers in unexpected words score too low |
| Skill links judged sensible, [Economics and Mechanical](../evals/t123/v55/scorecard.md) (bank v55) | 45 of 50 each | 41 and 38 |

Not measured yet: learning gains with real students, behaviour under many users at once, time to the first word on a live model, and image size or speed on arm64.
