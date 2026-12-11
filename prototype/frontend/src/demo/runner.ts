/**
 * Presenter mode, the runner: drives the real screens one step at a time (navigate, wait, click, type, key). It never
 * calls an API itself; whatever a click starts is the app's own business. A step that can't finish says which one it
 * was and what to do by hand, then the run stops.
 */
import { goPlace } from '@/base/placeNav'
import { openAgent } from '@/agent/agent'
import { clickLike, hoverLike, pointAt, runEnd, runStart, typeLike } from './cursor'
import type { Checkpoint, Step } from './types'

export const WAIT_MS = 8000
/** How long an optional step looks before it is skipped. */
const OPTIONAL_MS = 2500
const POLL_MS = 100

export type RunResult = { ok: true } | { ok: false; at: number; hint: string }

const sleep = (ms: number) => new Promise<void>((r) => setTimeout(r, ms))

const visible = (el: Element) => {
  if (!el.isConnected || el.getClientRects().length === 0) return false
  const s = getComputedStyle(el)
  return s.visibility !== 'hidden' && s.display !== 'none'
}

/** The first visible element matching `sel` (and holding `text`, if asked). `ready` also wants it enabled. */
function find(sel: string, text?: string, ready = false): HTMLElement | null {
  for (const el of document.querySelectorAll<HTMLElement>(sel)) {
    if (!visible(el)) continue
    if (text && !(el.textContent ?? '').includes(text)) continue
    if (ready && (el as HTMLButtonElement).disabled) continue
    return el
  }
  return null
}

async function until<T>(look: () => T | null, ms: number, stop: AbortSignal): Promise<T | null> {
  const t0 = performance.now()
  for (;;) {
    if (stop.aborted) return null
    const got = look()
    if (got) return got
    if (performance.now() - t0 > ms) return null
    await sleep(POLL_MS)
  }
}

/** Types like a person: the hand model's typing (cursor.ts typeLike, numbers in style.ts). */
const typeSlowly = (el: HTMLInputElement | HTMLTextAreaElement, text: string, stop: AbortSignal) => typeLike(el, text, stop)

/** With the current ?sid= and present=1 carried over, so a route change keeps the student and the mode. */
function keep(href: string) {
  const to = new URL(href, location.href)
  const here = new URLSearchParams(location.search)
  /* plain links on stage (11 Dec): with the /demo pin every page is N01 already, so ?sid= isn't carried */
  let pinned = false
  try { pinned = !!localStorage.getItem('plux.pin') } catch { /* storage blocked */ }
  for (const k of pinned ? ['present'] : ['sid', 'present']) {
    const v = here.get(k)
    if (v && !to.searchParams.has(k)) to.searchParams.set(k, v)
  }
  return to.pathname + to.search + to.hash
}

/** What a person should do by hand when this step stalls. */
export function handHint(s: Step): string {
  if ('go' in s) return `open ${s.go}`
  if ('wait' in s) return `wait for ${s.wait}`
  if ('click' in s) return `click ${s.text ? `"${s.text}"` : s.click}`
  if ('hover' in s) return `point at ${s.text ? `"${s.text}"` : s.hover}`
  if ('type' in s) return `type "${s.text}" into ${s.type}`
  if ('pause' in s) return `wait ${s.pause} ms`
  if ('warm' in s) return 'nothing (a voice warm-up)'
  if ('ask' in s) return `ask Plux "${s.ask}"`
  if ('select' in s) return `pick "${s.value}" in ${s.select}`
  if ('pickAnswer' in s) return `pick the option the answer names`
  return `press ${s.key}${s.sel ? ` on ${s.sel}` : ''}`
}

const SEND = '.ag-side .cht-key[aria-label="Send"]'

/** Before a route change: if the top nav has a tab for where we're going, the pointer goes and taps it, so the room
 *  sees a hand change page. The route change itself is still goPlace (it keeps ?sid= and the exact view). A room
 *  inside the Arena (#arena/...) has no tab, so nothing is tapped. */
async function navTap(href: string, stop: AbortSignal) {
  const to = new URL(href, location.href)
  if (to.hash.startsWith('#arena/')) return
  const page = to.hash ? to.hash.slice(1).split('/')[0]! : ''
  const tab = [...document.querySelectorAll<HTMLAnchorElement>('.mv-topnav a[href]')].find((a) => {
    const u = new URL(a.getAttribute('href') ?? '', location.href)
    if (page) return u.hash.slice(1).split('/')[0] === page || u.pathname === `/${page}`
    return u.pathname === to.pathname
  })
  if (tab && visible(tab)) await pointAt(tab, true, stop)
}

/** Opens the Plux chat, types the message and presses Send, as a student would. */
async function askPlux(text: string, stop: AbortSignal): Promise<boolean> {
  openAgent()
  const field = await until(() => find('#ag-input'), WAIT_MS, stop)
  if (!field || !(field instanceof HTMLTextAreaElement)) return false
  await clickLike(field, stop)
  if (stop.aborted) return false
  field.focus()
  if (!(await typeSlowly(field, text, stop))) return false
  await sleep(350)
  const send = await until(() => find(SEND, undefined, true), WAIT_MS, stop)
  if (!send) return false
  await clickLike(send, stop)
  return !stop.aborted
}

