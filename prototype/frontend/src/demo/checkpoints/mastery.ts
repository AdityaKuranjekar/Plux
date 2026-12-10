import type { Checkpoint } from '../types'

/**
 * Mastery -> card. After a reset N01 has already practised "Properties of trees" on the Arena's trees desk
 * (backend demo_history.py, NEAR_PROOF): the loop is waiting with its one certifying question, so a single right
 * answer proves the topic. That question is always the same, because a certifying check is drawn from the topic's
 * held-back family, which is fixed by a hash: "Which formula gives det(PQ)?" (Cauchy-Binet). Its right answer is the
 * second option (index 1), so the step picks by position, never by calling the API. If the history ever leaves a
 * different question open, the answer to this step is wrong and the run stops at the reveal wait.
 */
const RIGHT_OPTION = 2 // nth-child (1-based): option B, the sum over r-element subsets Z of det(P_Z)det(Q_Z)

export const mastery: Checkpoint = {
  id: 'mastery',
  title: 'Mastery: the card turns over',
  say: 'This is how mastery works. They’ve practised properties of trees before. One more right answer on a different question… and it’s proven. The card turns over. Proof, not a tick box.',
  point: ['The trees desk: one question left before proof', 'The right answer, then Check', 'The card turning over (“Proven”)', 'Cards: the same card at the front, foiled'],
  steps: [
    // the Arena reads its room from a hash change, so land on the Arena first, then open the desk
    { go: '/arena?sid=N01' },
    { pause: 1500 },
    { go: '/arena?sid=N01#arena/practice/trees' },
    { wait: '.ar1-opts [data-row]', timeout: 30000 },
    { pause: 1200 },
    { click: `.ar1-opts [data-row]:nth-child(${RIGHT_OPTION})` },
    { pause: 600 },
    { click: '[data-demo="desk-check"]' },
    { wait: '[data-demo="proven-reveal"]', timeout: 20000 },
    { pause: 2000 },
    { click: '[data-demo="proven-open"]' },
    { pause: 2500 },
    { go: '/cards?sid=N01' },
    { wait: '[data-demo="card-hero"][data-proof="proven"]', timeout: 20000 },
  ],
}
