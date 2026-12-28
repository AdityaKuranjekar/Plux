"""Draw the README charts as SVG, one light and one dark file each.

    python docs/img/charts/make_charts.py

Standard library only, no network. Inputs:
- commits_by_hour.json: commits on v2-final per day and hour (IST), up to the final-2026-12-06 tag, from `git log`.
- evals/tool_rounds/results.json: the 88 live chat turns of 3 December 2026.
- PROOF below: share of proofs that didn't hold up, from experiments/mastery_bench/results/SUMMARY.md on v2-final-demo.
"""

from __future__ import annotations

import json
from datetime import date, timedelta
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
FONT = "-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif"
THEMES = {
    "light": {"bg": "#ffffff", "ink": "#191919", "soft": "#666666", "grid": "#e7e7e7", "empty": "#f3f3f3",
              "ramp": ["#cce3fd", "#9dc8f7", "#6aabf1", "#338ced", "#2370cd", "#1757ac", "#0e3d7e"],
              "flip": 3, "series": ["#257de0", "#f47230", "#00b894"]},
    "dark": {"bg": "#191919", "ink": "#efefef", "soft": "#9c9c9c", "grid": "#303030", "empty": "#242424",
             "ramp": ["#0e3d7e", "#1757ac", "#2370cd", "#338ced", "#6aabf1", "#9dc8f7", "#cce3fd"],
             "flip": 4, "series": ["#338ced", "#e76624", "#00a888"]},
}
DATASETS = ["Databases course", "Algebra", "First programming course"]
PROOF = [  # % of proofs where the student then got fewer than 2 of the next 3 new questions right
    ("Finished the practice", (7.1, 14.1, 37.0)),
    ("3 right in a row", (7.9, 8.1, 28.9)),
    ("70% right, 3+ answers", (7.7, 6.2, 25.4)),
    ("Knowledge tracing (BKT)", (6.8, 3.8, 17.9)),
    ("Earlier Plux rule", (6.4, 7.6, 18.4)),
    ("Plux rule", (3.3, 4.8, 13.7)),
]


class Svg:
    def __init__(self, w: int, h: int, t: dict, title: str, desc: str):
        self.w, self.h, self.t, self.out = w, h, t, [f"<title>{title}</title><desc>{desc}</desc>"]
        self.rect(0, 0, w, h, t["bg"], 10)

    def rect(self, x, y, w, h, fill, r=0):
        self.out.append(f'<rect x="{x:.1f}" y="{y:.1f}" width="{w:.1f}" height="{h:.1f}" rx="{r}" fill="{fill}"/>')

    def text(self, x, y, s, size=12, fill=None, anchor="start", weight=400):
        self.out.append(f'<text x="{x:.1f}" y="{y:.1f}" font-size="{size}" fill="{fill or self.t["soft"]}" '
                        f'text-anchor="{anchor}" font-weight="{weight}">{s}</text>')

    def line(self, x1, y1, x2, y2):
        self.out.append(f'<path d="M{x1:.1f} {y1:.1f}L{x2:.1f} {y2:.1f}" stroke="{self.t["grid"]}"/>')

    def dot(self, x, y, fill):
        self.out.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="5" fill="{fill}" stroke="{self.t["bg"]}" stroke-width="1.5"/>')

    def head(self, title, sub):
        self.text(28, 36, title, 18, self.t["ink"], weight=600)
        self.text(28, 58, sub, 13)

    def save(self, name):
        (HERE / name).write_text(
            f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {self.w} {self.h}" width="{self.w}" '
            f'height="{self.h}" role="img" font-family="{FONT}">' + "".join(self.out) + "</svg>\n",
            encoding="utf-8", newline="\n")


def step(v: float, cuts: list[float]) -> int:
    return sum(v >= c for c in cuts)


