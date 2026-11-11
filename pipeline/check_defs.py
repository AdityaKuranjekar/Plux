"""Check one skill-definition output against its input batch.

Usage: uv run pipeline/check_defs.py work/07_defs/in/defs_k.md work/07_defs/out/defs_k.jsonl
Fails unless every skill in the batch has exactly one line, in order, with a single-line plain-text definition of 5 to 30 words
that is not just the skill's name.
"""
import json, re, sys
from pathlib import Path


def check(batch_text, out_text):
    want = {}
    for line in batch_text.splitlines():
        if line.strip() and not line.startswith("#") and " | " in line:
            i, name = line.split(" | ", 1)
            want[i.strip()] = name.strip()
    errors, got = [], []
    for n, line in enumerate(filter(str.strip, out_text.splitlines()), 1):
        try:
            r = json.loads(line)
        except ValueError:
            errors.append(f"line {n}: not JSON")
            continue
        i, d = r.get("id"), str(r.get("definition", "")).strip()
        got.append(i)
        words = len(d.split())
        if not 5 <= words <= 30:
            errors.append(f"line {n} ({i}): definition has {words} words, want 5 to 30")
        if re.sub(r"\W+", "", d.lower()) == re.sub(r"\W+", "", want.get(i, "").lower()):
            errors.append(f"line {n} ({i}): definition just repeats the name")
        if re.search(r"[`*#]|\n", d):
            errors.append(f"line {n} ({i}): markdown or newline in definition")
    if got != list(want):
        errors.append(f"skills differ: batch has {len(want)}, output has {len(got)}; "
                      f"first mismatch at {next((k + 1 for k, (a, b) in enumerate(zip(want, got)) if a != b), min(len(want), len(got)) + 1)}")
    return errors


if __name__ == "__main__":
    errs = check(Path(sys.argv[1]).read_text(encoding="utf-8"), Path(sys.argv[2]).read_text(encoding="utf-8"))
    print("\n".join(errs[:15]) or "ok")
    sys.exit(bool(errs))
