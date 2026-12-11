/**
 * Presenter mode, the synthetic mouse: a drawn arrow pointer that stays on screen for the whole demo and moves like a
 * hand. It glides to what the runner is about to click along a slight curve (quick start, slow finish, a small
 * overshoot on long moves), waits a beat, presses, clicks and rests there, drifting a little while it waits. It only
 * draws; the click itself is el.click(). The presenter moving the real mouse brings the real pointer back and hides
 * this one until the next checkpoint starts.
 */
import { HAND, SPEED, fitts, gauss, rand, shapeFor, within, type Shape } from './style'

const Z = '2147483647'
const PRESS_MS = 90 // how long the arrow takes to dip
const FLAG = 'plux.present' // Presenter.tsx sets it for the tab
const POS = 'plux.present.cursor' // where the pointer was, so a full page load doesn't make it jump

type Pt = { x: number; y: number }

const sleep = (ms: number) => new Promise<void>((r) => setTimeout(r, ms))
const clamp = (n: number, lo: number, hi: number) => Math.min(hi, Math.max(lo, n))
/** Minimum-jerk profile: how a hand speeds up and settles. */
const minJerk = (t: number) => t * t * t * (10 - 15 * t + 6 * t * t)
/** The same, with the speed peak moved to HAND.move.peakAt (a hand is fastest a little before halfway). */
const GAMMA = Math.log(0.5) / Math.log(clamp(HAND.move.peakAt, 0.2, 0.8))
const ease = (t: number) => minJerk(Math.pow(t, GAMMA))
const reduced = () => typeof matchMedia === 'function' && matchMedia('(prefers-reduced-motion: reduce)').matches
const store = {
  get: (k: string) => { try { return sessionStorage.getItem(k) } catch { return null } },
  set: (k: string, v: string) => { try { sessionStorage.setItem(k, v) } catch { /* not remembered */ } },
}

/** Presenter mode is on in this tab. */
export const presenting = () => typeof window !== 'undefined' && store.get(FLAG) === '1'

/** White arrow, dark outline; the tip sits on the element's top-left corner (viewBox starts at the tip). */
const ARROW =
  '<svg width="18" height="25" viewBox="3 2 14 19.5" style="display:block;overflow:visible" xmlns="http://www.w3.org/2000/svg">' +
  '<path d="M3 2 L3 19 L7.5 14.8 L10.4 21.5 L13 20.3 L10.1 13.8 L16 13.8 Z" fill="#fff" stroke="#111" stroke-width="1.4" stroke-linejoin="round"/></svg>'

let cur: HTMLDivElement | null = null
let drift: HTMLDivElement | null = null
let inner: HTMLDivElement | null = null
let at: Pt | null = null // where the pointer is
let hideTag: HTMLStyleElement | null = null
let listening = false
let handsOn = false // the presenter is using the real mouse
let moving = false
let drifter: ReturnType<typeof setTimeout> | undefined

function ensure(): HTMLDivElement {
  if (cur && inner && drift && cur.isConnected) return cur
  const d = document.createElement('div')
  d.setAttribute('aria-hidden', 'true')
  d.setAttribute('data-demo-cursor', '')
  Object.assign(d.style, {
    position: 'fixed', left: '0', top: '0', width: '18px', height: '25px', pointerEvents: 'none', zIndex: Z,
    opacity: '0', transition: 'opacity .3s ease', willChange: 'transform', filter: 'drop-shadow(0 2px 3px rgba(0,0,0,.4))',
  })
  const w = document.createElement('div') // the idle drift, separate from the glide so the two never fight
  w.style.transition = 'transform 1.3s ease-in-out'
  const i = document.createElement('div')
  i.style.transformOrigin = '0 0'
  i.style.transition = `transform ${PRESS_MS}ms ease-out`
  i.innerHTML = ARROW
  w.appendChild(i)
  d.appendChild(w)
  document.body.appendChild(d)
  cur = d
  drift = w
  inner = i
  if (!at) {
    try { at = JSON.parse(store.get(POS) ?? 'null') } catch { at = null }
  }
  if (!at) at = { x: innerWidth * 0.62, y: innerHeight * 0.7 }
  place(at)
  return d
}

