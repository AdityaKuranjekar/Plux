/**
 * The demo build plans for three students only (N01, C011, S037). A new student's answers are matched to the closest of
 * them, and the app opens as that one (10 Dec, product lead): no new student is saved. Goal counts most, then branch,
 * then semester. Branch, semester and goal all the same as one of them is an exact match, and the match card is skipped.
 */

export interface Seat { id: string; programme: string; semester: number; goal: string; hours: number; cgpa: number }

/** The three demo students as onboarding would have heard them (their GET /api/students rows, 10 Dec seed). */
export const SEATS: readonly Seat[] = [
  { id: 'N01', programme: 'me', semester: 3, goal: 'GOAL_SDE', hours: 8, cgpa: 7.4 },
  { id: 'C011', programme: 'econ', semester: 5, goal: 'GOAL_QUANT', hours: 5, cgpa: 7.91 },
  { id: 'S037', programme: 'cse', semester: 3, goal: 'GOAL_FOUNDER', hours: 8, cgpa: 6.94 }
]

/* a goal none of them has goes to the one whose plan is nearest: building software, building a product, or markets */
const GOAL_SEAT: Record<string, string> = {
  GOAL_SDE: 'N01', GOAL_AI: 'N01', GOAL_GATE_CS: 'N01', GOAL_HIGHER_STUDIES: 'N01',
  GOAL_FOUNDER: 'S037', GOAL_DESIGNER: 'S037',
  GOAL_QUANT: 'C011', GOAL_FINANCE: 'C011', GOAL_CIVIL_SERVICES: 'C011'
}
/* a branch none of them is in goes to the nearest kind: computing, other engineering, or not engineering */
const PROG_SEAT: Record<string, string> = { cse: 'S037', aids: 'S037', me: 'N01', other: 'N01', econ: 'C011' }

export type Same = 'goal' | 'programme' | 'semester'
export interface Match { seat: Seat; exact: boolean; same: Same[] }

export function closestSeat(a: { goal?: string | null; programme?: string | null; semester?: number | null }): Match {
  const score = (s: Seat) =>
    (a.goal === s.goal ? 4 : a.goal && GOAL_SEAT[a.goal] === s.id ? 3 : 0) +
    (a.programme === s.programme ? 2 : a.programme && PROG_SEAT[a.programme] === s.id ? 1.5 : 0) +
    (a.semester != null ? Math.max(0, 1 - Math.abs(a.semester - s.semester) / 4) : 0)
  const seat = SEATS.reduce((best, s) => (score(s) > score(best) ? s : best), SEATS[0]!)
  const same: Same[] = []
  if (a.goal === seat.goal) same.push('goal')
  if (a.programme === seat.programme) same.push('programme')
  if (a.semester === seat.semester) same.push('semester')
  return { seat, exact: same.length === 3, same }
}
