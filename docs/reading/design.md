# Reading list: AI-native interfaces and UX
_Compiled 2026-11-06. Each entry verified by opening the URL._

## Patterns to follow (synthesis)
1. Show what the agent can do in the UI itself; never ship a bare text box as the only affordance. (sources: Wattenberger, Appleton, Campbell)
2. Make the agent's work product a persistent, editable object (plan, doc, canvas), not a chat transcript that scrolls away. (sources: Wattenberger, OpenAI Canvas, Casas)
3. Give the agent the same primitives the user has, so every agent action is a visible, reversible change to an object on screen. (sources: Litt et al., Lee, Casas)
4. Expose intermediate state as inspectable, editable steps; break multi-step work into stages the user can see and redirect. (sources: Appleton, Lee)
5. Show the structure of the information (timelines, maps, tables, file trees) instead of hiding it behind metaphors or prose. (sources: Lee, Victor)
6. Default to presenting information clearly and use interaction as the last resort; infer context from the environment and history first. (sources: Victor, Lee)
7. Build several small, single-purpose tools that share data, not one general assistant that does everything. (sources: Appleton, Litt et al., Litt 2023)
8. Generate a bespoke UI only when a fixed layout cannot serve the request, and say honestly when generation is slow. (sources: Google Research, Leviathan et al., Casas)
9. Keep UI motion under about 300ms for frequent actions, skip it for high-frequency keyboard actions, and use ease-out for entering elements. (sources: Kowalski, Comeau)
10. Animate only transform and opacity, and name each animated property explicitly instead of `all`. (sources: Comeau)
11. Respond to a gesture while it happens; hold destructive actions until the gesture ends, and keep motion interruptible. (sources: Freiberg)
12. Start with the simplest workflow that works and add agent autonomy only where the steps cannot be predicted, with guardrails and sandboxed testing. (sources: Anthropic, Casas)
13. Let navigation and chrome recede so the content the user came for takes priority. (sources: Linear 2026, Victor)

## Sources

### Geoffrey Litt, Josh Horowitz, Peter van Hardenberg, Todd Matthews — Malleable Software: Restoring User Agency in a World of Locked-Down Apps (2025)
https://www.inkandswitch.com/essay/malleable-software/
**Takeaway:** The essay argues that mass-market apps trap users in fixed workflows and proposes a gentle slope where each step toward customization needs only a little more skill. It favours small composable tools that share data over siloed apps, and it treats team-level shared customization as a goal in its own right. AI-assisted coding is presented as helpful but insufficient unless the underlying software is built to be composable.
**Use when:** Deciding how much of the product should be user-adjustable versus fixed.

### Geoffrey Litt — Malleable software in the age of LLMs (2023)
https://www.geoffreylitt.com/2023/03/25/llm-end-user-programming
**Takeaway:** Litt describes three ways LLMs let ordinary people build software: throwaway single-task scripts and GUIs, cheap in-house custom tools, and modding existing apps by describing changes. Each one turns a request into a small working artifact instead of a purchase or a feature request.
**Use when:** Scoping what the agent should be able to build or change on the user's behalf.

### Maggie Appleton — Language Model Sketchbook, or Why I Hate Chatbots (2023)
https://www.maggieappleton.com/lm-sketchbook
**Takeaway:** Appleton sketches alternatives to chat: background "daemon" characters that offer suggestions and fade if ignored, branching cause-and-effect exploration, and a context-menu reasoning assistant inside writing. The sketches are concrete enough to copy, and they assume the model's suggestions are optional and easy to dismiss.
**Use when:** Designing proactive or ambient agent suggestions that must stay easy to ignore.

### Maggie Appleton — Squish Meets Structure: Designing with Language Models (2023)
https://www.maggieappleton.com/squish-structure
**Takeaway:** The talk argues against a generic "Magic AI" box because users cannot tell what it can do. It recommends narrow, single-purpose language features and making each step of a model's work visible, with a human able to redirect when it drifts.
**Use when:** Writing the agent's entry points, tool descriptions, or any step-by-step AI workflow.

