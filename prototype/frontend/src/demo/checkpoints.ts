/**
 * The checkpoints of the 5-minute demo, for student N01 (inter-iit/demo-script-v3.md, the team walkthrough of 11 Dec).
 * Enter runs one checkpoint's steps and stops; the presenter says the `say` line. Each title carries its target time.
 * Order: onboarding, Today, Plan, Arena (trees proven, the card), Studio, Notebook, Board, Admin, close.
 * Selectors are the data-demo hooks where there is one. Steps marked `optional` are skipped, not stalled on, when
 * the thing isn't on screen (a pack not ready yet, a sheet hidden in the demo build).
 */
import type { Checkpoint, Step } from './types'
import { RIGHT_OPTION, tearTurnKeep } from './checkpoints/mastery'

const SID = 'N01'

/** Prove it on Foundations of Programming. The replay (replay_of N01) asks the same questions in the same order, and
 *  the test adapts, so these are the right answers along the all-right path (checked on 10 Dec, three runs). */
export const PROVE_PICKS = ['k=38', '6', '100']

const opt = (v: string) => ({ click: `[data-demo="diag-opt"][data-opt="${v}"]` })
// the replay plays every onboarding step first, so the first question can take over a minute to come up
const prove = (v: string, timeout = 30000): Step[] => [{ wait: `[data-demo="diag-opt"][data-opt="${v}"]`, timeout }, { pause: 900 }, opt(v)]

const admin = '/mvp#admin'
const arena = '/arena'
/** A Studio or Arena room: the Arena reads its room from a hash change, so land on the Arena first, then open it. */
const room = (hash: string, sel: string, stay = 3500): Step[] => [{ go: `${arena}#${hash}` }, { wait: sel, timeout: 20000 }, { pause: stay }]
const openAdmin: Step[] = [
  { go: admin, reload: true },
  { wait: `[data-demo="person-${SID}"]`, timeout: 20000 },
  { click: `[data-demo="person-${SID}"]` },
]
/** One of Plan's four zoom levels. */
const dist = (d: 'today' | 'week' | 'semester' | 'degree', stay: number): Step[] => [{ click: `[data-demo="plan-dist-${d}"]` }, { pause: stay }]
/** One of Plan's side sheets: open it, let it be read, close it. */
const sheet = (sel: string, stay: number, text?: string): Step[] => [{ click: sel, text, optional: true }, { pause: stay }, { key: 'Escape' }, { pause: 500 }]