function place(p: Pt) {
  if (cur) cur.style.transform = `translate(${p.x}px, ${p.y}px)`
}

function remember() {
  if (at) store.set(POS, JSON.stringify({ x: Math.round(at.x), y: Math.round(at.y) }))
}

function hideSystem() {
  if (!hideTag) {
    hideTag = document.createElement('style')
    hideTag.textContent = 'html, html * { cursor: none !important }'
  }
  if (!hideTag.isConnected) document.documentElement.appendChild(hideTag)
}

function showSystem() {
  hideTag?.remove()
}

function visibleNow() {
  ensure()
  if (handsOn) return
  hideSystem()
  if (cur) cur.style.opacity = '1'
  idleDrift()
}

/** While it waits, the hand isn't perfectly still: a few pixels now and then. */
function idleDrift() {
  clearTimeout(drifter)
  drifter = setTimeout(() => {
    if (!drift || !cur?.isConnected || handsOn) return
    const k = HAND.idle.driftPx
    drift.style.transform = moving || reduced() ? 'translate(0,0)' : `translate(${rand(-k, k)}px, ${rand(-k * 0.8, k * 0.8)}px)`
    idleDrift()
  }, within(HAND.idle.everyMs))
}

/* 11 Dec: while a checkpoint runs, the real mouse and trackpad are locked out. A full-screen clear shield sits over
   the page (under the drawn pointer and the presenter pill), so a stray touch can't hover, click or scroll anything,
   and the drawn pointer keeps going. Between checkpoints the real mouse works as usual (moving it brings the real
   pointer back). Q takes over by hand at any time, even mid-run: the shield goes, the real pointer comes back. The
   next checkpoint (Enter) locks it again. The runner's own clicks are el.click(), which the shield doesn't stop. */
let running = false
let manual = false // Q was pressed: the presenter has the mouse until the next checkpoint
let shield: HTMLDivElement | null = null
const block = (e: Event) => { if (e.isTrusted) { e.preventDefault(); e.stopPropagation() } }

function lock() {
  if (!running || manual || !presenting()) return unlock()
  if (!shield) {
    shield = document.createElement('div')
    shield.setAttribute('aria-hidden', 'true')
    shield.setAttribute('data-demo-shield', '')
    Object.assign(shield.style, { position: 'fixed', inset: '0', zIndex: '2147483646', background: 'transparent', cursor: 'none', touchAction: 'none' })
    for (const t of ['pointerdown', 'pointerup', 'mousedown', 'mouseup', 'click', 'dblclick', 'auxclick', 'contextmenu', 'touchstart', 'touchmove'])
      shield.addEventListener(t, block)
    shield.addEventListener('wheel', block, { passive: false })
  }
  if (!shield.isConnected) document.body.appendChild(shield)
}

function unlock() {
  shield?.remove()
}

const typingIn = (t: EventTarget | null) => t instanceof HTMLElement && (t.isContentEditable || ['INPUT', 'TEXTAREA', 'SELECT'].includes(t.tagName))

function takeOver() {
  manual = true
  handsOn = true
  unlock()
  showSystem()
  if (cur) cur.style.opacity = '0'
}

function listen() {
  if (listening) return
  listening = true
  addEventListener('mousemove', (e) => {
    if (!e.isTrusted || handsOn) return
    if (running && !manual) return // mid-checkpoint: the drawn pointer has the screen; a stray touch changes nothing
    handsOn = true
    showSystem()
    if (cur) cur.style.opacity = '0'
  }, true)
  window.addEventListener('keydown', (e: KeyboardEvent) => {
    if (!e.isTrusted || e.code !== 'KeyQ' || e.ctrlKey || e.metaKey || e.altKey || e.shiftKey || e.repeat) return
    if (!presenting() || typingIn(e.target)) return
    e.preventDefault()
    e.stopPropagation()
    takeOver()
  }, true)
}