### Amelia Wattenberger — Why Chatbots Are Not the Future of Interfaces (2023)
https://wattenberger.com/thoughts/boo-chatbots
**Takeaway:** Wattenberger argues that a bare chat box gives no hints about what a tool can do. She proposes controls that expose context, such as tone settings or a skill-level slider, along with a persistent working buffer where versions can be compared. She also argues that people should stay in charge of when they switch between doing and evaluating.
**Use when:** Choosing between a chat input and a structured control for an agent action.

### Bret Victor — Magic Ink: Information Software and the Graphical Interface (2006)
https://worrydream.com/MagicInk/
**Takeaway:** Victor argues that most software is information software, where the job is to present data so users can answer their question at a glance, and that interaction design is often misapplied to it. He recommends inferring context from the environment and history first, then reducing interaction through direct manipulation and tight feedback loops.
**Use when:** Deciding whether a screen should primarily show information or primarily ask for input.

### Linus Lee — What makes a good human interface? (2024)
https://thesephist.com/posts/dm/
**Takeaway:** Lee argues for making hidden structure visible, such as turning an undo stack into a file-history view. He recommends direct manipulation of the key objects with rapid, reversible actions, and treating intermediate states, like spreadsheet cells or versions, as editable objects.
**Use when:** Designing how the agent's changes appear and can be reversed.

### Google Research — Generative UI: A rich, custom, visual interactive user experience for any prompt (2025)
https://research.google/blog/generative-ui-a-rich-custom-visual-interactive-user-experience-for-any-prompt/
**Takeaway:** The post describes a Gemini 3 Pro system with tools, detailed instructions and post-processing that outputs HTML, CSS and JS for each request. It admits that generation can take a minute or more and that outputs are sometimes inaccurate. It also argues that the approach is early and depends heavily on the underlying model.
**Use when:** Deciding whether a request deserves a bespoke generated view instead of a fixed layout.

### Leviathan et al. — Generative UI: LLMs are Effective UI Generators (2026)
https://arxiv.org/abs/2604.09577
**Takeaway:** The paper reports that human raters strongly preferred generated interfaces over markdown responses when speed was ignored. Expert-made sites still ranked higher, and generated UIs were comparable in about half of cases. The authors also release PAGEN, an expert-made dataset for evaluation.
**Use when:** Setting a quality bar for generated UI, or designing an evaluation set for it.

### Lindley, Williams, Cao, Xia, Churchill, Sellen, Nichols, Karger — What does Generative UI mean for HCI Practice? (2026)
https://www.microsoft.com/en-us/research/publication/what-does-generative-ui-mean-for-hci-practice/
**Takeaway:** This CHI 2026 workshop proposal argues that AI systems that generate interfaces could change design methods, workflows and user experience. It frames the open questions as human-centric experiences and how HCI practice should adapt. It is a proposal rather than a finished study, so treat its claims as a research agenda.
**Use when:** Framing open research questions for the team's own design decisions.

### Emily Campbell — The Shape of AI: UX Patterns for Artificial Intelligence Design (2025)
https://shapeof.ai/
**Takeaway:** This pattern library catalogs reusable AI interaction patterns across the product lifecycle, from guidance and inputs to tuning controls and trust indicators. Examples include citations, memory, draft mode, regenerate and summary. Each pattern is named so teams can refer to it directly.
**Use when:** Choosing a standard pattern for a specific AI interaction instead of inventing one.

### Rauno Freiberg — Invisible Details of Interaction Design (2023)
https://rauno.me/craft/interaction-design
**Takeaway:** Freiberg describes interaction as a craft of responding to intent as it happens, such as showing a pinch's scale change while the gesture is still going. He recommends familiar physics and metaphors like momentum and interruptibility, and suggests skipping motion for frequent low-novelty actions.
**Use when:** Reviewing gesture and feedback details, or deciding where animation adds friction.