export const checkpoints: Checkpoint[] = [
  {
    id: 'onboarding',
    title: 'Onboarding · 0:00 to 1:15',
    say: 'Okay, so let’s go through the onboarding. This is N01, mechanical, third semester, and wants to be a software engineer. They’re confident in programming, so they prove it. Three questions, three right, and Plux records it. Then the goal, the branch, the courses they’ve done, and the CGPA. They pick the warm voice. (let it play) And now Plux builds the plan.',
    point: ['Prove it: 3 of 3', 'Goal, branch, courses, CGPA', 'Warm voice (let it play)', 'Build the plan: the steps tick off'],
    steps: [
      // /demo opens here, on the name box; the run types N01 as the name and sends it, which starts N01's replay
      { go: '/onboarding' },
      { wait: 'form.v2-composer:not([data-off]) #v2-say', timeout: 30000 },
      { pause: 500 },
      { type: '#v2-say', text: SID },
      { pause: 600 },
      { click: '.v4-hero-key' },
      ...prove(PROVE_PICKS[0]!, 150000),
      ...prove(PROVE_PICKS[1]!),
      ...prove(PROVE_PICKS[2]!),
      // the results show, then the plan is built and the flow sweeps into Today by itself
      { wait: '.td-page', timeout: 90000 },
    ],
  },
  {
    id: 'today',
    title: 'Today · 1:15 to 1:35',
    say: 'So this is Today. Tonight’s step comes in two sizes, 5 minutes or 30, whatever time they have. Scroll down. Waiting on you: one tap and it’s on the plan. And This week shows how far they’ve got.',
    point: ['5 min / 30 min', 'Waiting on you: + Add to plan', 'This week'],
    steps: [
      { go: '/today' },
      { wait: '.td-t', timeout: 15000 },
      { pause: 600 },
      { hover: '.td-time .ui-seg-item', text: '5 min', optional: true },
      { pause: 800 },
      { hover: '.td-time .ui-seg-item', text: '30 min', optional: true },
      { pause: 1000 },
      { hover: '#td-wait' }, // scrolls down to Waiting on you
      { pause: 700 },
      { click: '[data-demo="todo-add"]', optional: true },
      { pause: 1000 },
      { hover: '#td-week' },
      { pause: 1500 },
    ],
  },
  {
    id: 'plan',
    title: 'Plan · 1:35 to 2:00',
    say: 'Now the plan page. The plan for today. Zoom out to the week, what to do each day. Out again to the semester, and the whole degree, with the goal. And History: how the plan started, and how it changed with what they did.',
    point: ['Today', 'Week', 'Semester', 'Degree: the goal', 'History'],
    steps: [
      { go: '/plan' },
      { wait: '[data-demo="plan-dist-today"]', timeout: 15000 },
      ...dist('today', 1800),
      ...dist('week', 2500),
      ...dist('semester', 1800),
      ...dist('degree', 1800),
      ...sheet('[data-demo="plan-off-history"]', 3000),
    ],
  },
  {
    id: 'arena',
    title: 'Arena: the last check on trees, the card · 2:00 to 2:45',
    say: 'So this is the Arena, where they practise for the role itself. Trees is one question away from proven. They pick the answer and check it, and there’s the answer with the working. That makes it proven, so they’ve got a new card: tap it, tear the pack, turn the card over, and keep it. And back to the Arena.',
    point: ['The Arena', 'Trees: one question from proof', 'Pick, Check: the answer and the working', '“You’ve got a new card”: tear, turn, keep', 'Back to the Arena'],
    steps: [
      // one visit (11 Dec): land on the Arena, open the trees desk, answer its one certifying question. N01's history
      // leaves trees one right answer from proof (checkpoints/mastery.ts), so the answer is anchored by position.
      // No hints here: a hinted answer is logged as hinted and might not prove it.
      { go: arena },
      { pause: 2200 },
      { go: `${arena}#arena/practice/trees` },
      { wait: '.ar1-opts [data-row]', timeout: 30000 },
      { pause: 1800 },
      { click: `.ar1-opts [data-row]:nth-child(${RIGHT_OPTION})` },
      { pause: 800 },
      { click: '[data-demo="desk-check"]' },
      // the answer shows: the right option marked, the working under it
      { wait: '.ar1-opts [data-mark="right"]', timeout: 15000, optional: true },
      { pause: 2200 },
      // proven: the toast says a new card came in; tap it, and the pack opens (tear, turn, keep)
      { wait: '[data-demo="proven-open"]', timeout: 20000 },
      { pause: 1200 },
      { click: '[data-demo="proven-open"]' },
      ...tearTurnKeep(),
      // back on the question that was answered, then the back button to the Arena
      { pause: 1800 },
      { click: 'button.pill.small.ghosted', text: 'Back to Arena', optional: true },
      { click: 'button.pill.small.ghosted', text: 'Leave', optional: true },
      { wait: '.ar1-studio', timeout: 15000 },
      { pause: 1200 },
    ],
  },
  {
    id: 'studio',
    title: 'Studio: mental maths, the design canvas · 2:45 to 3:25',
    say: 'And at the bottom, the Studio. A mental maths sprint, for speed on the basics. And the design canvas, where they fix a real screen. The body text is too faint to read, so they pick a darker grey, and code measures it: that one passes. The other fixes aren’t done yet, so they keep fixing.',
    point: ['Studio, at the bottom', 'Mental maths sprint', 'Canvas: body text too faint, pick the darker grey', 'Hand it in: one passes, Keep fixing'],
    steps: [
      // from the Arena the last stop ended on: down to the Studio strip, the mental maths tile
      { hover: '.ar1-studio', optional: true },
      { pause: 1500 },
      { click: '.ar1-tool[href="#arena/studio/game"]' },
      { wait: '.gm1-room', timeout: 20000 },
      { pause: 5000 },
      { go: arena },
      { wait: '.ar1-studio', timeout: 15000 },
      { pause: 1000 },
      // then the design tile: the canvas opens on the body text, too faint to read; pick the darker grey (7 : 1)
      { hover: '.ar1-studio', optional: true },
      { pause: 1200 },
      { click: '.ar1-tool[href="#arena/studio/canvas"]' },
      { wait: '.ar1-room button.pill', timeout: 20000 },
      { pause: 2500 },
      { click: 'button', text: '#595959', optional: true },
      { pause: 1500 },
      { click: '.ar1-room button.pill', text: 'Hand it in' },
      { wait: 'button', text: 'Keep fixing', timeout: 20000 },
      { pause: 3000 },
      // done with the canvas: its own Back to Arena button
      { click: 'button.pill.small.ghosted', text: 'Back to Arena' },
      { wait: '.ar1-studio', timeout: 15000 },
      { pause: 800 },
    ],
  },
  {
    id: 'notebook',
    title: 'Notebook · 3:25 to 3:45',
    say: 'Now the Notebook. Everything they kept is here, and a one-page note for the exam, ready to download. It keeps every mistake: open one, and there’s the question, a try-again, and the worked solution.',
    point: ['Download my notebook', 'A mistake', 'Try it again, the worked solution'],
    steps: [
      // the Board's opening line, made now so it plays the moment the tree is drawn (the backend's _open_line says
      // "Okay, <lesson>. <its first question>"; this is its spoken form)
      { warm: 'Okay, BST search and insert. Where does seven go?' },
      { go: '/notebook' }, // the cursor taps Notebook in the top bar
      { wait: 'button.an-log-row', timeout: 15000 },
      { pause: 1500 },
      { hover: 'button.pill', text: 'Download my notebook', optional: true },
      { pause: 2000 },
      // a mistake: the reader opens on it, then its worked solution
      { click: 'button.an-log-row', text: 'Mistake', optional: true },
      { wait: 'button', text: 'Worked solution', timeout: 10000, optional: true },
      { pause: 2000 },
      { click: 'button', text: 'Worked solution', optional: true },
      { pause: 4000 },
    ],
  },
  {
    id: 'board',
    title: 'Board · 3:45 to 4:00',
    say: 'And this is the Board, where Plux teaches out loud. They pick Data structures, then search trees, and Plux draws the tree and asks them straight away.',
    point: ['Data structures', 'Search trees', 'The tree, the voice'],
    steps: [
      { go: '/mvp#board', reload: true }, // the cursor taps Board in the top bar; a full load, as /mvp reads its screen from the hash on arrival
      { wait: 'button', text: 'Skip', timeout: 15000, optional: true },
      { pause: 500 },
      { click: 'button', text: 'Skip', optional: true },
      { wait: '.mv-cat-g', text: 'Data structures', timeout: 15000 },
      { pause: 500 },
      { click: '.mv-cat-g', text: 'Data structures' },
      { pause: 700 },
      { click: '.mv-cat-list a', text: 'Search trees' }, // opens #board/bst
      // the tree draws and Plux says the opening line ("Okay, BST search and insert. Where does 7 go?") straight away.
      // The stop ends here on the Board, so the voice plays out; the next Enter (Admin) opens the admin page.
      { pause: 1500 },
    ],
  },
  {
    id: 'admin',
    title: 'Admin: three students, then the reset · 4:05 to 4:45',
    say: 'So this is the admin side, where we tested Adobe’s cases on the three students. For N01, the CGPA goes from 7.4 to 7.6, and the plan changes with it. For C011, we cut the hours they can give each week. And for S037, we ask for something impossible, so Plux says no, names the rule, and shows the nearest plan that works. And here’s the reset, which puts everyone back.',
    point: ['N01: CGPA 7.4 → 7.6', 'C011: hours a week cut', 'S037: an impossible limit, the refusal', 'Reset'],
    steps: [
      ...openAdmin,
      { pause: 1200 },
      // N01: CGPA
      { click: '[data-demo="case-cgpa"]' },
      { pause: 600 },
      { type: '[data-demo="case-input"]', text: '7.6' },
      { pause: 400 },
      { click: '[data-demo="case-go"]' },
      { wait: '.adm-out', timeout: 20000 },
      { pause: 2500 },
      // C011: hours
      { click: '[data-demo="person-C011"]' },
      { pause: 1200 },
      { click: '[data-demo="case-hours"]' },
      { pause: 600 },
      { type: '[data-demo="case-input"]', text: '4' },
      { pause: 400 },
      { click: '[data-demo="case-go"]' },
      { wait: '.adm-out', timeout: 20000 },
      { pause: 2500 },
      // S037: a limit no plan can meet
      { click: '[data-demo="person-S037"]' },
      { pause: 1200 },
      { click: '[data-demo="case-blocked"]' },
      { pause: 600 },
      { type: '[data-demo="case-input"]', text: '0' },
      { pause: 400 },
      { click: '[data-demo="case-go"]' },
      { wait: '.adm-blocked', timeout: 20000, optional: true },
      { pause: 2500 },
      // the reset: shown, not pressed
      { hover: '.adm-reset button', optional: true },
      { pause: 1500 },
    ],
  },
  {
    id: 'close',
    title: 'Close · 4:45 to 5:00',
    say: 'So that’s Plux. It starts from the student, makes them prove it, and keeps the plan honest. Ask us to show you anything.',
    point: ['Your closing line, no clicking'],
    steps: [{ pause: 200 }],
  },
]

