# /// script
# requires-python = ">=3.11"
# dependencies = ["requests", "pillow", "pypdf"]
# ///
"""OCR the CSE programme's papers and notes through the Datalab API.

Usage:
  uv run pipeline/ocr_datalab.py                      # dry run: pages and cost, uploads nothing
  uv run pipeline/ocr_datalab.py --run --limit 5      # upload the first 5 files in priority order
  uv run pipeline/ocr_datalab.py --run --files a.pdf b.pdf --mode accurate
Options: --mode lite|fast|balanced|accurate (default accurate), --budget dollars (default 9.50).

Reads DATALAB_API_KEY from .env. Writes work/02_ocr/<sha>/ (result.md, result.json, images/)
and appends the real cost of every request to work/02_ocr/ledger.jsonl. Files already done are
skipped, and it stops before a file would push total spend past --budget. Results are deleted
from Datalab's servers after download.
"""
import argparse, base64, hashlib, json, os, re, subprocess, sys, time
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
RAW = REPO / "Internal Scrapped Data"
OUT = REPO / "work" / "02_ocr"
API = "https://www.datalab.to/api/v1/convert"
PRICE_PER_PAGE = {"lite": 0.0005, "fast": 0.004, "balanced": 0.004, "accurate": 0.01}  # pricing page, 2026-11-11
MIME = {".pdf": "application/pdf", ".jpg": "image/jpeg", ".jpeg": "image/jpeg", ".png": "image/png"}  # API rejects octet-stream
EXTS = set(MIME)  # pptx is read locally for free
ASSESSMENT = re.compile(r"PYQ|Question Papers|POST 2018|quiz|soln|solution|tutorial|assignment|lab|\bES\b|\bMS\b|E\.S|M\.S|MSE|ESE|end ?sem|mid ?sem", re.I)


def program_courses():
    p = json.loads((REPO / "kg/cse/program.json").read_text(encoding="utf-8"))
    return {c for cs in [*p["semesters"].values(), *p.get("electives", {}).values()] for c in cs}


def scope(path, common):
    """'cs', 'common' or None (out of scope). Books are always out."""
    s = path.as_posix()
    if "/BOOK/" in s or "z-lib" in s.lower():
        return None
    if "/B.Tech/CS/" in s or "POST 2018 Papers/CSE/" in s or "Old Question Papers/B.Tech/CS/" in s:
        return "cs"
    m = re.search(r"/B\.Tech/[A-Z]+/([A-Z]{2}\d{4})", s) or re.search(r"\b([A-Z]{2})[ -]*?(\d{4})\b", path.name.upper())
    code = (m.group(1) if m and m.lastindex == 1 else m.group(1) + m.group(2)) if m else None
    if code and code.startswith("CS"):
        return "cs"
    return "common" if code in common else None


def pages(path):
    if path.suffix.lower() != ".pdf":
        return 1
    out = subprocess.run(["pdfinfo", str(path)], capture_output=True, text=True, errors="ignore").stdout
    m = re.search(r"Pages:\s+(\d+)", out)
    if m:
        return int(m.group(1))
    try:  # pdfinfo fails on some damaged PDFs; a 0 here once let an 801-page file past the budget check
        from pypdf import PdfReader
        return len(PdfReader(path).pages)
    except Exception:
        return 0


def plan():
    """Unique in-scope files in priority order: CS assessments, CS notes, common assessments, common notes."""
    common = {c for c in program_courses() if not c.startswith("CS")}
    seen, files = set(), []
    for p in sorted(RAW.rglob("*")):
        if not p.is_file() or p.suffix.lower() not in EXTS or not (sc := scope(p, common)):
            continue
        sha = hashlib.sha256(p.read_bytes()).hexdigest()
        if sha in seen:
            continue
        seen.add(sha)
        kind = "assessment" if ASSESSMENT.search(p.relative_to(RAW).as_posix()) else "notes"
        files.append({"path": p, "sha": sha, "scope": sc, "kind": kind, "pages": pages(p)})
    order = {("cs", "assessment"): 0, ("cs", "notes"): 1, ("common", "assessment"): 2, ("common", "notes"): 3}
    return sorted(files, key=lambda f: (order[f["scope"], f["kind"]], f["path"].as_posix()))


def spent():
    ledger = OUT / "ledger.jsonl"
    if not ledger.exists():
        return 0.0
    return sum(json.loads(l)["cost_usd"] for l in ledger.read_text(encoding="utf-8").splitlines() if l.strip())


def api_key():
    for line in (REPO / ".env").read_text(encoding="utf-8").splitlines():
        if line.startswith("DATALAB_API_KEY="):
            return line.split("=", 1)[1].strip()
    sys.exit("DATALAB_API_KEY missing from .env")


