"""Cost and latency of a real chat turn, rebuilt from the recorded rows in results.json.

    python evals/tool_rounds/cost_report.py                     # the measured tables
    python evals/tool_rounds/cost_report.py --turns-per-day 30  # another usage assumption

Standard library only. It makes no model call, so it costs nothing to run. Percentiles use the nearest-rank rule.
Embedding calls carry no billed cost in the log, so their estimate comes from the run's own spend_usd block.
"""

from __future__ import annotations

import argparse
import json
import math
from collections import Counter
from pathlib import Path

RESULTS = Path(__file__).with_name("results.json")
KINDS = {"behaviour": "Open conversation", "journey": "Study help", "plan_change": "Plan change"}


def pct(values: list[float], q: float) -> float:
    ordered = sorted(values)
    return ordered[max(0, math.ceil(q * len(ordered)) - 1)]


def row(label: str, turns: list[dict]) -> str:
    cost = [t["cost_usd"] or 0.0 for t in turns]
    secs = [t["wall_s"] for t in turns]
    return (
        f"| {label} | {len(turns)} | ${sum(cost) / len(cost):.4f} | ${pct(cost, 0.5):.4f} | ${pct(cost, 0.95):.4f} "
        f"| ${max(cost):.4f} | {sum(secs) / len(secs):.1f} | {pct(secs, 0.5):.1f} | {pct(secs, 0.95):.1f} | {max(secs):.1f} |"
    )


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--turns-per-day", type=int, default=20)
    ap.add_argument("--days-per-week", type=int, default=4)
    args = ap.parse_args()

    data = json.loads(RESULTS.read_text(encoding="utf-8"))
    turns = data["turns"]
    calls = Counter(c for t in turns for c in t["call_types"])
    chat = sum(n for c, n in calls.items() if not c.startswith(("embed", "kb_")))
    total = sum(t["cost_usd"] or 0.0 for t in turns)
    mean = total / len(turns)

    print(f"{data['model']}, effort {data['effort']}, response cache {data['cache']}, {data['date']}\n")
    print("| Turn kind | Turns | Mean cost | p50 | p95 | Max | Mean s | p50 s | p95 s | Max s |")
    print("| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |")
    for key, label in KINDS.items():
        print(row(label, [t for t in turns if t["kind"].split(":")[0] == key]))
    print(row("**All**", turns))

    print(f"\nBilled chat spend: ${total:.4f} over {chat} chat calls ({chat / len(turns):.2f} a turn, "
          f"${total / chat:.4f} a call)")
    print(f"Estimated embedding spend: ${data['spend_usd']['embeddings_estimated']:.5f}")
    print(f"Calls by type: {dict(calls.most_common())}")
    print(f"Turns with an error: {sum(1 for t in turns if t['error'])} of {len(turns)}")

    day = mean * args.turns_per_day
    print(f"\nProjection from the mean, chat turns only: 1,000 turns ${mean * 1000:.2f}; "
          f"{args.turns_per_day} turns a day ${day:.3f}; {args.days_per_week} such days a week for 4 weeks "
          f"${day * args.days_per_week * 4:.2f}")


if __name__ == "__main__":
    main()
