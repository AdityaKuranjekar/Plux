<p align="center">
  <img src="docs/brand/png/09_readme_banner_1600.png" alt="Plux" width="100%">
</p>

<h3 align="center">Learn anywhere, prove here.</h3>

<p align="center">
An AI learning buddy that plans a student's degree around their goal,<br>
checks what they can actually do, and re-plans when the evidence changes.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white" alt="Python 3.12">
  <img src="https://img.shields.io/badge/FastAPI-backend-009688?logo=fastapi&logoColor=white" alt="FastAPI">
  <img src="https://img.shields.io/badge/Next.js-16-000000?logo=nextdotjs&logoColor=white" alt="Next.js 16">
  <img src="https://img.shields.io/badge/PostgreSQL-16_+_pgvector-4169E1?logo=postgresql&logoColor=white" alt="PostgreSQL 16 with pgvector">
  <img src="https://img.shields.io/badge/runs_with-Docker_Compose-2496ED?logo=docker&logoColor=white" alt="Docker Compose">
  <img src="https://img.shields.io/badge/GPU-not_needed-2ea44f" alt="No GPU needed">
</p>

<p align="center">
  <a href="#quick-start">Quick start</a> ·
  <a href="#why-plux">Why Plux</a> ·
  <a href="#what-it-does">Features</a> ·
  <a href="#benchmarks">Benchmarks</a> ·
  <a href="#what-it-costs">Cost</a> ·
  <a href="#architecture">Architecture</a> ·
  <a href="#faq">FAQ</a>
</p>

<p align="center">
  <img src="docs/img/demo.gif" alt="A tour of the Plux screens: onboarding, Today, Plan, Arena, Notebook, Talk and You" width="90%"><br>
  <sub>Onboarding, Today, Plan, Arena, Notebook, Talk and You, with a synthetic student.</sub>
</p>

## Why Plux

A student can finish every lecture of a course and still fail its first interview question. Most tools can't see that, because they count what was watched or completed. Plux keeps "finished it" and "can do it" apart, and only the second one moves the plan.

| | Chat tutor | Course platform | Flashcard app | **Plux** |
| --- | :---: | :---: | :---: | :---: |
| Explains things in conversation | ✓ | Sometimes | | ✓ |
| Plans whole semesters under real credit and prerequisite rules | | | | ✓ |
| Tells "completed" apart from "can do it" | | | Partly | ✓ |
| Brings a skill back before it fades | | | ✓ | ✓ |
| Re-plans after a failed quiz, a new goal or a busy week | | | | ✓ |
| Chat can't talk its way past the rules | | | | ✓ |

<sub>What each kind of tool typically does. Individual products vary.</sub>

The rule underneath is that **the model proposes and code decides**. The language model reads free text, explains and talks. Credits, eligibility, grading, mastery and plans are computed by code, so a persuasive message can't change them.

## What it does

- 🎯 **Plans the whole degree.** A constraint solver fits the remaining semesters to credits, prerequisites, offerings and the student's goal. A separate verifier checks every plan before it is saved.
- 🔍 **Finds the real starting point.** An adaptive check of at most 8 questions. What students say about themselves only sets a first guess.
- ✅ **Asks for proof.** A skill counts as proven after clean answers on two kinds of question and then a fresh one, right first time, without a hint.
- 🔁 **Brings skills back.** FSRS-7 schedules each review, aiming for 90% recall.
- 🧭 **Re-plans and says why.** A struggle, a proof, a new goal or an edited course fact creates a new plan version that records what changed.
- 💬 **Talks, by text or voice.** Speech recognition runs in the browser and the voice runs on the CPU.
- 🚫 **Says no properly.** If a request is impossible, Plux names the rule that blocks it and offers the nearest valid plan.
- 🔌 **Works without a model.** With no API key, planning and grading carry on and replies use template wording.
