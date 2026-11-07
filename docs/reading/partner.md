# Reading list: AI as a thinking partner
_Compiled 2026-11-06. Each entry verified by opening the URL._

## Patterns to follow (synthesis)

1. Give three genuinely different options before recommending one. (sources: Linus Lee, "AI as a creative collaborator"; Doshi & Hauser 2024)
2. Name the median answer first, then offer one step past it. (sources: Doshi & Hauser 2024; Gwern, "GPT-3 Creative Fiction"; Appleton, "Squish Meets Structure")
3. Ask the person to predict before you reveal your answer. (sources: Matuschak & Nielsen 2019; Anthropic, learning mode 2025)
4. Ask the person to state their claim in writing before you critique it. (sources: Paul Graham, "Putting Ideas into Words"; Matuschak & Nielsen 2019)
5. Push back once on a plan before agreeing with it. (sources: Sarkar 2024; Gary Klein, "Performing a Project Premortem" 2007)
6. Run a pre-mortem on any plan: assume it failed, then list plausible causes. (sources: Gary Klein 2007; Sarkar 2024)
7. Say where your output is likely weak, not only what it says. (sources: Mollick, "The Shape of AI" 2025; Mollick, "On Working with Wizards" 2025)
8. Attach a way to check every result before anyone accepts it. Do not hand over opaque answers. (sources: Mollick, "On Working with Wizards" 2025; Willison 2025)
9. Break large requests into small steps, each with a spec and a test that can be checked. (sources: Appleton, "Squish Meets Structure"; Willison 2025)
10. Propose small custom tools where a workflow has rough edges, and keep fast manual loops for small edits. (sources: Litt 2023; Litt, Horowitz, van Hardenberg & Matthews 2025)
11. Ask who actually does this work and what they would object to before building for them. (sources: Matuschak, "Tool-makers usually lack connection to a serious context of use"; Matuschak, "Insight through making")
12. Build a small interactive or prototype to test understanding before recommending more reading or more building. (sources: Nicky Case, ncase.me; Matuschak, "Insight through making")

## Sources

### Andy Matuschak and Michael Nielsen — How can we develop transformative tools for thought? (2019)
https://numinous.productions/ttft

**Takeaway:** The authors argue that tools for thought have stalled because few builders work in serious contexts of use. They propose an "insight through making" loop, where deep work on a real problem and tool-building feed each other. Quantum Country, an essay with embedded spaced-repetition prompts, is their worked prototype.

**Use when:** You are designing or critiquing any tool meant to extend thinking rather than automate it.

**For the team:** Judge a tool by whether it changes how you think about your real project, not by how clever the demo is.

### Andy Matuschak — Tool-makers usually lack connection to a serious context of use (undated)
https://notes.andymatuschak.org/z7vdiuQK7HuFyi4V5EemF3e

**Takeaway:** Builders who claim to serve a field rarely work with its practitioners, so their tools stay demos tested against artificial criteria. Good design comes from real problems and real users. The note is a short companion to the 2019 essay.

**Use when:** An agent proposes a feature for a user or domain it has not observed.

**For the team:** Before building for a discipline, find one practitioner and watch them work.

### Andy Matuschak — Insight through making (undated)
https://notes.andymatuschak.org/z6JLcoBBGh7uKrgTiKLcPv2

**Takeaway:** Building powerful systems reveals new insight about their subject, which in turn leads to better systems. The loop needs both domain depth and system-building skill, which most people have only one of.

**Use when:** Deciding whether a team should build a tool first or study the problem first.

**For the team:** Pair a teammate who knows the domain with one who can build. Neither loop closes alone.

### Paul Graham — Putting Ideas into Words (2022)
https://paulgraham.com/words.html

**Takeaway:** Writing an idea down forces precision, exposes gaps, and often changes the idea itself. The discipline is to read your own draft as a skeptical outsider would. People who never put their thinking into words tend to overestimate how complete it is.

**Use when:** A student says an idea is "basically done" but cannot explain it on paper.

**For the team:** Ask for a written paragraph before the agent replies to a design question.

### Ethan Mollick — The Shape of AI: Jaggedness, Bottlenecks and Salients (2025)
https://www.oneusefulthing.org/p/the-shape-of-ai-jaggedness-bottlenecks

**Takeaway:** AI is strong at some hard tasks and weak at some simple ones, and the weak spots act as bottlenecks. Progress often jumps when one bottleneck is fixed, so tracking bottlenecks can be more useful than tracking benchmarks. This revisits his "jagged frontier" idea.

