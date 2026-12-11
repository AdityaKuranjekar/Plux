import type { Checkpoint, Step } from '../types'

/**
 * Mastery -> card. After a reset N01 has already practised "Properties of trees" on the Arena's trees desk
 * (backend demo_history.py, NEAR_PROOF): the loop is waiting with its one certifying question, so a single right
 * answer proves the topic. That question is always the same, because a certifying check is drawn from the topic's
 * held-back family, which is fixed by a hash: "Which formula gives det(PQ)?" (Cauchy-Binet). Its right answer is the
 * second option (index 1), so the step picks by position, never by calling the API. If the history ever leaves a
 * different question open, the answer to this step is wrong and the run stops at the reveal wait.
 * Then the proof opens its pack: tear, turn the card over, keep it; then the desk's summary.
 */
export const RIGHT_OPTION = 2 // nth-child (1-based): option B, the sum over r-element subsets Z of det(P_Z)det(Q_Z)

/** A pack on screen: tear it (a click on the pack plays the tear, the keyboard's way), turn the card over, keep it. */
export const tearTurnKeep = (optional = false): Step[] => [
  { wait: '.pk-hit', timeout: 10000, optional },
  { pause: 1200 },
  { click: '.pk-hit', optional },
  { wait: '.kp-reveal', timeout: 10000, optional },
  { pause: 1600 },
  { click: '.kp-reveal-card [aria-label*="turn over"], .kp-reveal-card canvas, .kp-reveal-card img', optional: true },
  { pause: 2000 },
  { click: '.kp-reveal-done', optional },
  { pause: 900 },
]

export const mastery: Checkpoint = {
  id: 'mastery',
  title: 'Mastery, the card, the summary · 2:30 to 3:00',
  say: 'And this is the last check on trees… (card turns, pause) proven. That’s how a skill counts. And they’ve got a new card: tap it, tear the pack, turn the card over, and keep it. And back to the Arena.',
  point: ['The trees desk: one question from proof', 'Right answer, Check', '“You’ve got a new card”: tap it, tear, turn, keep', 'Back to the Arena'],
  steps: [
    // the Arena reads its room from a hash change, so land on the Arena first, then open the desk
    { go: '/arena' },
    { pause: 1000 },
    { go: '/arena#arena/practice/trees' },
    { wait: '.ar1-opts [data-row]', timeout: 30000 },
    { pause: 1200 },
    { click: `.ar1-opts [data-row]:nth-child(${RIGHT_OPTION})` },
    { pause: 600 },
    { click: '[data-demo="desk-check"]' },
    // proven: a toast says a new card came in; tap it and the pack opens (tear, turn, keep)
    { wait: '[data-demo="proven-open"]', timeout: 20000 },
    { pause: 1400 },
    { click: '[data-demo="proven-open"]' },
    ...tearTurnKeep(),
    // one question only (11 Dec): no "Next question"; leave the desk and back to the Arena
    { click: 'button.pill.small.ghosted', text: 'Leave', optional: true },
    { pause: 600 },
    { go: '/arena' },
    { pause: 1200 },
  ],
}