/** Presenter mode is on. The real mouse stays the presenter's until a checkpoint runs (11 Dec: the drawn pointer
 *  used to take the screen on load, before any Enter). */
export function showCursor() {
  if (!presenting()) return
  listen()
}

/** A checkpoint is running and the presenter hasn't taken the mouse (Q): the drawn pointer has the screen. */
export const inRun = () => running && !manual

/** A checkpoint starts: the drawn pointer takes over from the real one, and the real mouse is locked out. */
export function runStart() {
  listen()
  running = true
  manual = false
  handsOn = false
  visibleNow()
  lock()
}

/** A checkpoint ends: the drawn pointer stays where it is; the real mouse works again (its pointer comes back when it moves). */
export function runEnd() {
  running = false
  unlock()
  remember()
}

/** Smooth-scrolls an off-screen target to the middle and waits for it to stop moving. */
async function bringIntoView(el: HTMLElement) {
  const r = el.getBoundingClientRect()
  if (r.top >= 0 && r.left >= 0 && r.bottom <= innerHeight && r.right <= innerWidth) return
  el.scrollIntoView({ block: 'center', inline: 'center', behavior: reduced() ? 'auto' : 'smooth' })
  let last = NaN
  let same = 0
  for (let t = 0; t < 1500 && same < 3; t += 50) {
    await sleep(50)
    const b = el.getBoundingClientRect()
    const k = b.top + b.left
    same = k === last ? same + 1 : 0
    last = k
  }
}

/** A point near the middle of the element, a little off-centre the way a person aims, always inside it. */
function aim(el: HTMLElement): Pt {
  const r = el.getBoundingClientRect()
  const mx = Math.min(r.width * 0.22, 16)
  const my = Math.min(r.height * 0.22, 8)
  return { x: r.left + r.width / 2 + rand(-1, 1) * mx, y: r.top + r.height / 2 + rand(-1, 1) * my }
}

/** One stroke from where the pointer is to `to`, along a quadratic curve. */
function stroke(to: Pt, dur: number, bendFrac: number, stop?: AbortSignal): Promise<void> {
  const from = at ?? to
  const dx = to.x - from.x
  const dy = to.y - from.y
  const dist = Math.hypot(dx, dy)
  if (dist < 1.5) { at = to; place(to); return Promise.resolve() }
  const bend = dist * bendFrac
  const ctl: Pt = { x: from.x + dx / 2 + (-dy / dist) * bend, y: from.y + dy / 2 + (dx / dist) * bend }
  return new Promise<void>((resolve) => {
    let done = false
    const end = () => {
      if (done) return
      done = true
      clearTimeout(fallback)
      resolve()
    }
    const fallback = setTimeout(() => { at = to; place(to); end() }, dur + 500) // a hidden tab pauses animation frames
    const t0 = performance.now()
    const frame = (now: number) => {
      if (done) return
      const k = Math.min(1, (now - t0) / dur)
      const e = ease(k)
      const u = 1 - e
      at = { x: u * u * from.x + 2 * u * e * ctl.x + e * e * to.x, y: u * u * from.y + 2 * u * e * ctl.y + e * e * to.y }
      place(at)
      if (stop?.aborted || k >= 1) end()
      else requestAnimationFrame(frame)
    }
    requestAnimationFrame(frame)
  })
}

/** Follows one of the presenter's recorded strokes from `from` to `to`: the stroke is turned and stretched so its
 *  start and end land on them, and played over `dur` ms on its own timing (where it sped up and slowed down). */