/** Ready but not in the run: cut to fit 5 minutes, for a judge who asks. */
export const spare: Checkpoint[] = [
  {
    id: 'you',
    title: 'You',
    say: 'And this is the You page, their ID card on Plux: progress, a heat map, every proof with its date, and what they can teach but haven’t proven yet.',
    point: ['ID card', 'Heat map, proofs', 'Can teach, not proven'],
    steps: [{ go: '/you' }, { wait: '.mv-topnav a.on', timeout: 15000 }, { pause: 2500 }],
  },
  {
    id: 'today-pack',
    title: 'Today: open a pack',
    say: 'And here’s a pack. Open it, tear it off, turn it over, and keep it.',
    point: ['Open, tear, turn, keep'],
    steps: [{ go: '/today' }, { wait: '.td-t', timeout: 15000 }, { click: '.td-sock-btn' }, ...tearTurnKeep()],
  },
  {
    id: 'studio-more',
    title: 'Studio: sprint and sheet',
    say: 'A mental maths sprint, and a sheet: is this customer worth it?',
    point: ['Sprint', 'Sheet'],
    steps: [{ go: arena }, { pause: 800 }, ...room('arena/studio/game', '.gm1-room', 3000), ...room('arena/studio/sheet', '.sh1-room', 3000)],
  },
  {
    id: 'goal-switch',
    title: 'Goal switch, by the agent',
    say: 'Now let’s say N01 changes their mind and wants to build a startup. They just tell Plux. Plux suggests the switch, and nothing changes until they approve.',
    point: ['The message going in', 'The “Switch your goal” card', 'Approve'],
    steps: [
      { go: '/plan' },
      { click: '[data-demo="plan-dist-semester"]' },
      { pause: 800 },
      { ask: 'I have decided I want to build my own startup instead of becoming a software engineer. Can you switch my goal to founder?' },
      { wait: '.cht-proposal[aria-label="Switch your goal"]', timeout: 40000 },
      { pause: 1500 },
      { click: '.cht-proposal .pill.accent', text: 'Approve' },
      { wait: '.cht-steps-done', timeout: 20000 },
      { pause: 1500 },
      { key: 'Escape' },
    ],
  },
  {
    id: 'admin-refusal',
    title: 'Admin: an impossible edit (refusal)',
    say: 'And this is the admin side, where we tested all of Adobe’s cases. And if something can’t work… Plux says no, names the rule, and shows the nearest plan that works.',
    point: ['The eight cases', 'Case 8', 'The refusal'],
    steps: [
      ...openAdmin,
      { pause: 2000 },
      { click: '[data-demo="case-blocked"]' },
      { pause: 800 },
      { type: '[data-demo="case-input"]', text: '0' },
      { pause: 600 },
      { click: '[data-demo="case-go"]' },
      { wait: '.adm-blocked', timeout: 20000 },
    ],
  },
]
