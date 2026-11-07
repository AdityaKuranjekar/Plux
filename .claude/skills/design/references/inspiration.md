# Design inspiration: Wondering, Amelia Wattenberger and reference clips

Design inspiration only, never a technical recommendation. Take layout, pacing and tone. How any of it lands in our product is for the team to decide.

## Wondering

[Wondering](https://www.ycombinator.com/companies/wondering) turns any topic, link or PDF into a roadmap of three-minute visual lessons, podcasts and exercises. Its [Canvas](https://chatgate.ai/post/wondering-canvas) lets each question branch into movable thread cards with interactive diagrams. Its founder came from Google's NotebookLM. It's built for self-learners, so it knows nothing about credits, prerequisites or proof of proficiency.

| What Wondering does | The pattern worth studying |
| --- | --- |
| Type a goal, get a structured roadmap | A single goal field as the first screen |
| Three-minute lessons with visuals, audio and exercises | Short chunks, a choice of format, an audio version for commutes |
| Explanation styles (analogies, TLDR, work context) | Style toggles the learner owns |
| "Lock it in" quizzes after lessons | A short check right after learning |
| Streaks and friend streaks | Light social habit loops |
| Canvas with branching thread cards | Side questions as movable cards, not a scrolling chat |

**What 36 of its screens show** (shared 2026-11-06):

| Screen | Pattern |
| --- | --- |
| Onboarding | One question per screen, chips plus "type your own", time choices in everyday units ("5 min, a toilet break", "10 min, a bus ride"), a progress bar, a friendly character |
| Personalisation interstitials | Say what an answer changes right after it's given |
| Course path | Lesson nodes down a path, locked nodes, a Read, Listen or Watch choice per node |
| Lesson page | Dot stepper, one diagram per page, "Check my understanding", Back and Next |
| Text selection | Select text, then Explain or Pronounce |
| Help drawer | After a wrong answer, Discuss opens the item in a side chat with chips ("I don't know", "Make it simpler", "Ask me something else") |
| Practice | Multiple choice with a reason per option, fill-in-the-blank with word chips, an explanation after every answer |
| End of lesson | A stat card: right answers, XP, time, "How was this lesson?" |
| Course settings | Lesson length, practice standard, interleaving, intense mode, custom instructions, "help me fill this out" |
| Library and profile | Reviews due as a count, saved knowledge cards, streak freezes, a weekly report |
| Quit | "Wait, don't go! You'll lose your progress", an exit trap worth avoiding |
| Generation | Visible steps while a video is made (script, storyboard, drawing, polish) |

Look and feel: visual-first, little chrome, short copy, one idea per screen, and motion that shows cause and effect rather than decoration.

## Interface patterns from Amelia Wattenberger

| Pattern | Source |
| --- | --- |
| AI generates each level of abstraction and glues them together. Higher isn't better; the task picks the level. | [Climbing the ladder of abstraction (AI Engineer 2023)](https://lawwu.github.io/transcripts/PAy_GHUAICw.html) |
| You must be able to act at every level of zoom, not just read. She books an Airbnb straight from a scatter plot. | Same talk |
| Zoom a page out to only your deciding factors instead of generic content. | Same talk |
| Augmentation is stacked automations in a structured interface, the way a spreadsheet recalculates when one cell changes. | Same talk |
| Fish-eye text: the part in focus is full, neighbours shrink to one-line summaries, far parts to a single line. | [Fish eye lens for text (summary)](https://mathspp.com/link-blog/wattenberger-com-thoughts-fish-eye) |
| Chat is a blank box that hides what's possible and makes you type a pile of context. | [Why chatbots are not the future (summary)](https://blog.simonwillison.net/2023/May/15/why-chatbots-are-not-the-future/) |
| Collaborate on tangible artifacts, combine modalities (talk while clicking), respond to ambient signals, show key points first. | [Our interfaces have lost their senses](https://wattenberger.com/thoughts/our-interfaces-have-lost-their-senses) |
| Don't remove all friction. Effort is part of what makes kneading dough or sketching satisfying. | Same essay |
| A living spec that agents read and update, checked by a verifier whose job is to find divergence. | [Intent: a workspace for agent orchestration](https://www.augmentcode.com/blog/intent-a-workspace-for-agent-orchestration) |

## Reference clips (iOS clip library, 2026-11-07)

About 66 clips across 22 contact sheets were studied.

| Clip | Pattern |
| --- | --- |
| Claude: create event, inline maps | A working pill ("Creating events…") that turns into a receipt with an "Open in" link; generated components inline in chat that open to a full view |
| Introspect: card stack | One statement per card, swipe yes or no, a progress line |
| Nothing: scanning | Help appears only after a delay ("Having problems?") |
| Okvideo, Doji: coach marks | Tips react to what the user just did, inside the real control. No tours |
| Granola: rotating scenes | One line with rotating situations ("…for your doctor's visits / coffee chats") |
| Mymind: keep or forget | Old saves resurface one at a time: keep or forget |
| Sudoku: daily puzzles | One card per day, past days still playable |
| Trackables, Flighty | A day strip to scrub back; a passport per year |
| Avec: teach it | "Try it: hold this card, now drag to the bottom", with the effect stated |
| Monologue: onboarding | Practise the control on a sample before the real thing |
