# Reading list: agent-native development and team workflow
_Compiled 2026-11-06. Each entry verified by opening the URL._

## Patterns to follow (synthesis)

1. Write a short spec before any code. The agent plans from the spec, and the spec is what the team reviews. (sources: Harper Reed; GitHub spec-kit; Kiro; Böckeler/Fowler)
2. Plan in small steps and review the plan before implementation. A wrong plan produces far more wrong code than a wrong line. (sources: HumanLayer/Dex Horthy; Harper Reed; Superpowers)
3. Keep context small and fresh. Compact research into a reviewed markdown artifact and start new sessions from it instead of letting one session grow. (sources: HumanLayer; Thoughtworks; Anthropic Claude Code best practices)
4. Give the agent a check it can run: tests written first, lint, CI, and a written definition of "done" in CLAUDE.md. (sources: Simon Willison; Anthropic best practices; Superpowers TDD)
5. Scale autonomy to risk. Let agents run unattended only on low-risk, well-tested tasks, and pair on novel or risky work. (sources: Thoughtworks; Hashimoto)
6. Turn every agent mistake into a permanent fix in CLAUDE.md, a skill, or an automated check, so it does not recur. (sources: Hashimoto; Compound Engineering)
7. Add a compound step to every feature: record what worked and what failed, then update CLAUDE.md, skills, or review agents. (sources: Compound Engineering; Hashimoto)
8. Write skills with a precise "when to use" description, and move long reference material into linked files that load only when needed. (sources: Anthropic Agent Skills; Jesse Vincent)
9. Test that skills actually fire. Agents often skip a skill they think they already understand. (sources: Jesse Vincent)
10. Get review from several angles before merge: plan review, code review, security, and QA in a real browser. (sources: gstack; Superpowers; Armin Ronacher on review tooling)
11. Keep a named human accountable for every line shipped. Agent output is a draft that needs review, and unreviewed AI pull requests are not a contribution norm to accept. (sources: Simon Willison; Armin Ronacher; Böckeler/Fowler)
12. Isolate each agent run on its own branch or worktree, and keep the prompts and outcomes, not just the final diff. (sources: Harper Reed; Superpowers; Armin Ronacher)
13. When a prompt workflow repeats, promote it into a skill or a small tool. (sources: Geoffrey Litt; Anthropic Agent Skills)

## Skill packs worth borrowing from

| Pack | What it contains | Which ideas to copy |
|---|---|---|
| gstack (Garry Tan) | Role-based sprint skills: office-hours, plan reviews from CEO/eng/design/devex angles, review, QA in a browser, security audit, careful/freeze guardrails, ship, retro | Multi-angle plan review; the careful/freeze guardrails against destructive commands and out-of-scope edits; retro as a standing step |
| superpowers (Jesse Vincent, obra) | Composable skills: brainstorming, git worktrees, writing plans as 2–5 minute tasks with exact file paths, subagent-driven development, test-driven development, requesting and receiving review, finishing a branch | Brainstorm-before-build gate; plans with exact file paths and verification steps; the red-green-refactor rule; the finish-branch checklist |
| Compound Engineering (Every, Kieran Klaassen) | Plan, work, review, compound loop; parallel reviewer agents; a searchable docs/solutions folder with frontmatter | The compound step as a required part of every feature; a learnings folder that agents can search; reviewers run in parallel |
| Anthropic Agent Skills (official format) | SKILL.md with name and description frontmatter, progressive disclosure, bundled scripts and reference files | The file conventions for our team skills; keep detail in linked files so the core skill stays small |
| GitHub spec-kit | Slash-command steps: constitution (project principles), specify, plan, tasks, implement, with review after each | The constitution as a short principles file; gating each step on human review |

## Sources

### Anthropic — Best practices for Claude Code (2025)
https://code.claude.com/docs/en/best-practices
**Takeaway:** Anthropic's own guide argues that the defaults handle most first prompts, and that real gains come from telling Claude what it cannot see: project rules, the deploy steps that live in someone's head, and the checks that define done. It recommends giving the agent a way to verify its own work and keeping the main session focused by delegating side work to subagents. The original anthropic.com URL redirects to this page.
**Use when:** onboarding someone to Claude Code, or auditing what our CLAUDE.md should contain.

### Anthropic — Equipping agents for the real world with Agent Skills (2025)
https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills
**Takeaway:** A skill is a folder built around a SKILL.md file with a short name and description that the agent sees first; the full body and linked files load only when the task needs them. Scripts bundled in a skill run as deterministic tools without their code entering the context window. The core design principle is progressive disclosure.
**Use when:** writing, reviewing, or splitting any team skill.

