# Course skill graph

Draft for the tech lead to review. It extends `data_requirements.md` from two fixed levels (macro, micro) to a tree whose depth varies by course: each course is broken down as far as the content stays relevant and assessable.

## Model

```
Course ─part_of─ Topic (macro) ─part_of─ … sub-topics … ─part_of─ Skill (micro, leaf)
Skill ─requires─ Skill        (prerequisite; may cross courses)
```

- **Course**: one per syllabus entry.
- **Topic**: any node with children. A course's top-level topics are its **macro skills** and its **modules**, in syllabus order.
- **Skill**: a node with no children. It is the smallest unit: questions test it and mastery is tracked on it. One skill should be checkable by one short question.
- **Depth is free.** CS1101 goes 3 levels deep in most places and 4 under control flow. CS1201 sorting goes 5 deep (course → Search and sorting → Sorting → n log n sorts → merge sort).
- **One node per concept.** A concept is defined once, in the course that first teaches it. A later course that covers it again adds a `ref` to that node instead of copying it. The node then rolls up into both courses (for example, CS2101's analysis framework reuses CS1201's asymptotic notations).
- **Provenance.** `source: "syllabus"` means the name comes from the syllabus text. `inferred` (the default) means we broke it down further. Inferred nodes need a human check.

## Source files: `kg/courses/<COURSE_ID>.json`

One file per course, nested so it reads like the syllabus:

```json
{
  "course_id": "CS2101", "course_name": "Algorithm", "course_type": "Core",
  "semester": 3, "ltpc": "3-0-3-4.5", "credits": 4.5,
  "topics": [
    {"id": "analysis_framework", "name": "Analysis framework", "source": "syllabus", "children": [
      {"ref": "asymptotic_notations"},
      {"id": "master_theorem", "name": "Master Theorem and its three cases",
       "source": "syllabus", "requires": ["recursion_tree_method"]}
    ]}
  ]
}
```

| Field | Rule |
| --- | --- |
| `id` | Lowercase snake_case, unique across all courses. Never rename one that questions already use. |
| `children` | Present means topic; absent means leaf skill. |
| `ref` | Reuses a node defined anywhere, with its whole subtree. It must not point to its own ancestor. |
| `requires` | Leaf skills only. It may name a leaf or a topic; a topic means all of its leaves. The target must be taught in the same or an earlier semester. A skill from an elective counts only if it is in the same course or brought in with a `ref`, because a student may skip any elective. |
| `course_type` | `Core`, `DE` (department elective), `IDE`, `Minor` or `HSS`. |

## Generated files: `python kg/build.py` → `kg/out/`

Validates everything above and fails with a list of every problem.

- `ontology.json`: the macro → micro map from `data_requirements.md` §1. Each top-level topic maps to all leaf skills under it.
- `modules.json`: the module nodes from §2, with the same fields. `teaches_micro` lists the module's leaves. `requires_micro` lists their prerequisites that the module doesn't teach itself, so it is derived and never hand-written.
- `graph.json`: the full knowledge graph, with `courses`, `nodes` (`id`, `name`, `source`, `course_id`, `is_leaf`) and `edges` (`part_of`, `requires`). Load this into a graph database or a visualiser.

Differences from the sample in `data_requirements.md`:
- IDs have no `macro_` or `micro_` prefix, because whether a node is macro or micro now depends on its position in the tree.
- A macro skill belongs to one course, not to a cross-course area like `macro_algorithms`.

## Questions and notes layers

Questions and note chunks hang off leaf skills with weighted links. They never connect to topics or to each other. Mastery is tracked only on skills.

| File | Holds |
| --- | --- |
| `kg/sources.json` | One row per original file: `id` (`src_<sha12>`), `sha256`, `kind`, `course_id`, a neutral `label`, `pages`. No file names: the originals contain people's names. |
| `kg/<branch>/questions/<COURSE>.json` | `{"stems": [...], "questions": [...], "unmatched": [...]}` |
| `kg/<branch>/notes/<COURSE>.json` | A list of note chunks |

Question fields: `id`, `course_id`, `source_kind` (`pyq`, `tutorial`, `assignment`, `derived`), `from_source`, `exam`, `year`, `number`, `marks`, `paper_marks`, `format` (`mcq`, `msq`, `short`, `long`, `numeric`, `code`, `proof`), optional `stem` (shared setup in the same file), `derived_from` (a note id, only for `derived`), `tests` (`[{"skill", "w"}]`, leaf skills, weights sum to 1) and `review`.

Note fields: `id` (`n_<course>_<source sha6>_<first 8 hex of the chunk text's sha256>`, so re-chunking keeps ids stable), `course_id`, `from_source`, `title`, `pages`, `covers` (`[{"skill", "w"}]`, leaf skills, weights sum to at most 1) and `review`.

