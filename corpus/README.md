# T041 corpus (data-only branch)

Collected 2026-11-30 for the deep-goal sources (map: docs/sources/deep-goals/source-map.yaml on wbs/3.4-t041-deep-goal-collect; per-card report: coverage.md there).

- This branch holds data only and has no history in common with main. Do NOT merge it into main or a submission branch.
- Several sources are non-commercial (nc: true in manifest.jsonl). Course files may contain staff or author names as published by the source. Anonymity rules (docs/anonymity.md) apply before anything here ships: scrub, or ship only what T034 loads.
- deep-goals/manifest.jsonl: one row per source. links.jsonl: link records that passed the share check. logs/excluded.jsonl: failed or unverified checks. exercises/: 593 normalised exercises (answers yes, partial or no; model-matched, spot-check before use).
- Known issues: see Needs a person at the end of coverage.md.