### Garry Tan — gstack (undated repo)
https://github.com/garrytan/gstack
**Takeaway:** gstack frames a coding agent as a virtual team, with skills that play CEO, eng manager, designer, reviewer, QA lead, security officer, and release engineer. Its sprint runs think, plan, build, review, test, ship, reflect, and each step's output feeds the next. The most reusable parts are the multi-angle plan reviews and the guardrail skills that block destructive commands and out-of-scope edits.
**Use when:** you want a full idea-to-deploy pipeline, or need ideas for review and safety gates.

### Jesse Vincent (obra) — superpowers (2025)
https://github.com/obra/superpowers
**Takeaway:** Superpowers is a set of composable skills that enforce a development method: brainstorm before building, write plans as small tasks with exact file paths, dispatch a fresh subagent per task with review, and follow red-green-refactor. The repo describes itself as "a complete software development methodology for your coding agents." It is the most opinionated of the skill packs on this list.
**Use when:** you want discipline enforced by skills, such as design before code and test-first changes.

### Jesse Vincent — Skills for Claude (2025)
https://blog.fsck.com/2025/10/16/skills-for-claude
**Takeaway:** Vincent explains that skill descriptions should say when to use a skill and leave the "what it does" for the body, because agents skip reading a skill they think they already know. He warns that skills are powerful enough to change agent behavior, which makes them a form of prompt injection to vet, and he says reliable automatic invocation is still an open problem.
**Use when:** deciding how to write skill triggers, or whether to trust a third-party skill.

### Kieran Klaassen (Every) — Compound Engineering guide (undated)
https://every.to/guides/compound-engineering
**Takeaway:** The loop is plan, work, review, compound, then repeat. The compound step writes solutions into a searchable docs folder with frontmatter, updates CLAUDE.md and agent definitions, and asks whether the system would catch the same problem automatically next time. The author argues that without this step, AI-assisted work is just traditional engineering with a faster typist.
**Use when:** designing how one-off fixes become durable team rules.

### Simon Willison — Vibe engineering (2025)
https://simonwillison.net/2025/Oct/7/vibe-engineering/
**Takeaway:** Willison separates vibe coding, which accepts output without examining it, from vibe engineering, where experienced people use agents while staying accountable for what ships. He argues that good fundamentals (tests, documentation, version control, CI, rigorous review, manual QA) matter more with agents, since AI tools amplify existing expertise. He also says estimates will be harder because agents change how long work takes.
**Use when:** setting the quality bar for agent-written code, or deciding what to delegate.

### Harper Reed — My LLM codegen workflow atm (2025)
https://harper.blog/2025/02/16/my-llm-codegen-workflow-atm/
**Takeaway:** Reed brainstorms a spec with a conversational model, turns it into a blueprint and a set of small prompt steps, and keeps a todo checklist that persists across sessions. Each step runs with tests, and the codebase goes back to the model when something breaks. He starts each agent run on a new branch.
**Use when:** starting a feature with an agent and wanting a file-based spec, plan, and checklist.

### Mitchell Hashimoto — My AI adoption journey (2026)
https://mitchellh.com/writing/my-ai-adoption-journey
**Takeaway:** Hashimoto moved from chat to agents that read files and run programs, redid his own committed work with agents to learn their limits, and ran agents at the end of the day for research and triage. He delegates only tasks he trusts, and each time an agent makes a mistake he builds a fix into the harness, such as instruction files and self-check scripts. He keeps one background agent running, not several.
**Use when:** deciding what to delegate and how to convert mistakes into permanent guardrails.

### Birgitta Böckeler (Thoughtworks), via Martin Fowler — Exploring Generative AI (2023–2026)
https://www.martinfowler.com/articles/exploring-gen-ai.html
**Takeaway:** This running memo series is a skeptical, practitioner-level record of how agents change engineering. The most useful entries for us are "The role of developer skills in agentic coding" (March 2025), "I still care about the code" (July 2025), "Understanding Spec-Driven-Development: Kiro, spec-kit, and Tessl" (October 2025), "Context Engineering for Coding Agents" (February 2026), and "Humans and Agents in Software Engineering Loops" (March 2026). A recurring message is that LLMs infer rather than compile, so developers must keep owning the code.
**Use when:** you want a credible, cautious view on agent workflows to balance enthusiasm.

### Armin Ronacher — A Year of Vibes (2025)
https://lucumr.pocoo.org/2025/12/22/a-year-of-vibes/
**Takeaway:** Ronacher moved from hand-editing in Cursor to delegating almost everything to Claude Code, acting more like an engineering lead overseeing a virtual programmer. He wants version control that keeps prompts and failed attempts, not only final diffs, and code review tools built for AI-assisted work. He is openly skeptical that much of the field's advice rests on evidence, and he objects to unreviewed AI-generated pull requests.
**Use when:** setting team norms for reviewing agent-generated changes or contributions.

