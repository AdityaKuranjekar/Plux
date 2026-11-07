---
id: ANON
title: Submission anonymity rules (Inter IIT)
status: constraint (from the organisers' anonymity scanner, pasted by the product lead 2026-11-06)
scope: everything that ships to judges: code repo, Docker images, PDFs, slides, video, data files
internal_only: true   # this file names the things to hide, so it must never ship itself
---

# Submission anonymity rules

Anything we submit must not reveal who we are or which institute we're from. The organisers scan submissions for the items below. **High** items are near-certain violations. **Review** items need a human look because many are false alarms (for example, a name inside a citation). **Check** items the scanner can't read, so a person must look.

This repo is internal (Entire, private). The rules bite when we build the submission artifacts. Agents writing anything that will ship (README, code, comments, seed data, slides, demo video, the PDF report) must follow them from the first draft, not fix them at the end.

## Identity

- **Git history:** every commit author, committer, tagger, reflog, config and `Co-authored-by` line in the submitted repo must be `IIT_5709 <iit5709.interiittech15.0@gmail.com>` and nothing else. (High)
- **Signed commits** point to a personal key. Don't sign. (Review)
- **Git remote or submodule URLs** usually contain a username. (Review)

## What the scanner checks

| Level | Check | What it catches |
| --- | --- | --- |
| High | Institute name or place | IIT Patna, IITP, Patna, Bihta, Bihar, iitp.ac.in, including in Hindi |
| Review | Possible institute hint | IIT Patna fests or clubs, the campus PIN code, coordinates near campus, the Patna phone code |
| Review | Other institute mention | Any IIT, NIT or IIIT name. Fine in citations, not in our own text |
| Review | Talks about us | "our college / campus / hostel / lab", acknowledgements, "contingent" |
| High | Team or contingent member | Name, roll number, email, phone or username of anyone on this PS or the contingent (9 people, from applications, registrations, leads, contingent members and admins) |
| Review | Part of a member's name | One word of a member's name. Often a false alarm in citations; check each |
| High | Custom term | Any term an admin or the scan has added |
| High | Looks like a roll number | The IIT Patna roll format, e.g. `2401AI42` |
| Review | Email address | Any email except the team alias |
| Review | Phone number | Anything that looks like an Indian mobile number |
| Review | Personal link | GitHub, Hugging Face, Kaggle or W&B usernames; Drive, Colab or Overleaf share links; personal deploys (`vercel.app` and similar) |
| High | Username in a path | `C:\Users\<you>`, `/home/<you>`, `/Users/<you>`, Colab Drive paths |
| Review | Computer name or shell prompt | `DESKTOP-XXXX`, `someones-MacBook`, `user@host:~$` |
| Review | IP address | Public IPs can locate you |
| High | Key or token | API keys and private keys are tied to a person's account |
| Review | Author or copyright | Author fields, copyright lines, `\author{}`, authors in `package.json` or `pyproject.toml` |
| Review | Document metadata | Author, last-modified-by, company and title fields inside PDFs and Office files |
| Review | Hidden content | Comments and their authors, tracked changes, speaker notes, hidden slides or sheets, PDF annotations |
| High | GPS location | Photos or videos taken with location on |
| Review | Camera or device details | Phone model, serial numbers, owner name, editing software, host computer |
| Review | File that shouldn't ship | Caches, IDE settings, LaTeX logs, lock files, `.env`, virtualenvs. They hold paths and usernames |
| Check | Check by eye | Images, videos and figures: logos, faces, campus photos, names in screenshots |
| Check | Couldn't fully read | Encrypted, too large or unsupported files. Check by hand, or extract and scan the folder |

A scan can't read logos or faces. A person must always look through the final PDF and slides.

## How agents apply this

- When drafting anything that ships, use neutral wording: "the institute", "students", "the team". Never "our college" or "our hostel".
- Seed data and student profiles are synthetic. Use an invented roll format, never the real one.
- Screenshots for the demo and the report come from a clean browser profile and a clean user account: no usernames in paths, no bookmarks bar, no personal tabs.
- Export PDFs and slides with metadata stripped. Delete comments and speaker notes first.
- Build the submission repo fresh: new history committed only as the alias, with a `.gitignore` that excludes caches, IDE folders, lock files where possible, and `.env`.
- Before any submission, run the organisers' scan, fix every High, review every Review, then a person checks every image and video by eye.
