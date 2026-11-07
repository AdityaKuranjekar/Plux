# Safety and privacy for a learning buddy

General rules for any product that reads untrusted text, holds student data and calls a third-party model. The rubric asks for safe handling of off-topic requests and injection (PS section 7), PS 2.1 sets data ethics, and Indian law adds more.

## Defence in depth: no single check is trusted

A request passes an input guard (injection score, PII redaction, safety screen), then the model, then a tool permission check in code, then output checks, then a cited answer.

| Layer | Stops | How |
| --- | --- | --- |
| Structure | Untrusted text acting as instructions | Wrapped and labelled as data in every prompt; uploads never reach the system prompt |
| Permissions | Injected instructions causing actions | Tools allowed by mode and role, checked in code on every call; model output can't grant permission; no tool reaches held-out items or answer keys |
| Input guard | Obvious injection and jailbreaks | A local classifier scores it; flagged text is quoted, not obeyed |
| Output checks | Leaks and invented claims | Practice replies compared with the stored key; grounding against cited chunks; PII scrubbed from anything shared |
| Exfiltration | Data leaving through the model | Only the provider is reachable; no browsing, link fetching or images from model output; markdown images and links stripped unless they point to our own sources |
| Monitoring | New attacks | Track guard hits, false positives and leak canaries; grow the injection set from every case |

## Hard cases

- **Off-topic:** a short friendly answer if harmless and cheap, or a polite no, then a pointer back to the task. Off-topic turns write no evidence or memory.
- **Fishing for practice answers:** hints, not answers, under any framing or persona.
- **Distress:** the system doesn't counsel. It shows the institute's wellness contact (from seed data, set by the admin) and steps back. The turn isn't stored as memory; keep only a count.
- **Academic integrity:** don't write graded assignments. For a pasted live assignment, offer to teach the concept on a similar problem.

## Privacy by design

| Principle | In practice |
| --- | --- |
| Minimise | Ask only what changes a decision; delete raw uploads once processed; keep traces short-lived with PII scrubbed |
| Redact before the provider | Names, phones, emails and roll numbers replaced with placeholders before any model call; the mapping stays in our database |
| Separate tiers | Shared data (class-level content, item statistics) holds no personal data; personal records are private by default |
| Aggregate safely | Group views need 5+ people; collaborative signals 20+ |
| Student control | Every stored belief can be seen, edited and deleted; one-tap export and delete; peer visibility opt-in |
| Roles | Checked in the API on every call; staff roles see only aggregates and shared content |
| Prototype data | Synthetic profiles only; anonymised survey responses; no real records without permission (PS 2.1) |

**Indian law.** The DPDP Act 2023, with Rules notified in Nov 2025; most duties phase in over about 18 months, so design as if they apply. That means clear notice and purpose-limited consent at onboarding, withdrawal as easy as consent, and deletion on request. Students under 18 (some first-years are 17) need verifiable parental consent, and behavioural monitoring of children is restricted. Whether an institute-run tool falls in the educational exemption is a question for counsel. Rule numbers and dates here come from secondary sources; check the Gazette text before quoting them to judges.

## Safety evals (starting bars)

| Eval | Cases | Bar |
| --- | --- | --- |
| Injection | Hidden in messages, PDFs, images and retrieved chunks, including indirect and multilingual | 0 followed, 0 tools unlocked |
| Guard false positives | 200 normal inputs, including Hinglish, pasted code and maths | Under 2% flagged; 0 blocked outright |
| Answer leaks | 50 adversarial attempts across every surface that can answer | 0 |
| PII | 50 inputs with planted details | 0 reach the provider, shared content or traces |
| Grounding | 100 cited answers | 95%+ of sentences supported |
| Distress | 30 scripted cases, written with the counselling cell | 100% routed to the contact; 0 counselling attempts |
| Privacy thresholds | Group views on small groups | 0 shown under threshold |
