/**
 * The Arena's record (the home's four reads), kept in memory per student. The Arena shows the last one at once and
 * refreshes it in the background, so the page never sits on "Reading your record" after the first read; `warmRecord`
 * lets another page (Presenter mode) read it ahead of time, so even the first visit is instant.
 */
import { sid } from '@/api/client'
import { studentToday } from '@/api/student-clock'
import { loadCards, loadHome, loadSemester, type ApiHome } from './api'

let last: { sid: string; at: number; home: ApiHome } | null = null
let pending: { sid: string; p: Promise<ApiHome> } | null = null

/** Reads the record from the server (one read at a time per student) and keeps it. */
export function readRecord(): Promise<ApiHome> {
  const id = sid()
  if (pending && pending.sid === id) return pending.p
  const p = Promise.all([loadHome(), loadCards().catch(() => ({})), loadSemester().catch(() => ({ goalName: null, courses: [] })), studentToday().catch(() => undefined)])
    .then(([h, cards, sem, today]) => {
      const home: ApiHome = { ...h, cards, ...sem, today }
      last = { sid: id, at: Date.now(), home }
      return home
    })
    .finally(() => { if (pending?.p === p) pending = null })
  pending = { sid: id, p }
  return p
}

/** The last record read for the current student, or null. */
export const cachedRecord = (): ApiHome | null => (last && last.sid === sid() ? last.home : null)

/** Reads the record ahead of time unless a fresh one (under 30 s old) is already kept. Never throws. */
export function warmRecord() {
  if (last && last.sid === sid() && Date.now() - last.at < 30000) return
  readRecord().catch(() => {})
}