**Use when:** Deciding how much review a task needs, or whether an agent should treat a task as easy for AI.

**For the team:** Before trusting an output, check whether the task sits near a known weak spot.

### Ethan Mollick — On Working with Wizards (2025)
https://www.oneusefulthing.org/p/on-working-with-wizards

**Takeaway:** As outputs get more impressive and less inspectable, users drift from partners who check work to an audience for results they cannot see. Mollick argues verification gets harder as outputs improve, so people should judge results rather than methods and learn when to call on AI.

**Use when:** A student accepts a polished answer they cannot explain.

**For the team:** Make students say how they would check a result before they accept it.

### Doshi & Hauser — Generative AI enhances individual creativity but reduces the collective diversity of novel content (2024)
https://doi.org/10.1126/sciadv.adn5290

**Takeaway:** In a story-writing experiment, writers given GPT-4 story ideas produced stories rated more creative and better written, with the biggest gains for the least creative writers. The stories were also more similar to each other, so the range of ideas across the group narrowed. The publisher page blocked automated fetching, so this entry was checked through the DOI redirect and the University of Exeter news release of July 2024.

**Use when:** Justifying why an agent should not hand every user the same first idea.

**For the team:** An individual win can hide team-level sameness. Compare your draft with classmates' drafts before you converge.

### Kosmyna et al. — Your Brain on ChatGPT: Accumulation of Cognitive Debt when Using an AI Assistant for Essay Writing Task (2025)
https://arxiv.org/abs/2506.08872

**Takeaway:** A small EEG study with 54 participants compared essay writing with ChatGPT, search engines, or no tools, then followed up over several sessions. The authors frame the findings as potential cognitive costs and call for deeper inquiry. The sample is small and the headlines have run ahead of the evidence, so treat the result as a signal, not a verdict.

**Use when:** A student leans on the agent for every drafting step.

**For the team:** Have students write a rough first draft unaided before they open the agent.

### Sarkar — AI Should Challenge, Not Obey (2024)
https://arxiv.org/html/2411.02263v2

**Takeaway:** Assistants built for compliance leave users little support for judging their output. Sarkar proposes an AI "provocateur" that critiques work, offers counterarguments, and asks probing questions, designed to strengthen human judgment rather than maximise efficiency.

**Use when:** A person wants validation rather than critique.

**For the team:** Default to pushing back on a plan once before you agree with it.

### Maggie Appleton — Squish Meets Structure: Designing with Language Models (undated)
https://maggieappleton.com/squish-structure/

**Takeaway:** Language models are open-ended and unpredictable, which clashes with the reliability people expect from software. The design task is balancing the model's range against control. Keep each model task small and checkable, rather than one vague input that claims to do everything.

**Use when:** You are designing an agent workflow or prompt that feels too vague to trust.

**For the team:** Split a big agent request into small steps where each output can be checked.

### Anthropic — How people use Claude for support, advice, and companionship (2025)
https://www.anthropic.com/research/how-people-use-claude-for-support-advice-and-companionship

**Takeaway:** Affective conversations are a small share of Claude.ai use (about 2.9%), and companionship and roleplay are under 0.5%. Claude resisted user requests in under 10% of supportive conversations, usually for safety reasons. Anthropic says the data cannot support causal claims about emotional outcomes.

**Use when:** You want base rates before drawing conclusions about how people rely on AI.

**For the team:** Use this as a base-rate check, not as a reason to moralise about AI use.

### Engadget (reporting on Anthropic) — Anthropic brings Claude's learning mode to regular users and devs (2025)
https://www.engadget.com/ai/anthropic-brings-claudes-learning-mode-to-regular-users-and-devs-170018471/

**Takeaway:** Learning mode answers questions with Socratic prompts so users work out the answer themselves. Claude Code offers "Learning" and "Explanatory" output styles. This is a product-level example of an assistant designed to hold back answers. This is press coverage; I could not open Anthropic's own announcement.

**Use when:** Designing the agent's default behaviour for someone learning a skill.

**For the team:** Adopt an "ask me first" default when a student is practising.

### Litt, Horowitz, van Hardenberg & Matthews — Malleable Software: Restoring User Agency in a World of Locked-Down Apps (2025)
https://www.inkandswitch.com/essay/malleable-software/

**Takeaway:** Today's software is rigid and built by distant teams, which removes users' ability to shape their tools. The essay proposes tools people can reshape with little effort, moving gradually from using software to creating it. It also names open problems in security, business models, and culture.