### Emil Kowalski — Great Animations
https://emilkowal.ski/ui/great-animations
**Takeaway:** Kowalski recommends keeping most UI animations under 300ms, and skipping them for keyboard actions users repeat many times a day. He favours ease-out for a snappy feel and spring physics for organic motion, with stiffness, damping and mass as tunable parameters. The page has no date.
**Use when:** Setting duration and easing defaults for a new component.

### Josh W. Comeau — An Interactive Guide to CSS Transitions (2021, updated 2026)
https://joshwcomeau.com/animation/css-transitions/
**Takeaway:** Comeau gives practical CSS transition rules: name each property rather than `all`, prefer transform and opacity because they are cheaper than layout properties, and match easing to direction. Ease-out suits entering elements, ease-in suits leaving ones, and ease-in-out suits looping motion.
**Use when:** Implementing or reviewing a CSS transition.

### Linear — How we redesigned the Linear UI (part II) (2024)
https://linear.app/blog/how-we-redesigned-the-linear-ui
**Takeaway:** The post describes a solo exploration in Figma that produced many screens before any build, then a rollout in five milestones behind feature flags. Internal dogfooding ran through a developer toolbar and a feedback channel tied to the project. The lesson is to scope the redesign tightly and roll it out gradually.
**Use when:** Planning how to ship a significant UI change to a small group before everyone.

### Linear — A calmer interface for a product in motion (2026)
https://linear.app/blog/behind-the-latest-design-refresh
**Takeaway:** Linear dims the sidebar once users reach their destination, makes the tab bar more compact, and softens borders and separators. The goal is less visual noise while keeping structure visible. The changes are small and deliberate.
**Use when:** Reducing visual weight in a dense workspace with several panels.

### OpenAI — Introducing canvas (2024)
https://openai.com/index/introducing-canvas/
**Takeaway:** Canvas opens a separate editable workspace beside the chat for writing and code. Users get inline edit suggestions, length and reading-level shortcuts, and code review actions, and the workspace opens when a task seems to need it. OpenAI reported trigger accuracy figures for this behaviour.
**Use when:** Designing a side workspace that the agent and the user edit together.

### Anthropic — Building effective agents (2024)
https://www.anthropic.com/research/building-effective-agents
**Takeaway:** The post separates fixed workflows (prompt chaining, routing, parallelisation, orchestrator-workers, evaluator-optimiser) from autonomous agents that choose their own tool use. It recommends the simplest solution that works and extensive sandboxed testing before autonomy. The page notes that tooling has changed since its publication.
**Use when:** Deciding whether a feature needs an open-ended agent loop or a fixed workflow.

### Beyond Components: Designing Generative UI for MCP Apps — Ruben Casas, AI Engineer Europe (2026)
https://ai.engineer/speakers/ruben-casas
**Takeaway:** The talk compares static, declarative and runtime-generated interfaces, including structured descriptors and sandboxing of generated code. It argues that human-agent work should move past chat toward editable canvases and shared artifacts that both people and agents can change. The page is a speaker listing, so check the talk recording for detail.
**Use when:** Designing a shared space where the agent and student both edit an artifact.

## Tensions and open questions
- Chat versus structure: Appleton and Wattenberger reject the chat box as the main interface, while OpenAI's canvas keeps chat as the entry point. We must decide how much text input stays primary and when structure takes over.
- Generated UI quality versus speed: Google and the 2026 paper show strong preference for generated interfaces, but only when generation time is ignored, and the Google post admits waits of a minute or more. We need a latency budget before choosing bespoke generation over templates.
- Agent actions versus the "interaction as last resort" rule: Victor argues for minimal interaction, while the rule that the agent does whatever the UI can do makes interaction more central. We must decide which agent actions run silently and which need a visible confirmation.
- Proactive suggestions versus focus: Appleton's ambient daemons and Campbell's trust patterns support unprompted help, but unsolicited suggestions can interrupt a learner. We need a default for how often the agent speaks unprompted.
- Malleability versus guardrails: Litt et al. want users to reshape their tools freely, while Anthropic recommends guardrails and sandboxed testing before autonomy. We should let students edit what the agent makes but limit what generated code can touch.
