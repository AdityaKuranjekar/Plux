# Plux live demo: the script (5 minutes, after the 7-minute pitch)

Student: **N01** the whole way (mechanical, third semester, wants to be a software engineer). Codes only, no names.
App: `plux-demo` from `demo-presentation/`, web http://127.0.0.1:3200, API 8201. Start at `http://127.0.0.1:3200/today?sid=N01&present=1` and press Enter once for each part (9 Enters). Shift+N opens the notes window with these lines and a clock. Or start at `http://127.0.0.1:3200/demo` (onboarding name box, N01 locked for every page). While a stop runs the trackpad is locked out; press Q to take the mouse yourself.

Built from Vinay's walkthrough (11 Dec), cut to fit 5 minutes, with Board and a short Admin part added. Lines are short and in his way of talking.

---

## The script

### Enter 1 · Onboarding (0:00 to 0:50)
- "Okay, so let's go through the onboarding. This is N01, mechanical, third semester, and wants to be a software engineer."
- "They're confident in programming, so they prove it. Three questions, three right, and Plux records it."
- "Then the goal, the branch, the courses they've done, and the CGPA."
- "They pick the warm voice." (let it play)
- "And now Plux builds the plan." (the steps tick off)

### Enter 2 · Today (0:50 to 1:15)
- "So this is Today. Tonight's step comes in two sizes, 5 minutes or 30, whatever time they have."
- "Scroll down. Waiting on you: one tap and it's on the plan. And This week shows how far they've got."

### Enter 3 · Plan (1:15 to 1:50)
- "Now the plan page. The plan for today. Zoom out to the week, what to do each day. Out again to the semester, and the whole degree, with the goal and the CPI runway."
- "And History: how the plan started, and how it changed with what they did."

### Enter 4 · Arena: trees proven, the card (2:00 to 2:45)
- "So this is the Arena, where they practise for the role itself. Trees is one question away from proven."
- "They pick the answer and check it, and there's the answer with the working." (pause) "That makes it proven, so they've got a new card: tap it, tear the pack, turn the card over, and keep it. And back to the Arena."

### Enter 5 · Studio: mental maths, the design canvas (2:45 to 3:25)
- "And at the bottom, the Studio. A mental maths sprint, for speed on the basics."
- "And the design canvas, where they fix a real screen. The body text is too faint to read, so they pick a darker grey, and code measures it: that one passes. The other fixes aren't done yet, so they keep fixing." (It goes back to the Arena by itself.)

### Enter 6 · Notebook (3:25 to 3:45)
- "Now the Notebook. Everything they kept is here, and a one-page note for the exam, ready to download."
- "It keeps every mistake: open one, and there's the question, a try-again, and the worked solution."

### Enter 7 · Board (3:45 to 4:00)
- "And this is the Board, where Plux teaches out loud. They pick Data structures, then search trees, and Plux draws the tree and asks them straight away."
- (It taps Board in the top bar, picks Data structures, then Search trees, and stops there while Plux talks. Press Enter when the voice is done: that opens Admin.)

### Enter 8 · Admin: three students, then the reset (4:00 to 4:45)
- "So this is the admin side, where we tested Adobe's cases on the three students. For N01, the CGPA goes from 7.4 to 7.6, and the plan changes with it."
- "For C011, we cut the hours they can give each week. And for S037, we ask for something impossible, so Plux says no, names the rule, and shows the nearest plan that works. And here's the reset, which puts everyone back."

### Enter 9 · Close (4:45 to 5:00)
- "So that's Plux. It starts from the student, makes them prove it, and keeps the plan honest. Ask us to show you anything."

---

## Cut from the raw walkthrough to fit (all ready as spares if a judge asks)
- Onboarding: "agree and continue" and the rapid check (the screen still shows them, just not narrated).
- Today: hovering on Practise, and the pack tear (the tear still happens in Mastery, so it's shown once).
- Plan: the Every card sheet.
- Studio: the mental maths round and the Sheet hand-in (named in one line only).
- Notebook: retry, and opening the download.
- You page: cut. Spare stop ready.
- Goal switch by the agent, and the Admin refusal ("says no, names the rule"): spares.

---

## What we visit (for the team)

| # | Screen | What we show | Time | Status | Add or stress? |
|---|---|---|---|---|---|
| 1 | Onboarding | Prove programming (3 of 3), goal, branch, courses, CGPA, warm voice, plan being built | 0:50 | Works. Warm voice and plan-building steps added 11 Dec; check after rebuild | Stress "prove before plan" |
| 2 | Today | 5 or 30 min step, Waiting on you (add to plan), This week | 0:25 | Works | Quick |
| 3 | Plan | Today, Week, Semester, Degree (goal, CPI runway), History | 0:35 | Works | History shows the plan has changed before |
| 4 | Arena | Roles, Practice: your plan, answer, check, hint, hint, answer | 0:25 | Works | Right or wrong first answer depends on the question |
| 5 | Mastery | Trees proven, pack torn, card turned, kept, summary | 0:30 | Works after a reset | The wow moment: keep the pause |
| 6 | Studio | Canvas: fix, hand in, pass / not pass | 0:25 | Works | Most visual room |
| 7 | Notebook | Mistakes, last answer, right answer, worked solution, one-page note | 0:20 | Works with history loaded | Check N01 has a mistake to show |
| 8 | Board | Data structures → Search trees, the tree and Plux's first line, then on to Admin | 0:15 | Works (headless, 11 Dec): line plays as the tree appears | The line is made ahead during the Notebook stop |
| 9 | Admin | The cases, one edit (hours 8 to 4), what changed, the smaller week | 0:45 | **Not done yet** (skim only) | This is our "plan adapts" proof now |
| - | You, goal switch, refusal | Spares | - | Ready | Team call: does You deserve 15 s over Notebook? |

---

## Notes

- **To-do:** on Today, in the **Waiting on you** column (+ / Add to plan, Skip). The "Add your own" box is hidden in the demo build (flag `NEXT_PUBLIC_DEMO_HIDE_UNBUILT=1` in `docker-compose.yml` and `frontend/Dockerfile`) because what you type there isn't saved yet; build with `0` to show it.
- **Admin order matters:** the hours edit is the last change of the run, so it doesn't change anything shown earlier. Reset before the next rehearsal.
- **Back to the start state:** `POST http://127.0.0.1:8201/api/admin/reset` (3 to 6 min). Then use a fresh browser window, because Today keeps some taps in the browser.
- **Arena "Reading your record":** fixed in code; it shows the last record at once, and Presenter mode loads it ahead. Needs a rebuild.
- **Not wired yet (you narrate over the page):** in Notebook, opening a mistake and the download. Practice: your plan picks the first answer; if it's right, the hint steps are skipped.
- **Steps that skip instead of stalling:** Today's hovers and to-do, the hints, the card turn, the CPI runway sheet.
- **Not run yet:** all of this needs the web image rebuilt (Docker was down) and one rehearsal to fix any step that stops.
- **Sound:** volume up, room audio in. Browsers block sound until a key press, so start with Enter.
