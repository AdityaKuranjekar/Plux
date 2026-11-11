"""Collect the checked definition batches into kg/skill_definitions.json.

Usage: uv run pipeline/apply_defs.py
Reads work/07_defs/out/defs_*.jsonl. Writes {skill id: {"definition": ..., "review": {"status": "proposed", "written_by": ...}}},
sorted by id. A definition already approved in the file is kept. Run check_defs.py on every batch first.
"""
import json
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
OUT = REPO / "kg" / "skill_definitions.json"
WRITER = "claude-haiku"


def main():
    old = json.loads(OUT.read_text(encoding="utf-8")) if OUT.exists() else {}
    new = {}
    for f in sorted((REPO / "work" / "07_defs" / "out").glob("defs_*.jsonl")):
        for line in f.read_text(encoding="utf-8").splitlines():
            if line.strip():
                r = json.loads(line)
                new[r["id"]] = {"definition": " ".join(r["definition"].split()), "review": {"status": "proposed", "written_by": WRITER}}
    kept = {i: v for i, v in old.items() if v.get("review", {}).get("status") == "approved"}
    merged = {**new, **kept}
    OUT.write_text(json.dumps(dict(sorted(merged.items())), indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"{len(merged)} definitions written ({len(kept)} approved ones kept)")


if __name__ == "__main__":
    main()