A note may carry `duplicate_of` (another note's id): it repeats the same slides as that note, which is the copy to keep. `build.py` requires the target to exist and not itself be a duplicate, keeps duplicates in `graph.json` but out of `skill_to_notes`, so retrieval returns only the kept copy.

`kg/skill_definitions.json` holds one sentence per leaf skill: `{skill id: {"definition": ..., "review": {"status": "proposed"|"approved", "written_by"|"by": ...}}}`. It is optional; `build.py` checks the ids are leaf skills, the text is 5 to 40 words and an approval names a handle, and `coverage.json` lists `skills_without_definition`. Written by a model from the skill name, module and course only, so every definition is `proposed`.

`review.status` is `proposed` (tagged by a model, unchecked) or `approved` (`review.by` must be a handle from `team.yaml`). On notes, `review.tagged_from` is `full_text` (the tagger read the whole chunk) or `title` (first pass, from the title and opening words only: trust it less). `unmatched` holds questions no skill fits, with a `missing` description: they are gaps in the skill graph, not errors.

The question and note text is not in `kg/`. `pipeline/link.py` writes it to `work/06_text/` (gitignored) until the team decides whether exam and notes text may go into git.

These files are generated by the pipeline in `pipeline/` (register and OCR, clean, chunk, tag, link). Run `uv run pipeline/link.py` after re-tagging; it rewrites them. Note tags live in two folders: `work/05_tag/out/` (full text) wins over `work/05_tag/out_v1/` (title pass) for the same chunk. `uv run pipeline/prep_tag.py` writes batches only for chunks with no full-text tag yet, and `uv run pipeline/check_tags.py <batch> <output>` checks a tagger's output.

**How note chunks are cut (current method, 2026-11-11).** `chunk.py` makes small rule chunks (slide headings, up to 600 words; a single page over 600 words is cut at its headings). A model then reads them and decides which neighbouring chunks form one topic, and tags each topic, in one call per batch of about 40 (`pipeline/GROUP_AND_TAG.md`; Haiku ran it for all CSE notes: 2,189 rule chunks became 1,340 topic groups). `check_groups.py` checks every batch independently, `apply_groups.py` merges the chunk files and writes the tag lines, then `link.py` and `build.py` run. The model returns chunk numbers and tags, never text, so no note text can be altered. Against Sonnet's earlier per-chunk tags on 1,923 identical chunks the top skill matched 90% of the time. A group covers at most 3 skills, so minor skills can disappear: 31 skills that had a note before have none now, 21 gained one. Six hand-written overrides (`tagged_by: claude-session-manual`) cover the CS1101 binary-search notes, because the model was not shown CS1201's skills for CS1101 notes. The earlier method (Sonnet tags on rule chunks, then `merge_chunks.py` joining neighbours with the same skills) is kept in `work/*_sonnet`.

Other scripts in `pipeline/`:

| Script | Use |
| --- | --- |
| `merge_chunks.py` | Earlier method, superseded by the semantic grouping above. After tagging: joins neighbouring chunks that got the same skill set, up to 600 words, and averages their weights. The joined chunk keeps the first pid and lists the others in `merged_pids`; its note id changes because the text hash does. Back up `work/04_chunks` and `work/05_tag/out` first |
| `audit_chunks.py` | Sizes, generic titles, tag status and same-skills-as-previous per chunk, written to `work/audit.json` |
| `scrub_work.py` | Applies `clean.py`'s email and roll-number rules to the live working copies after a rule changes, without re-chunking |
| `dedupe_notes.py` | Finds near-duplicate notes (the same slides in several decks). `link.py` calls it and sets `duplicate_of` on the weaker copy (the shorter text; ties keep the smaller id); run on its own it only writes `work/duplicates.json` |
| `GROUP_AND_TAG.md`, `check_groups.py`, `apply_groups.py` | Group and tag in one model call: the task for a subagent, an independent checker, and the step that merges the chunk files and writes the tag lines `link.py` reads |
| `prep_defs.py`, `DEFINE_SKILLS.md`, `check_defs.py`, `apply_defs.py` | One-line skill definitions: batch the skills by course, the task for a subagent, an independent checker, and the step that writes `kg/skill_definitions.json` |
| `compare_tags.py`, `compare_groups.py`, `gold_sample.py` | Checking: a model run against the first run's tags, Haiku's chunk groups against the merge rule, and a 30-item sheet for hand-checking |

To try another model without touching the first run, set `FUNDA_SFX` (for example `_pilot`): `chunk.py`, `prep_tag.py` and `link.py` then read and write `work/04_chunks<sfx>` and `work/05_tag<sfx>`, and `link.py` writes `work/kg<sfx>` and `work/06_text<sfx>` instead of `kg/` and `work/06_text`. `FUNDA_BATCH` sets the chunks per batch (default 70; use about 40 for Haiku). Pilot result so far: Haiku agreed with the Sonnet tags on the top skill for 91% of 75 notes and 89% of 19 questions.

Papers whose folder has an old pre-2018 code (`old:CSxxx`) are assigned to a current course by the tagger from the paper's own content. `work/old_code_mapping.csv` lists each assignment with its evidence and a confidence; three are low. Notes and questions that fit no skill are listed in `work/gap_list.md`.

`clean.py` removes emails and roll numbers of batch years 15 to 29 as well as the name, roll and institute rules above. `scripts/anonymity-check.sh` also fails on a roll-number pattern or an email address in any tracked file.

Extra outputs per programme in `out/`: `index.json` (`skill_to_questions`, `skill_to_notes`, `question_to_skills`, `skill_to_prereqs`), `questions.json` (§3 format, `parent_node_id` derived as the item's course module teaching most of its skills, `difficulty_weight` = marks / paper marks or 0.5) and `coverage.json` (skills with no questions or notes, counts per course, unmatched questions). `graph.json` also gets `question` and `note` nodes with `tests`, `covers` and `derived_from` edges.

## Questions (§3)

Shape unchanged. `python kg/build.py questions.json` checks:
- `parent_node_id` is a module.
- every `tested_micro_skills` entry is a leaf skill, not a topic.
- `difficulty_weight` is in [0, 1].
- `question_id` values are unique.

## Checks

`python -m unittest kg/test_build.py` covers cycles, unknown refs, duplicate ids, prerequisites taught in a later semester, how topic prerequisites expand, shared-node roll-up and question validation.
