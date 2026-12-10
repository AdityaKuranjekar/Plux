"""Checks this install against the shipped manifest (kg/install_manifest.json): every file that decides which
questions load, by SHA-256 with line endings made the same (a Windows checkout matches too), and the question bank's
fingerprint against the newest bank release. Run inside the api container from /srv:

    docker compose exec -T api python kg/verify_install.py

Prints one line per problem and exits 1 if there is any. See ../../VERIFY.md.
"""

import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent  # /srv in the container: seed_data/, kg/, prototype/


def sha(path: Path) -> str:
    return hashlib.sha256(path.read_bytes().replace(b"\r\n", b"\n")).hexdigest()


def main() -> int:
    manifest = json.loads((HERE / "install_manifest.json").read_text(encoding="utf-8"))
    problems = 0
    for rel, want in sorted(manifest["files"].items()):
        path = ROOT / rel
        if not path.exists():
            print(f"MISSING  {rel}")
            problems += 1
        elif sha(path) != want:
            print(f"CHANGED  {rel}")
            problems += 1
    print(f"files:   {len(manifest['files']) - problems} of {len(manifest['files'])} match")

    sys.path.insert(0, str(HERE))
    import release

    seed = ROOT / "seed_data" / "kg"
    graphs = sorted(p.name for p in seed.iterdir() if p.is_dir())
    version, last = release.latest()
    release_sha = json.loads(last.read_text(encoding="utf-8"))["bank_sha"] if last else None
    bank = release.bank_sha(graphs, seed=seed)
    print(f"bank:    release v{version}, fingerprint {bank[:16]}")
    if version != manifest["bank_release"] or release_sha != manifest["bank_sha"]:
        print(f"PROBLEM  the newest bank release is v{version}, expected v{manifest['bank_release']}")
        problems += 1
    if bank != manifest["bank_sha"]:
        print("PROBLEM  the question files don't match the bank release, so the bank won't switch on")
        problems += 1
    print("All files match." if not problems else f"{problems} problem(s). See VERIFY.md.")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
