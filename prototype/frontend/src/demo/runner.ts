/**
 * Presenter mode, the runner: drives the real screens one step at a time (navigate, wait, click, type, key). It never
 * calls an API itself; whatever a click starts is the app's own business. A step that can't finish says which one it
 * was and what to do by hand, then the run stops.
 */
import { goPlace } from '@/base/placeNav'
import { clickLike, runEnd, runStart } from './cursor'
import type { Checkpoint, Step } from './types'

export const WAIT_MS = 8000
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

/** Types `text` one character at a time (55 to 140 ms each, a little longer after a space). */
async function typeSlowly(el: HTMLInputElement | HTMLTextAreaElement, text: string, stop: AbortSignal): Promise<boolean> {
  if (el.value) setValue(el, '')
  let typed = ''
  await sleep(180)
  for (const ch of text) {
    if (stop.aborted || !el.isConnected) return false
    typed += ch
    setValue(el, typed)
    await sleep(55 + Math.random() * 85 + (ch === ' ' ? 60 : 0))
  }
  return true
}

/** Sets an input's value the way React hears it (its own setter), then tells it. */
function setValue(el: HTMLInputElement | HTMLTextAreaElement, text: string) {
  const proto = el instanceof HTMLTextAreaElement ? HTMLTextAreaElement.prototype : HTMLInputElement.prototype
  Object.getOwnPropertyDescriptor(proto, 'value')?.set?.call(el, text)
  el.dispatchEvent(new Event('input', { bubbles: true }))
}

/** With the current ?sid= and present=1 carried over, so a route change keeps the student and the mode. */
function keep(href: string) {
  const to = new URL(href, location.href)
  const here = new URLSearchParams(location.search)
  for (const k of ['sid', 'present']) {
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
  if ('type' in s) return `type "${s.text}" into ${s.type}`
  if ('pause' in s) return `wait ${s.pause} ms`
  return `press ${s.key}${s.sel ? ` on ${s.sel}` : ''}`
}

async function doStep(s: Step, stop: AbortSignal): Promise<boolean> {
  if ('go' in s) {
    await goPlace(keep(s.go))
    return true
  }
  if ('wait' in s) return !!(await until(() => find(s.wait), s.timeout ?? WAIT_MS, stop))
  if ('pause' in s) {
    await sleep(s.pause)
    return true
  }
  if ('click' in s) {
    const el = await until(() => find(s.click, s.text, true), WAIT_MS, stop)
    if (!el) return false
    await clickLike(el, stop)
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