def activity(mode: str, t: dict) -> None:
    hours = json.loads((HERE / "commits_by_hour.json").read_text(encoding="utf-8"))
    first, last = date(2026, 11, 7), date(2026, 12, 6)
    days = [first + timedelta(i) for i in range((last - first).days + 1)]
    cuts, total = [3, 8, 15, 25, 40, 60], sum(hours.values())
    s = Svg(980, 520, t, "Commits by day and hour", f"{total} commits from 7 November to 6 December 2026")
    s.head(f"{total:,} commits in 30 days", "Commits on the final branch by day and hour, merges included. India time, 7 Nov to 6 Dec 2026")
    x0, y0, cw, ch = 74, 84, 29, 15
    for h in range(24):
        if h % 3 == 0:
            s.text(x0 - 10, y0 + h * ch + 11, f"{h:02d}:00", 11, anchor="end")
        for i, d in enumerate(days):
            n = hours.get(f"{d} {h:02d}", 0)
            s.rect(x0 + i * cw, y0 + h * ch, cw - 2, ch - 2, t["ramp"][step(n, cuts)] if n else t["empty"], 3)
    for i, d in enumerate(days):
        if (i % 4 == 0 and (last - d).days > 2) or d == last:
            s.text(x0 + i * cw + 13, y0 + 24 * ch + 18, f"{d.day} {d:%b}", 11, anchor="middle")
    ly = y0 + 24 * ch + 44
    s.text(x0, ly + 11, "Commits in the hour", 11)
    for k, label in enumerate(["0", "1-2", "3-7", "8-14", "15-24", "25-39", "40-59", "60+"]):
        x = x0 + 130 + k * 72
        s.rect(x, ly, 18, 13, t["empty"] if k == 0 else t["ramp"][k - 1], 3)
        s.text(x + 24, ly + 11, label, 11)
    s.save(f"activity-{mode}.svg")


def proof(mode: str, t: dict) -> None:
    cuts = [5, 7, 10, 15, 20, 30]
    s = Svg(980, 430, t, "Proofs that did not hold up", "Share of proofs that did not hold up, by rule and dataset")
    s.head("How often does a “proven” skill turn out not to be?",
           "Share of proofs where the student then got fewer than 2 of the next 3 new questions right. Lower is better.")
    x0, y0, cw, ch = 230, 112, 240, 44
    for j, name in enumerate(DATASETS):
        s.text(x0 + j * cw + cw / 2, y0 - 12, name, 13, anchor="middle")
    for i, (rule, vals) in enumerate(PROOF):
        ours = rule == "Plux rule"
        s.text(x0 - 14, y0 + i * ch + 27, rule, 13, t["ink"] if ours else None, "end", 700 if ours else 400)
        for j, v in enumerate(vals):
            k = step(v, cuts)
            s.rect(x0 + j * cw, y0 + i * ch, cw - 3, ch - 3, t["ramp"][k], 5)
            light_cell = (k < t["flip"]) if mode == "light" else (k >= t["flip"])
            s.text(x0 + j * cw + cw / 2, y0 + i * ch + 27, f"{v:.1f}%", 14, "#191919" if light_cell else "#ffffff",
                   "middle", 700 if ours else 500)
    s.text(28, y0 + 6 * ch + 32, "1,261, 748 and 342 real students (databases, programming, algebra). Public datasets, "
           "replayed offline with a close match to the shipped rule.", 12)
    s.save(f"proof-{mode}.svg")


def turns(mode: str, t: dict) -> None:
    rows = json.loads((ROOT / "evals/tool_rounds/results.json").read_text(encoding="utf-8"))["turns"]
    kinds = [("behaviour", "Open conversation"), ("journey", "Study help"), ("plan_change", "Plan change")]
    s = Svg(980, 440, t, "Cost and time of 88 chat turns", "Each dot is one live chat turn")
    s.head("What one chat turn costs, and how long it takes", "Each dot is one of 88 live turns, 3 Dec 2026, with caching off")
    x0, y0, w, h, xm, ym = 84, 116, 860, 250, 16, 0.018
    for k in range(0, 19, 3):
        y = y0 + h - k / 1000 / ym * h
        s.line(x0, y, x0 + w, y)
        s.text(x0 - 10, y + 4, f"${k / 1000:.3f}", 11, anchor="end")
    for k in range(0, 17, 2):
        s.text(x0 + k / xm * w, y0 + h + 20, f"{k} s", 11, anchor="middle")
    s.text(x0 + w / 2, y0 + h + 44, "Time to the full reply", 12, anchor="middle")
    for i, (key, label) in enumerate(kinds):
        s.dot(x0 + i * 170 + 6, 88, t["series"][i])
        s.text(x0 + i * 170 + 18, 92, label, 12)
        for r in rows:
            if r["kind"].split(":")[0] == key:
                s.dot(x0 + r["wall_s"] / xm * w, y0 + h - (r["cost_usd"] or 0) / ym * h, t["series"][i])
    s.save(f"turns-{mode}.svg")


if __name__ == "__main__":
    for mode, theme in THEMES.items():
        for draw in (activity, proof, turns):
            draw(mode, theme)