function follow(from: Pt, to: Pt, shape: Shape, dur: number, stop?: AbortSignal): Promise<void> {
  const dx = to.x - from.x
  const dy = to.y - from.y
  const pts = shape.pts
  const posAt = (k: number): Pt => {
    let i = 1
    while (i < pts.length - 1 && pts[i]![0] < k) i++
    const [t0, x0, y0] = pts[i - 1]!
    const [t1, x1, y1] = pts[i]!
    const u = t1 > t0 ? clamp((k - t0) / (t1 - t0), 0, 1) : 1
    const x = x0 + (x1 - x0) * u
    const y = y0 + (y1 - y0) * u
    return { x: from.x + x * dx - y * dy, y: from.y + x * dy + y * dx }
  }
  return new Promise<void>((resolve) => {
    let done = false
    const end = () => {
      if (done) return
      done = true
      clearTimeout(fallback)
      at = to
      place(to)
      resolve()
    }
    const fallback = setTimeout(end, dur + 500)
    const t0 = performance.now()
    const frame = (now: number) => {
      if (done) return
      const k = Math.min(1, (now - t0) / dur)
      at = posAt(k)
      place(at)
      if (stop?.aborted || k >= 1) end()
      else requestAnimationFrame(frame)
    }
    requestAnimationFrame(frame)
  })
}

/** A pace for a stretch of the demo: moves and the beat before a click take this share of their time (the onboarding
 *  runs quicker, 11 Dec). 1 = the usual. */
let pace = 1
export const setPace = (k: number) => { pace = k }

/** Moves the pointer to `to` like a hand (the hand model, style.ts): Fitts's-law time for the distance and the target's
 *  size, the presenter's own recorded path when there is one of about this length, else a slight curve with the speed
 *  peak just before halfway and, on long moves, a small overshoot and correction. */
async function glide(to: Pt, stop?: AbortSignal, size = 40): Promise<void> {
  visibleNow()
  const from = at ?? to
  const dist = Math.hypot(to.x - from.x, to.y - from.y)
  if (dist < 2) return sleep(60)
  moving = true
  if (drift) drift.style.transform = 'translate(0,0)'
  try {
    if (reduced()) return await stroke(to, 160, 0, stop)
    const dur = clamp(fitts(dist, size) * (1 + 0.08 * gauss()) * pace, 120, 1100)
    const shape = shapeFor(dist)
    if (shape) return await follow(from, to, shape, dur, stop)
    const bend = (Math.random() < 0.5 ? -1 : 1) * within(HAND.move.bend)
    if (dist > 220 && Math.random() < HAND.move.overshootP) {
      const k = within(HAND.move.overshoot) / dist
      const past = { x: to.x + (to.x - from.x) * k + rand(-2, 2), y: to.y + (to.y - from.y) * k + rand(-2, 2) }
      await stroke(past, dur * 0.9, bend, stop)
      if (stop?.aborted) return
      await stroke(to, within(HAND.move.correctMs) * SPEED, 0, stop)
    } else {
      await stroke(to, dur, bend, stop)
    }
  } finally {
    moving = false
    remember()
  }
}

/** Down, held, up, the way a finger clicks: the arrow dips a touch and comes back. No rings or flashes. `act` runs on
 *  the release, where a real click lands. */
async function press(_p: Pt, act?: () => void) {
  if (inner) inner.style.transform = 'scale(.92)'
  await sleep(Math.max(PRESS_MS, within(HAND.click.holdMs)))
  act?.()
  if (inner) inner.style.transform = 'scale(1)'
}

const sizeOf = (el: HTMLElement) => {
  const r = el.getBoundingClientRect()
  return Math.max(8, Math.min(r.width, r.height))
}

/** Scrolls to the element if needed, glides to it, waits a beat, presses, clicks it, releases. Stops quietly if aborted. */
export async function clickLike(el: HTMLElement, stop: AbortSignal): Promise<void> {
  await bringIntoView(el)
  if (stop.aborted) return
  const p = aim(el)
  await glide(p, stop, sizeOf(el))
  if (stop.aborted) return
  await sleep(within(HAND.click.aimMs) * 0.8 * pace)
  if (stop.aborted) return
  await press(p, () => el.click())
}

