/**
 * The hand recorder, for teaching the drawn pointer the presenter's own hand (style.ts). In presenter mode, Shift+R
 * starts recording and Shift+R again stops and saves a file (plux-hand-<time>.json) to Downloads. A small red dot in
 * the top-left corner shows while it records. It keeps going across a full page load (the log waits in
 * sessionStorage).
 *
 * What it keeps: every pointer position with its time, each press and release with the size of what was pressed, and
 * the timing of each key with only its kind (letter, capital, digit, space, punctuation, Enter, Backspace), never the
 * key itself. `node demo-run/fit-hand.mjs <files…>` turns the files into style.json.
 */
const ON = 'plux.rec.on'
const LOG = 'plux.rec.log'

type Ev =
  | ['m', number, number, number] // move: t, x, y
  | ['d' | 'u', number, number, number, number, number] // down/up: t, x, y, target width, target height
  | ['k', number, string] // key down: t, kind
  | ['p', number, string] // page: t, path

let log: Ev[] = []
let on = false
let t0 = 0
let dot: HTMLDivElement | null = null
let flusher: ReturnType<typeof setInterval> | undefined

const store = {
  get: (k: string) => { try { return sessionStorage.getItem(k) } catch { return null } },
  set: (k: string, v: string) => { try { sessionStorage.setItem(k, v) } catch { /* too big or blocked: kept in memory */ } },
  del: (k: string) => { try { sessionStorage.removeItem(k) } catch { /* nothing to clear */ } },
}
const now = () => Math.round(performance.timeOrigin + performance.now()) - t0

const kindOf = (k: string) =>
  k === ' ' ? 'space' : k === 'Enter' ? 'enter' : k === 'Backspace' ? 'back' : k.length !== 1 ? '' : /[A-Z]/.test(k) ? 'cap' : /[0-9]/.test(k) ? 'digit' : /[a-z]/.test(k) ? 'letter' : 'punct'

function flush() {
  if (on) store.set(LOG, JSON.stringify({ t0, log }))
}

function showDot(show: boolean) {
  if (show && !dot) {
    dot = document.createElement('div')
    dot.setAttribute('aria-hidden', 'true')
    Object.assign(dot.style, { position: 'fixed', left: '6px', top: '6px', width: '7px', height: '7px', borderRadius: '50%', background: '#e5484d', zIndex: '2147483647', pointerEvents: 'none', opacity: '.8' })
    document.body.appendChild(dot)
  }
  if (!show) { dot?.remove(); dot = null }
}

const onMove = (e: PointerEvent) => {
  if (!on || !e.isTrusted) return
  // coalesced events give the full path the hardware sent, not just one point per frame
  const list = typeof e.getCoalescedEvents === 'function' ? e.getCoalescedEvents() : []
  for (const c of list.length ? list : [e]) log.push(['m', Math.round(performance.timeOrigin + c.timeStamp) - t0, Math.round(c.clientX), Math.round(c.clientY)])
}
const onButton = (e: PointerEvent) => {
  if (!on || !e.isTrusted) return
  const r = (e.target as Element | null)?.getBoundingClientRect?.()
  log.push([e.type === 'pointerdown' ? 'd' : 'u', now(), Math.round(e.clientX), Math.round(e.clientY), Math.round(r?.width ?? 0), Math.round(r?.height ?? 0)])
}
const onKey = (e: KeyboardEvent) => {
  if (!on || !e.isTrusted || e.repeat) return
  const k = kindOf(e.key)
  if (k) log.push(['k', now(), k])
}

function start(fresh: boolean) {
  on = true
  store.set(ON, '1')
  if (fresh) {
    t0 = Math.round(performance.timeOrigin + performance.now())
    log = []
  }
  log.push(['p', now(), location.pathname + location.hash])
  showDot(true)
  clearInterval(flusher)
  flusher = setInterval(flush, 2000)
}

function stop() {
  flush()
  on = false
  clearInterval(flusher)
  showDot(false)
  const body = JSON.stringify({ v: 1, w: innerWidth, h: innerHeight, dpr: devicePixelRatio, t0, log })
  store.del(ON)
  store.del(LOG)
  const a = document.createElement('a')
  a.href = URL.createObjectURL(new Blob([body], { type: 'application/json' }))
  a.download = `plux-hand-${new Date().toISOString().replace(/[:.]/g, '-')}.json`
  document.body.appendChild(a)
  a.click()
  a.remove()
  setTimeout(() => URL.revokeObjectURL(a.href), 5000)
  log = []
}

let armed = false
/** Presenter mode calls this once: Shift+R works from then on, and a recording cut by a page load carries on. */
export function armRecorder() {
  if (armed || typeof window === 'undefined') return
  armed = true
  window.addEventListener('pointermove', onMove, true)
  window.addEventListener('pointerdown', onButton, true)
  window.addEventListener('pointerup', onButton, true)
  window.addEventListener('keydown', (e: KeyboardEvent) => {
    if (e.isTrusted && e.shiftKey && e.code === 'KeyR' && !e.ctrlKey && !e.metaKey && !e.altKey && !e.repeat) {
      const t = e.target
      if (t instanceof HTMLElement && (t.isContentEditable || ['INPUT', 'TEXTAREA', 'SELECT'].includes(t.tagName))) return onKey(e)
      e.preventDefault()
      e.stopPropagation()
      if (on) stop()
      else start(true)
      return
    }
    onKey(e)
  }, true)
  addEventListener('pagehide', flush)
  addEventListener('popstate', () => on && log.push(['p', now(), location.pathname + location.hash]))
  addEventListener('hashchange', () => on && log.push(['p', now(), location.pathname + location.hash]))
  if (store.get(ON) === '1') {
    try {
      const kept = JSON.parse(store.get(LOG) ?? 'null') as { t0: number; log: Ev[] } | null
      if (kept) { t0 = kept.t0; log = kept.log }
      else t0 = Math.round(performance.timeOrigin + performance.now())
    } catch { t0 = Math.round(performance.timeOrigin + performance.now()) }
    start(false)
  }
}