def convert(f, mode, key):
    import requests
    h = {"X-API-Key": key}
    ext = f["path"].suffix.lower()
    if ext == ".pdf":
        body = f["path"].read_bytes()
    else:  # the convert endpoint rejects photos, so wrap each one in a one-page PDF
        from io import BytesIO
        from PIL import Image
        buf = BytesIO()
        Image.open(f["path"]).convert("RGB").save(buf, "PDF")
        body, ext = buf.getvalue(), ".pdf"
    # upload under the hash: original filenames contain people's names
    r = requests.post(API, headers=h, timeout=120,
                      files={"file": (f["sha"][:16] + ext, body, MIME[ext])},
                      data={"output_format": "markdown,json", "mode": mode, "paginate": "true"})
    if r.status_code >= 400:
        raise RuntimeError(f"{r.status_code} {r.text[:300]}")
    sub = r.json()
    if not sub.get("success"):
        raise RuntimeError(sub.get("error") or sub)
    url, wait = sub["request_check_url"], 0.5
    while True:
        time.sleep(wait)
        wait = min(wait * 1.5, 5)
        res = requests.get(url, headers=h, timeout=60)
        if res.status_code == 429:
            continue
        res.raise_for_status()
        res = res.json()
        if res.get("status") == "complete":
            break
        if res.get("status") == "failed":
            raise RuntimeError(res.get("error") or "failed")
    requests.delete(f"https://www.datalab.to/api/v1/results/{sub['request_id']}", headers=h, timeout=30)
    if not res.get("success"):
        raise RuntimeError(res.get("error") or "unsuccessful")
    return res


def save(f, mode, res, cost):
    d = OUT / f["sha"]
    (d / "images").mkdir(parents=True, exist_ok=True)
    for name, b64 in (res.pop("images", None) or {}).items():
        (d / "images" / Path(name).name).write_bytes(base64.b64decode(b64))
    (d / "result.md").write_text(res.get("markdown") or "", encoding="utf-8")
    (d / "result.json").write_text(json.dumps(res, indent=1), encoding="utf-8")
    row = {"sha": f["sha"], "scope": f["scope"], "kind": f["kind"], "mode": mode, "pages": res.get("page_count"),
           "quality": res.get("parse_quality_score"), "cost_usd": cost, "at": time.strftime("%Y-%m-%dT%H:%M:%S")}
    with open(OUT / "ledger.jsonl", "a", encoding="utf-8") as fh:
        fh.write(json.dumps(row) + "\n")
    return row


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--run", action="store_true", help="actually upload (default is a dry run)")
    ap.add_argument("--mode", default="accurate", choices=PRICE_PER_PAGE)
    ap.add_argument("--budget", type=float, default=9.50)
    ap.add_argument("--limit", type=int)
    ap.add_argument("--files", nargs="*", help="only these files (for the spike)")
    a = ap.parse_args()

    files = plan()
    if a.files:
        want = {Path(p).resolve() for p in a.files}
        files = [f for f in files if f["path"].resolve() in want]
    todo = [f for f in files if not (OUT / f["sha"] / "result.md").exists()][:a.limit]

    groups = {}
    for f in files:
        g = groups.setdefault((f["scope"], f["kind"]), [0, 0])
        g[0] += 1
        g[1] += f["pages"]
    print("scope   kind        files  pages")
    for (sc, kd), (n, p) in groups.items():
        print(f"{sc:7} {kd:11} {n:5}  {p:5}")
    total = sum(f["pages"] for f in files)
    left = sum(f["pages"] for f in todo)
    print(f"total {len(files)} files, {total} pages; to do {len(todo)} files, {left} pages")
    for m, price in PRICE_PER_PAGE.items():
        print(f"  {m:9} ${left * price:7.2f}")
    print(f"spent so far ${spent():.2f}, budget ${a.budget:.2f}")
    if not a.run:
        print("dry run: nothing uploaded. Add --run to upload.")
        return

    key = api_key()
    for i, f in enumerate(todo, 1):
        if f["pages"] <= 0:
            print(f"[{i}/{len(todo)}] SKIP {f['sha'][:12]}: page count unknown, so cost can't be checked")
            continue
        est = f["pages"] * PRICE_PER_PAGE[a.mode]
        if spent() + est > a.budget:
            print(f"stop: next file would pass the ${a.budget:.2f} budget (spent ${spent():.2f}, next ~${est:.2f})")
            break
        try:
            res = convert(f, a.mode, key)
        except Exception as e:  # one bad file must not stop the batch or lose the ledger
            print(f"[{i}/{len(todo)}] FAIL {f['sha'][:12]} {f['pages']}p: {e}")
            if re.search(r"\b40[123]\b|credit|balance|quota|payment|insufficient", str(e), re.I):
                print("stop: API key out of credit or rejected. Add a new key to .env and re-run.")
                break
            continue
        cents = (res.get("cost_breakdown") or {}).get("final_cost_cents")
        row = save(f, a.mode, res, cents / 100 if isinstance(cents, (int, float)) else est)
        print(f"[{i}/{len(todo)}] ok {f['sha'][:12]} {row['pages']}p q={row['quality']} ${row['cost_usd']:.3f} total ${spent():.2f}")


if __name__ == "__main__":
    main()
