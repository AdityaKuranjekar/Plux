/**
 * Decision 4: the student app opens only the demo students. The admin console still lists every student.
 * GAP: the backend will expose these at GET /api/demo/students; until then this list is the one place to change them.
 * The lock is on in the demo build (NEXT_PUBLIC_DEMO_HIDE_UNBUILT=1, base/demoFlags.ts) so day-to-day dev can still
 * open any student.
 */
import { hideUnbuilt } from '@/base/demoFlags'

export const DEMO_STUDENTS = ['N01', 'C011', 'S037'] as const

let locked = hideUnbuilt
/** The student app is limited to DEMO_STUDENTS. */
export const demoLocked = () => locked
/** For tests only: flip the lock without a rebuild. */
export const setDemoLocked = (on: boolean) => { locked = on }

/** The student this browser just made in onboarding (set at finish, riffs/onboarding/v5/Flow.tsx): onboarding then
 *  Today, Plan and the Board is one journey, so that student is let through too; any other id stays admin-only. */
export const ONBOARDED_KEY = 'plux.onboarded'
function onboarded(): string | null {
  try { return typeof localStorage === 'undefined' ? null : localStorage.getItem(ONBOARDED_KEY) } catch { return null }
}

export const isDemoStudent = (id: string | null | undefined): boolean => !!id && ((DEMO_STUDENTS as readonly string[]).includes(id) || id === onboarded())

/** Where the lock applies: the student's places. Not onboarding, the admin console, the lab, the Studio or the wires,
 *  which pick or make students on purpose, and not the frozen prototype at '/'. */
export function isStudentPage(pathname: string, hash: string): boolean {
  if (/^\/(today|plan|arena|notebook|you|cards|onboarding)(\/|$)/.test(pathname)) return !pathname.startsWith('/onboarding')
  if (pathname === '/mvp' || pathname.startsWith('/mvp/')) return !/^#(admin|studio|todo|lab)/.test(hash)
  return false
}
