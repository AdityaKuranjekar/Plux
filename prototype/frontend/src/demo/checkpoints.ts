/**
 * The checkpoints of the 5-minute demo, for student N01 (demo-script.md). Next runs one checkpoint's steps and stops;
 * the presenter says the `say` line. Selectors are the data-demo hooks on the real buttons where there is one.
 */
import type { Checkpoint, Step } from './types'
import { mastery } from './checkpoints/mastery'

const SID = 'N01'

/** Prove it on Foundations of Programming. The replay (replay_of N01) asks the same questions in the same order, and
 *  the test adapts, so these are the right answers along the all-right path (checked on 10 Dec, three runs). */
export const PROVE_PICKS = ['k=38', '6', '100']

const opt = (v: string) => ({ click: `[data-demo="diag-opt"][data-opt="${v}"]` })
// the replay plays every onboarding step first, so the first question can take over a minute to come up
const prove = (v: string, timeout = 30000): Step[] => [{ wait: `[data-demo="diag-opt"][data-opt="${v}"]`, timeout }, { pause: 900 }, opt(v)]

const admin = `/mvp?sid=${SID}#admin`

export const checkpoints: Checkpoint[] = [
  {
    id: 'onboarding',
    title: 'Onboarding: prove it',
    say: 'This is N01. Mechanical engineering, third semester, and they want to be a software engineer. Plux doesn’t hand them a form. It reads their record, then asks them to prove one thing: programming. Three questions, three right. That’s now on their record, and the plan has already moved.',
    point: ['The chat filling itself in from N01\'s record', 'The pass card on the right: Mechanical, sem 3, software engineer', 'The three C questions, each answered right', '“Proven” and “That’s on your record now”'],
    steps: [
      { go: `/onboarding?sid=${SID}&autopilot=${SID}` },
      ...prove(PROVE_PICKS[0]!, 120000),
      ...prove(PROVE_PICKS[1]!),
      ...prove(PROVE_PICKS[2]!),
      // the results show, then the flow sweeps into Today by itself
      { wait: '.td-page', timeout: 90000 },
    ],
  },
  {
    id: 'today',
    title: 'Today: a to-do',
    say: 'This is their evening. One next step, picked for their goal. Things outside study show up here too, like this reading. Add it, and it’s on the plan.',
    point: ['Tonight\'s one step (the big title)', '“Waiting on you”: the reading to-do', 'Add to plan, then “On plan”'],
    steps: [
      { go: `/today?sid=${SID}` },
      { wait: '.td-t' },
      { pause: 800 },
      { click: '[data-demo="todo-add"]' },
      { pause: 1200 },
    ],
  },
  {
    id: 'plan-week',
    title: 'Plan: this week, History',
    say: 'The week is about eight hours, because that’s what they gave us. And here’s History. Every change says why it happened, including the proof they just gave.',
    point: ['The week\'s hours (about 8 h)', 'The day columns', 'History: “From your answers”'],
    steps: [
      { go: `/plan?sid=${SID}&d=week` },
      { click: '[data-demo="plan-dist-week"]' }, // Plan keeps the last view, so pick This week
      { wait: '[data-demo="plan-off-history"]', timeout: 15000 },
      { pause: 2500 },
      { click: '[data-demo="plan-off-history"]' },
      { pause: 1500 },
    ],
  },
  {
    id: 'plan-degree',
    title: 'Plan: semester, degree',
    say: 'Zoom out. Every semester to graduation, built toward software engineering. The degree view knows their CGPA, and what they need each semester to get there.',
    point: ['Semester view: courses by semester', 'Degree view: CGPA per semester, the cup at the end', '“0% ready, 1 of 307 topics proven”'],
    steps: [
      { go: `/plan?sid=${SID}&d=semester` },
      { click: '[data-demo="plan-dist-semester"]' },
      { pause: 2500 },
      { click: '[data-demo="plan-dist-degree"]' },
      { pause: 1500 },
    ],
  },
  {
    id: 'arena',
    title: 'Arena',
    say: 'The Arena is practice under pressure. Mock tests, interviews, desks. It remembers how they did. Last week’s OS paper went badly, so it’s back on the list.',
    point: ['“Who do you want to face?” and the list on the left', 'Played 2, the history ticker', 'The ring with Problem solving, Speed and the rest'],
    steps: [{ go: `/arena?sid=${SID}` }, { pause: 2500 }],
  },
  mastery,
  {
    id: 'notebook',
    title: 'Notebook',
    say: 'Everything they learn lands in their own notebook, grouped by when.',
    point: ['The notes grouped “Last week” / “Before that”'],
    steps: [{ go: `/notebook?sid=${SID}` }, { wait: '.mv-topnav a.on', timeout: 15000 }],
  },
  {
    id: 'admin-cgpa',
    title: 'Admin: CGPA crosses the line',
    say: 'Now the admin side. This is how we tested Adobe’s eight cases. Their CGPA goes from 7.4 to 7.6. They cross the 7.5 line, and a minor course joins the plan.',
    point: ['The three demo students on the left', 'Case 3: CGPA 7.4 → 7.6', 'Then Plan: the semester that gains a minor course'],
    steps: [
      { go: admin },
      { wait: `[data-demo="person-${SID}"]`, timeout: 20000 },
      { click: `[data-demo="person-${SID}"]` },
      { click: '[data-demo="case-cgpa"]' },
      { pause: 800 },
      { type: '[data-demo="case-input"]', text: '7.6' },
      { pause: 600 },
      { click: '[data-demo="case-go"]' },
      { wait: '.adm-out', timeout: 20000 },
      { pause: 2500 },
      { go: `/plan?sid=${SID}&d=semester` },
      { click: '[data-demo="plan-dist-semester"]' },
      { pause: 1500 },
    ],
  },
  {
    id: 'admin-blocked',
    title: 'Admin: an impossible edit',
    say: 'And if someone asks for something impossible, Plux refuses, names the rule, and shows the closest plan that works.',
    point: ['Case 8: “A limit the plan can’t meet”', 'The refusal: the rule it names', '“Nearest that works”'],
    steps: [
      { go: admin },
      { wait: `[data-demo="person-${SID}"]`, timeout: 20000 },
      { click: `[data-demo="person-${SID}"]` },
      { click: '[data-demo="case-blocked"]' },
      { pause: 800 },
      { type: '[data-demo="case-input"]', text: '0' },
      { pause: 600 },
      { click: '[data-demo="case-go"]' },
      { wait: '.adm-blocked', timeout: 20000 },
    ],
  },
  {
    id: 'close',
    title: 'Back to Today',
    say: 'One student, one evening. It knew them, made them prove it, adapted when things changed, and said no when it had to. That’s Plux.',
    point: ['Today again', 'Your closing line, no clicking'],
    steps: [{ go: `/today?sid=${SID}` }, { wait: '.td-page', timeout: 15000 }],
  },
]