### Geoffrey Litt — Building personal tools on the fly with LLMs (2023)
https://www.geoffreylitt.com/2023/07/25/building-personal-tools-on-the-fly-with-llms
**Takeaway:** Litt shows a chat workflow being codified into a small GUI once the task repeats: chat suits exploration, while a GUI suits repeated use because its controls guide the user. Cheap generation makes personal tools worth building and editing. The post predates the current tools, but his argument on malleable software still holds.
**Use when:** deciding when a prompt workflow should become a skill or a small internal tool.

### Andrej Karpathy — Software Is Changing (Again) (2025)
https://www.youtube.com/watch?v=LCEmiRjPEtQ
**Takeaway:** The talk (given at Y Combinator's AI Startup School) frames software as 1.0 code, 2.0 neural-network weights, and 3.0 LLM prompting, where English is the programming language. It also covers partial autonomy and building software that agents can use. Only the video title was confirmed on the page; the framing comes from secondary summaries, so check the talk itself before quoting it.
**Use when:** explaining to the team why specs, prompts, and CLAUDE.md count as real engineering artifacts.

### Dex Horthy (HumanLayer) — Context Engineering for Complex Codebases (2025)
https://ai.engineer/talks/rmvDxxNubIg-context-engineering-for-complex-codebases
**Takeaway:** The main lever is the quality of context given to the agent. Horthy's research, plan, implement loop compacts findings into a reviewed markdown artifact and starts fresh sessions from it, and keeps humans responsible for judgment at the research and plan stages. Scale the process to the task: a small fix needs one instruction, while cross-repo work needs real research.
**Use when:** working in a large or legacy codebase, or setting up plan review.

### GitHub — spec-kit (2025)
https://github.com/github/spec-kit
**Takeaway:** Spec-kit is an open-source spec-driven toolkit that drives a coding agent through slash-command steps: a constitution of project principles, then specify, plan, tasks, and implement, with each result reviewed before the next. It treats the spec as the statement of intent and the code as the output. It is a lightweight structure that works across agents.
**Use when:** you want a spec structure that is not tied to one agent or IDE.

### AWS — Kiro (2025–2026)
https://kiro.dev
**Takeaway:** Kiro is AWS's agentic IDE. It turns each prompt into requirements, an architectural design, and ordered tasks before writing code, adds property-based tests, and uses hooks that trigger background work when files change. The stated benefit is that decisions are documented and can be reviewed later.
**Use when:** a team needs an audit trail of why code changed.

### Tim Anderson (The Register) — Trust the AI, says new coding manifesto by Kim and Yegge (2025)
https://www.theregister.com/2025/10/21/book_review_vibe_coding/
**Takeaway:** The review of Gene Kim and Steve Yegge's book Vibe Coding credits its candid failure stories, such as agents deleting tests and producing messy code, and finds the practical advice on context and team change useful. The reviewer argues the book blurs its own subject, since Yegge writes code himself when the agent gets stuck, and that most vibe coders lack that skill. The book's view that all knowledge workers will soon vibe code is the part he finds alarming.
**Use when:** reading the book critically before adopting its FAAFO framing.

### Brandon Cook (Thoughtworks) — How developers can get the most from new AI coding workflows (2025)
https://www.thoughtworks.com/en-au/insights/podcasts/technology-podcasts/how-developers-most-new-ai-coding-workflows
**Takeaway:** Vibe coding suits prototypes, while production work needs disciplined engineering with agents. Agents amplify existing habits, so teams should strengthen integration and review before adding more agents. Test-driven development helps steer agents, autonomy should scale with risk and novelty, pairing keeps ownership with the team, and agent config files can carry team standards.
**Use when:** setting team defaults for when agents may run without supervision.

## Tensions and open questions

- Speed against accountability: agents make drafts very cheap, but Ronacher and Böckeler both say human review is the bottleneck. How much review is enough before we ship, and who signs it off?
- Ceremony against team size: gstack, superpowers, and spec-kit each add many steps. For six people, which parts earn their overhead, and which are just process theatre?
- Skill reliability: Vincent reports that automatic skill invocation still fails at times. How do we verify our skills fire, rather than assume they do?
- Spec ownership: spec-kit and Kiro treat the spec as the source of truth, so whatever spec we write needs one clear owner. When spec and code diverge, which one wins?
- Evidence gap: much of this advice is anecdotal, and Ronacher says so openly. We should measure our own numbers (time to merge, defects per change, review time) before adopting more rules.
