# Reading list: AI engineering
_Compiled 2026-11-06. URLs verified by opening them (Haiku research agent); synthesis written from those verifications._

## Patterns to follow (synthesis)

1. Look at real outputs before writing evals; build evals for observed failures. (Husain "Your AI Product Needs Evals", "Field Guide"; Shankar et al.)
2. Prefer code assertions over LLM judges; when you need a judge, make it binary and validate it against human labels. (Husain "LLM-as-a-Judge"; Shankar et al.; Yan "Task-Specific LLM Evals")
3. Start with the simplest composable workflow (prompt chain, router), and add agent autonomy only where steps can't be predicted. (Anthropic "Building effective agents"; Huyen "Agents")
4. Own your prompts, your context window and your control flow; a framework you can't see into is a liability. (12-Factor Agents)
5. Treat context as a scarce budget: the smallest set of high-signal tokens per call. (Anthropic "Effective context engineering")
6. Use structured outputs for anything code consumes, then validate. (Anthropic and OpenAI structured outputs docs)
7. Put stable content first so prompt caching works; measure latency per call and cut tokens before swapping models. (Anthropic and OpenAI prompt caching; OpenAI latency optimisation)
8. Every call gets a timeout, retries and a fallback model or rule; route through one gateway. (LiteLLM routing and reliable completions)
9. Use a constraint solver for anything with hard rules (prereqs, credits, terms); the LLM proposes, the solver decides. (OR-Tools CP-SAT; CP-SAT primer)
10. Never combine private data, untrusted content and an outward channel in one agent. (Willison "lethal trifecta", "worst that can happen")
11. Stream partial structured data to the UI so the UI updates while the model works. (Vercel AI SDK streaming data)
12. Most quality comes from data, evals and iteration, not model choice. (Applied LLMs; Latent Space "Rise of the AI Engineer")

## Sources

### Hamel Husain, Your AI Product Needs Evals (2024)
https://hamel.dev/blog/posts/evals/
**Takeaway:** Three levels of evals (unit assertions, human and model review, A/B), and the loop of looking at traces to find failure modes.
**Use when:** Setting up the eval script for plans and tutoring.

### Hamel Husain, A Field Guide to Rapidly Improving AI Products (2025)
https://hamel.dev/blog/posts/field-guide/
**Takeaway:** Error analysis on real data beats generic metrics; build a simple data viewer and read outputs.
**Use when:** Quality feels "off" and nobody knows why.

### Hamel Husain, Using LLM-as-a-Judge for Evaluation (2024, updated 2026)
https://hamel.dev/blog/posts/llm-judge/
**Takeaway:** Binary pass/fail judges, critiques with reasons, and alignment against a domain expert's labels.
**Use when:** Grading open answers or mock interviews.

### Shreya Shankar et al., Who Validates the Validators? (2024)
https://arxiv.org/abs/2404.12272
**Takeaway:** Evaluation criteria drift as people see outputs; judges need iterative alignment with humans.
**Use when:** Writing grading rubrics.

### Eugene Yan, Patterns for Building LLM-based Systems & Products (2023)
https://eugeneyan.com/writing/llm-patterns/
**Takeaway:** Seven patterns: evals, RAG, fine-tuning, caching, guardrails, defensive UX, user feedback.
**Use when:** Reviewing architecture for gaps.

### Eugene Yan, Task-Specific LLM Evals that Do & Don't Work (2024)
https://eugeneyan.com/writing/evals/
**Takeaway:** Which metrics work for classification, summarisation, translation, and where generic metrics mislead.
**Use when:** Picking a metric for a specific LLM task.

### Anthropic, Building effective agents (2024)
https://www.anthropic.com/research/building-effective-agents
**Takeaway:** Workflows vs agents; prompt chaining, routing, parallelisation, orchestrator-workers, evaluator-optimiser; keep it simple.
**Use when:** Deciding how much autonomy a role gets.

### Anthropic, Effective context engineering for AI agents (2025)
https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents
**Takeaway:** Context is finite attention; curate the smallest high-signal set, use just-in-time retrieval, compaction and structured notes.
**Use when:** Designing what goes into each call.

### Anthropic, Prompt caching docs
https://platform.claude.com/docs/en/build-with-claude/prompt-caching
**Takeaway:** Cache stable prefixes to cut cost and latency.
**Use when:** Long system prompts or knowledge-base context repeat across turns.

### Anthropic, Structured outputs docs
https://platform.claude.com/docs/en/build-with-claude/structured-outputs
**Takeaway:** Constrain responses to a JSON schema.
**Use when:** Plan drafts, grades, belief-change proposals.