/** clickLike for code outside a checkpoint (the onboarding replay's own taps): nothing to abort it. */
export const tapReal = (el: HTMLElement) => clickLike(el, new AbortController().signal)

/** Scrolls to the element if needed and rests the pointer on it, no click (a hover a person would do while talking). */
export async function hoverLike(el: HTMLElement, stop: AbortSignal): Promise<void> {
  await bringIntoView(el)
  if (stop.aborted) return
  await glide(aim(el), stop, sizeOf(el))
}

/** Glides to the element and, with `tap`, presses on it without clicking: for what the app does by itself (the
 *  onboarding replay, a route change the runner makes) so the room still sees a hand do it. */
export async function pointAt(el: HTMLElement, tap = false, stop?: AbortSignal): Promise<void> {
  if (!presenting() || handsOn) return
  const p = aim(el)
  await glide(p, stop, sizeOf(el))
  if (!tap || stop?.aborted) return
  await sleep(within(HAND.click.aimMs) * pace)
  await press(p)
}

/** Sets an input's value the way React hears it (its own setter), then tells it. */
export function setValue(el: HTMLInputElement | HTMLTextAreaElement, text: string) {
  const proto = el instanceof HTMLTextAreaElement ? HTMLTextAreaElement.prototype : HTMLInputElement.prototype
  Object.getOwnPropertyDescriptor(proto, 'value')?.set?.call(el, text)
  el.dispatchEvent(new Event('input', { bubbles: true }))
}

/** Types `text` into the field like a person (the hand model's typing, style.ts): a short start while the hands find
 *  the keys, then keys at log-normal gaps, a little longer around spaces, after punctuation and on a shift (capitals,
 *  digits after letters), now and then a short think. */
export async function typeLike(el: HTMLInputElement | HTMLTextAreaElement, text: string, stop?: AbortSignal): Promise<boolean> {
  const T = HAND.type
  if (el.value) setValue(el, '')
  await sleep(within(T.startMs))
  let typed = ''
  const chars = [...text]
  for (let i = 0; i < chars.length; i++) {
    if (stop?.aborted || !el.isConnected) return false
    const ch = chars[i]!
    const next = chars[i + 1]
    typed += ch
    setValue(el, typed)
    if (next === undefined) break
    let ms = Math.exp(T.mu + T.sigma * gauss())
    if (ch === ' ' || next === ' ') ms += T.spaceMs * rand(0.5, 1.5)
    if (/[.,;:!?]/.test(ch)) ms += T.punctMs * rand(0.6, 1.4)
    const kind = (c: string) => (/[A-Z]/.test(c) ? 'up' : /[0-9]/.test(c) ? 'num' : 'low')
    if (kind(next) !== kind(ch) && next !== ' ') ms += T.shiftMs * rand(0.5, 1.5)
    if (Math.random() < T.thinkP) ms += within(T.thinkMs)
    await sleep(clamp(ms, 30, 1200))
  }
  return true
}

const shown = (el: Element) => {
  if (!el.isConnected) return false
  const r = el.getBoundingClientRect()
  return r.width > 0 && r.height > 0 && r.bottom > 0 && r.top < innerHeight && getComputedStyle(el).visibility !== 'hidden'
}

/** Points at the newest visible button labelled `text` (the answer's own button), else the last visible match of
 *  `sel` (the newest card's main button), and taps it. */
export function pointAtLast(sel: string, text?: string): Promise<void> {
  if (!presenting()) return Promise.resolve()
  const last = <T,>(xs: T[]) => xs[xs.length - 1]
  const said = text?.trim()
  const byText = said ? last([...document.querySelectorAll<HTMLElement>('button')].filter((b) => shown(b) && b.textContent?.trim() === said)) : undefined
  const el = byText ?? last([...document.querySelectorAll<HTMLElement>(sel)].filter(shown))
  return el ? pointAt(el, true) : Promise.resolve()
}
