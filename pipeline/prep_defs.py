"""Prepare batches for writing one-line skill definitions.

Usage: uv run pipeline/prep_defs.py
Writes work/07_defs/in/defs_<k>.md: batches of about 200 skills, grouped by the course that defines them (a skill brought in
by a ref is listed once, under its own course), each under its module heading, as `id | name`.
Output the model writes: work/07_defs/out/defs_<k>.jsonl, one line per skill: {"id": ..., "definition": ...}.
Then: uv run pipeline/check_defs.py <batch> <output>, and uv run pipeline/apply_defs.py to write kg/skill_definitions.json.
"""
import json, sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO / "kg"))
from build import build  # noqa: E402

BATCH = 200


def main():
    courses = [json.loads(p.read_text(encoding="utf-8")) for p in sorted((REPO / "kg").glob("*/courses/*.json"))]
    graph, _, modules, errors = build(courses)
    if errors:
        sys.exit("\n".join(errors))
    node = {n["id"]: n for n in graph["nodes"]}
    cname = {c["course_id"]: c["course_name"] for c in courses}
    sections, seen = [], set()  # (course, [(module name, [(id, name)])])
    for c in courses:
        mods = []
        for m in (m for m in modules if m["course_id"] == c["course_id"]):
            own = [(s, node[s]["name"]) for s in m["teaches_micro"] if node[s]["course_id"] == c["course_id"] and s not in seen]
            seen.update(s for s, _ in own)
            if own:
                mods.append((m["module_name"], own))
        if mods:
            sections.append((c["course_id"], mods))
    leaves = {n["id"] for n in graph["nodes"] if n["is_leaf"]}
    missing = leaves - seen
    out = REPO / "work" / "07_defs"
    (out / "in").mkdir(parents=True, exist_ok=True)
    (out / "out").mkdir(exist_ok=True)
    for old in (out / "in").glob("defs_*.md"):
        old.unlink()
    batches, cur, n = [], [], 0
    for cid, mods in sections:
        size = sum(len(s) for _, s in mods)
        if cur and n + size > BATCH:
            batches.append(cur)
            cur, n = [], 0
        cur.append((cid, mods))
        n += size
    batches.append(cur)
    for k, b in enumerate(batches, 1):
        lines = [f"# Skills to define, batch {k} of {len(batches)}", ""]
        for cid, mods in b:
            lines.append(f"## Course {cid}: {cname[cid]}")
            for mname, skills in mods:
                lines.append(f"### Module: {mname}")
                lines += [f"{s} | {nm}" for s, nm in skills]
            lines.append("")
        (out / "in" / f"defs_{k}.md").write_text("\n".join(lines), encoding="utf-8")
    print(f"{len(seen)} skills in {len(batches)} batches; skills not listed in any module: {len(missing)}")


if __name__ == "__main__":
    main()