### OpenAI, Structured Outputs guide
https://developers.openai.com/api/docs/guides/structured-outputs
**Takeaway:** Schema adherence, refusals, and how it differs from JSON mode.
**Use when:** The tuned provider is OpenAI-compatible.

### OpenAI, Prompt caching guide
https://developers.openai.com/api/docs/guides/prompt-caching
**Takeaway:** Automatic caching on repeated prefixes over a size threshold.
**Use when:** Ordering prompt sections.

### OpenAI, Latency optimization guide
https://developers.openai.com/api/docs/guides/latency-optimization
**Takeaway:** Seven principles: fewer tokens in and out, fewer requests, parallelise, make users wait less, don't default to an LLM.
**Use when:** The UI feels slow.

### Dex Horthy / HumanLayer, 12-Factor Agents (2025)
https://github.com/humanlayer/12-factor-agents
**Takeaway:** Own your prompts, context window and control flow; tools are structured outputs; small focused agents; stateless reducers.
**Use when:** Tempted by a heavy agent framework.

### Simon Willison, The lethal trifecta for AI agents (2025)
https://simonwillison.net/2025/Jun/16/the-lethal-trifecta/
**Takeaway:** Private data + untrusted content + external communication = exfiltration risk.
**Use when:** Adding any tool or upload path.

### Simon Willison, Prompt injection: What's the worst that can happen? (2023)
https://simonwillison.net/2023/Apr/14/worst-that-can-happen/
**Takeaway:** Concrete injection attacks and why filtering prompts doesn't fix them.
**Use when:** Writing the injection eval set.

### Applied LLMs, What We've Learned From A Year of Building with LLMs (2024)
https://applied-llms.org/
**Takeaway:** Tactical, operational and strategic lessons from six practitioners: evals, data, small prompts, focus on product.
**Use when:** Onboarding anyone to AI engineering.

### Chip Huyen, Agents (2025)
https://huyenchip.com/2025/01/07/agents.html
**Takeaway:** Tools, planning, failure modes and how to evaluate agents.
**Use when:** Designing an agent's tool set.

### Chip Huyen, AI Engineering (O'Reilly, 2025)
http://huyenchip.com/books/
**Takeaway:** The book-length version: evaluation, prompt engineering, RAG, agents, inference optimisation.
**Use when:** Someone wants fundamentals in depth.

### LiteLLM, Routing: load balancing, fallbacks, retries
https://docs.litellm.ai/docs/routing
**Takeaway:** Router config for retries, fallbacks, timeouts and cooldowns.
**Use when:** Implementing the robustness rules.

### LiteLLM, Reliable completions
https://docs.litellm.ai/docs/completion/reliable_completions
**Takeaway:** Fallbacks and retries at the completion call level.
**Use when:** You're not using the Router.

### LiteLLM, Caching
https://docs.litellm.ai/docs/proxy/caching
**Takeaway:** Response caching backends for the proxy and SDK.
**Use when:** Demo stability; cache explanations for demo skills.

### Google OR-Tools, CP-SAT solver
https://developers.google.com/optimization/cp/cp_solver
**Takeaway:** Official guide to modelling constraints and objectives in CP-SAT.
**Use when:** Building the plan validator and repairer.

### CP-SAT Primer (community)
https://github.com/d-krupke/cpsat-primer
**Takeaway:** Practical modelling patterns, performance tips and pitfalls.
**Use when:** The solver is slow or infeasibility is unclear.

### Vercel AI SDK, Streaming custom data
https://ai-sdk.dev/docs/ai-sdk-ui/streaming-data
**Takeaway:** Stream typed data parts alongside text to the UI.
**Use when:** The UI should update while the model works (TS stack).

### Latent Space, The Rise of the AI Engineer (2023)
https://www.latent.space/p/ai-engineer
**Takeaway:** The AI engineer role: product-minded builders using models as components.
**Use when:** Explaining to the team why product people can ship AI features.

## Tensions and open questions

- Python (OR-Tools native, LiteLLM SDK) vs TypeScript (one language with the frontend, LiteLLM proxy as a service). Owner: the tech lead.
- Caching for demo stability vs showing genuine live adaptation to judges.
- How much eval rigour is worth it in a hackathon window: assertions over all profiles are non-negotiable; judge calibration may be scoped down.

Dropped during verification: Anthropic reduce-latency page (404), Jason Liu's RAG posts (404 / not found).