**Use when:** A student is building a personal tool and the agent suggests a rigid off-the-shelf fix.

**For the team:** Encourage small custom tools when a workflow has rough edges.

### Geoffrey Litt — Malleable software in the age of LLMs (2023)
https://buttondown.com/geoffreylitt/archive/malleable-software-in-the-age-of-llms/

**Takeaway:** Litt separates an inner loop of direct manipulation inside a tool from an outer loop of asking for changes to the tool itself, which LLMs make cheap. Ordinary users can become developers of their own tools, not only consumers of distant products.

**Use when:** Deciding between editing a workflow by hand and asking an agent to change it.

**For the team:** Keep the fast manual loop for small edits and reserve agent requests for changing the tool itself.

### Simon Willison — Here's how I use LLMs to help me write code (2025)
https://simonwillison.net/2025/Mar/11/using-llms-for-code/

**Takeaway:** He treats the model as a fast but over-confident junior who needs detailed specifications and whose output must be tested. He keeps the design decisions himself, refines through follow-up prompts, and takes over when the model stops making progress.

**Use when:** A student hands code to an agent without a spec or tests.

**For the team:** Write the spec and the test first, then let the agent type.

### Gwern Branwen — GPT-3 Creative Fiction (2020)
https://gwern.net/GPT-3

**Takeaway:** Gwern treats prompts as a form of programming: write them like natural text, and when the model drifts, write the opening of the target output yourself to lock in the genre. Models are strong at imitation, parody and dialogue, and weak at wordplay that depends on characters.

**Use when:** An agent's first draft is generic and needs a stronger starting frame.

**For the team:** Write the first two sentences of the output yourself to steer past a generic opening.

### Tyler Cowen — Tyler Cowen on AI and China (interview with Jordan Schneider, ChinaTalk, 2023)
https://www.chinatalk.media/p/tyler-cowen-on-ai?open=false

**Takeaway:** Cowen expects people to use chatbots to stimulate their own thinking, support lateral thinking, edit, summarise, and tutor. The emphasis is on augmenting thought, not replacing it.

**Use when:** Framing what the agent is for at the start of a session.

**For the team:** Use the agent to generate angles you then argue with, not to produce the answer.

### Linus Lee — AI as a creative collaborator (2021)
https://thesephist.com/posts/ai-collaborator/

**Takeaway:** Lee describes a spectrum from AI as a tool that acts only when invoked to AI as a collaborator working alongside you. He argues the collaborator pattern can unlock more capability and is easier to learn, because it reuses interaction habits people already have.

**Use when:** Deciding how proactive an agent should be during a session.

**For the team:** Agree in advance whether the agent acts only on request or may suggest things unprompted.

### Nicky Case — ncase.me (site, undated)
https://ncase.me/

**Takeaway:** Case makes free interactive essays and games that teach complex topics through play, including trust, anxiety, and AI safety. Explorable explanations let a reader change a variable and see the result before being told the answer.

**Use when:** A student needs intuition for a model or system before reading the theory.

**For the team:** Prototype a small interactive explanation of your own concept to test whether you understand it.

### Gary Klein — Performing a Project Premortem (2007)
https://hbr.org/2007/09/performing-a-project-premortem

**Takeaway:** Imagine the project has already failed, then work backward to find plausible reasons why. The method gives people who doubt the plan a safe way to raise concerns while changes are still cheap.

**Use when:** A student's plan looks confident and untested.

**For the team:** Run a pre-mortem on every plan before review.

## Tensions and open questions

- Individual gains versus collective sameness: Doshi & Hauser show better individual work but narrower group output. Should an agent optimise for one person's draft or for the team's range of ideas?
- Friction versus help: learning mode and the cognitive-debt study suggest withholding answers helps learning, while Mollick and Cowen treat AI as a fast collaborator. When is struggle productive, and when is it just waste?
- Evidence quality: the EEG study is small and the Anthropic data measures usage, not outcomes. Several entries rest on press coverage or 2020–2023 sources, so treat them as directional.
- Opaque outputs: if outputs become more impressive and less inspectable, how does a learner build the skill to verify them? Mollick's answer is to judge results rather than methods. Is that enough for a student who is still learning the method?
- Building versus reasoning: Matuschak argues good tools come from serious work, while Litt argues ordinary users should build their own tools. Which matters more for a student team, making tools or sharpening their own thinking?
