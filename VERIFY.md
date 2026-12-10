# Check a new machine runs the shipped demo

Run one command after the stack is up. It compares this machine against the hashes below and tells you what to fix.

```sh
cd prototype
cp .env.example .env        # first time only, then add the LLM key
docker compose up -d        # first start takes a few minutes
./verify_install.sh
```

The last line should read `Everything matches VERIFY.md. Ready for the demo.` If you started the stack under another
project name, run it as `COMPOSE_PROJECT_NAME=<name> ./verify_install.sh`.

## What the script checks

1. **The files.** In a git checkout, the hash of the `prototype/` folder must equal the tree hash below, and nothing
   under it may be edited locally. It also counts the creature images.
2. **What the API runs.** Inside the API container, `kg/verify_install.py` hashes 146 files against
   `backend/kg/install_manifest.json`: the question graph, the two demo question files, the bank release and the Python
   files that load them. It also checks that the active bank release and its fingerprint match.
3. **The questions.** `./check_questions.sh` loads any missing demo questions and counts what the database holds
   (see `prototype/QUESTIONS_SETUP.md`).

Line endings don't matter: every file hash is taken with Windows line endings turned into Unix ones.

## Expected values

Prototype tree: `ab1b3ea7f19b45877148c65003265b67d4e31ef5` (from `git rev-parse HEAD:prototype`)

Creature images: `173` (files in `prototype/frontend/public/assets/cards/skills-n`)

| What | Expected |
| --- | --- |
| Files in the manifest | 146 of 146 match |
| Active bank release | v63 |
| Bank fingerprint (bank_sha) | `28c55c14e0816595bb6813051e4b5b819cf03b4084a4724eefe182fa94ccb929` |
| Questions in the graph | about 17,800 |
| Questions in release v63 | about 17,100 |
| Demo questions | 97 |
| Questions practice can ask (cl_item) | more than 10,000 (13,810 on the build machine) |

## Key file hashes (SHA-256, Unix line endings)

| File under `prototype/` | SHA-256 |
| --- | --- |
| `backend/kg/install_manifest.json` | `c7c093781dae09cee543f031ea8bb5e0a656c6e244273a0ffe2a6ea5fd6c74ff` |
| `backend/kg/releases/bank_v63.json` | `7cc1478c16d90a9a9fb5e275e3ea7ddea25ed61a81e03dd9fd85581739e9d90d` |
| `seed_data/kg/demo_questions.sql` | `f7b81f7638bd1eab6acf8c4d79cc79b5c23178e5c2ad642aa551583932b5b83c` |
| `seed_data/kg/demo_questions_2.sql` | `9cc82921e652d3fd86c061b409abf802b45c64f2357b70969bcc2177d1c184c5` |
| `backend/prototype/api/db.py` | `3f30913eedb97f2c49e875d8b369f283668465b12cb962e758334d710dd01bce` |
| `backend/kg/verify_install.py` | `c09a6095137127ec966551555ebbe4bc2e5ecfb31cbd318bd64e0745cb23ea23` |
| `check_questions.sh` | `741ac1140a843182af2f48e4fe0783b2b58954affb398078dd45cc551d271897` |
| `verify_install.sh` | `397965d42361ef746bf030ebd892a2975030a8c289869e4e0eab22442cfad18c` |

To check one by hand on macOS or Linux: `tr -d '\r' < FILE | shasum -a 256`.

## If a check fails

- **Tree hash differs or files are changed locally.** You have a different version. Run `git fetch` and
  `git checkout` on the demo branch, or `git restore prototype/` to drop local edits.
- **Files show as CHANGED or MISSING inside the API.** The container was built from older files. Rebuild it with
  `docker compose up -d --build api`, then run the script again.
- **Bank release isn't v63, or the fingerprint differs.** The database was set up from an older copy. Restart the API
  (`docker compose restart api`). If that doesn't fix it, start from an empty database with `docker compose down -v`
  and `docker compose up -d`. This deletes any practice answered on this machine.
- **Question counts are low.** Follow "If a check fails" in `prototype/QUESTIONS_SETUP.md`.
- **Creature images are missing.** The checkout is incomplete. Clone the branch again.