/** Picks an option in a <select> the way React hears it. */
function pick(el: HTMLSelectElement, value: string) {
  Object.getOwnPropertyDescriptor(HTMLSelectElement.prototype, 'value')?.set?.call(el, value)
  el.dispatchEvent(new Event('change', { bubbles: true }))
}

async function doStep(s: Step, stop: AbortSignal): Promise<boolean> {
  if ('go' in s) {
    await navTap(s.go, stop)
    if (stop.aborted) return false
    if (s.reload && new URL(keep(s.go), location.href).href !== location.href) {
      const to = new URL(keep(s.go), location.href)
      const hashOnly = to.pathname === location.pathname && to.search === location.search
      location.assign(to.href) // the page reloads; Presenter picks the run up after this step
      if (hashOnly) location.reload() // only the hash changed (/mvp#board → /mvp#admin): no load on its own, so force one
      await sleep(15000)
      return false
    }
    await goPlace(keep(s.go))
    return true
  }
  if ('wait' in s) {
    const got = !!(await until(() => find(s.wait, s.text), s.optional ? Math.min(s.timeout ?? OPTIONAL_MS, OPTIONAL_MS * 4) : s.timeout ?? WAIT_MS, stop))
    return got || (!!s.optional && !stop.aborted)
  }
  if ('pause' in s) {
    await sleep(s.pause)
    return true
  }
  if ('warm' in s) {
    // Admin > Speech lab's say: the voice container keeps what it makes, so the Board's line later plays from its cache.
    // The body is read to the end (the container caches only a finished line); never awaited, never fails the run.
    void fetch('/api/admin/speech/say', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ engine: 'supertonic', text: s.warm }) })
      .then((r) => r.arrayBuffer())
      .catch(() => {})
    return true
  }
  if ('click' in s) {
    const el = await until(() => find(s.click, s.text, true), s.optional ? OPTIONAL_MS : WAIT_MS, stop)
    if (!el) return !!s.optional && !stop.aborted
    await clickLike(el, stop)
    return !stop.aborted
  }
  if ('hover' in s) {
    const el = await until(() => find(s.hover, s.text), s.optional ? OPTIONAL_MS : WAIT_MS, stop)
    if (!el) return !!s.optional && !stop.aborted
    await hoverLike(el, stop)
    return !stop.aborted
  }
  if ('type' in s) {
    const el = await until(() => find(s.type), WAIT_MS, stop)
    if (!el || !(el instanceof HTMLInputElement || el instanceof HTMLTextAreaElement)) return false
    await clickLike(el, stop) // point at the field and click it, as a person would
    if (stop.aborted) return false
    el.focus()
    return typeSlowly(el, s.text, stop)
  }
  if ('ask' in s) return askPlux(s.ask, stop)
  if ('pickAnswer' in s) {
    /* the option whose words the revealed answer shares most (the answer slip quotes it, or works to it) */
    const words = (t: string) => new Set(t.toLowerCase().replace(/[^a-z0-9.]+/g, ' ').split(' ').filter((w) => w.length > 1))
    const said = words(document.querySelector(s.from)?.textContent ?? '')
    const rows = [...document.querySelectorAll<HTMLElement>(s.pickAnswer)].filter(visible)
    let best: HTMLElement | null = null
    let score = -1
    for (const r of rows) {
      const w = [...words(r.textContent ?? '')]
      const k = w.length ? w.filter((x) => said.has(x)).length / w.length : 0
      if (k > score) { score = k; best = r }
    }
    if (!best) return !!s.optional && !stop.aborted
    await clickLike(best, stop)
    return !stop.aborted
  }
  if ('select' in s) {
    const el = await until(() => find(s.select, undefined, true), WAIT_MS, stop)
    if (!el || !(el instanceof HTMLSelectElement) || ![...el.options].some((o) => o.value === s.value)) return false
    await clickLike(el, stop)
    if (stop.aborted) return false
    pick(el, s.value)
    return true
  }
  const el = s.sel ? await until(() => find(s.sel!), WAIT_MS, stop) : document.activeElement ?? document.body
  if (!el) return false
  el.dispatchEvent(new KeyboardEvent('keydown', { key: s.key, bubbles: true, cancelable: true }))
  return true
}

/** A sheet or dialog left open by the last checkpoint is closed the way a person would: Escape (up to three deep). */
async function closeSheets() {
  for (let n = 0; n < 3 && document.querySelector('dialog[open], [aria-modal="true"]'); n++) {
    const at = document.activeElement ?? document.body
    at.dispatchEvent(new KeyboardEvent('keydown', { key: 'Escape', bubbles: true, cancelable: true }))
    await sleep(350)
  }
}

/** Runs a checkpoint's steps in order; stops at the first one that fails. `onStep` reports the step now running. */
export async function runCheckpoint(cp: Checkpoint, stop: AbortSignal, onStep?: (i: number, of: number) => void, from = 0): Promise<RunResult> {
  runStart() // the real cursor is hidden while the drawn one works
  try {
    await closeSheets()
    for (let i = from; i < cp.steps.length; i++) {
      const s = cp.steps[i]!
      onStep?.(i + 1, cp.steps.length)
      let ok = false
      try {
        ok = await doStep(s, stop)
      } catch {
        ok = false
      }
      if (stop.aborted) return { ok: false, at: i, hint: 'stopped' }
      if (!ok) return { ok: false, at: i, hint: handHint(s) }
    }
    return { ok: true }
  } finally {
    runEnd()
  }
}
