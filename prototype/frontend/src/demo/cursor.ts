/**
 * Presenter mode, the synthetic mouse: a drawn arrow pointer that glides to what the runner is about to click, presses,
 * clicks and rests there, so a recording looks like a person using the app. It only draws; the click itself is el.click().
 */
const Z = '2147483647'
const IDLE_MS = 4000
const PRESS_MS = 120

type Pt = { x: number; y: number }

const sleep = (ms: number) => new Promise<void>((r) => setTimeout(r, ms))
const clamp = (n: number, lo: number, hi: number) => Math.min(hi, Math.max(lo, n))
const ease = (t: number) => (t < 0.5 ? 2 * t * t : 1 - Math.pow(-2 * t + 2, 2) / 2)
const reduced = () => typeof matchMedia === 'function' && matchMedia('(prefers-reduced-motion: reduce)').matches

/** White arrow, dark outline; the tip sits on the element's top-left corner (viewBox starts at the tip). */
const ARROW =
  '<svg width="16" height="22" viewBox="3 2 14 19.5" style="display:block;overflow:visible" xmlns="http://www.w3.org/2000/svg">' +
  '<path d="M3 2 L3 19 L7.5 14.8 L10.4 21.5 L13 20.3 L10.1 13.8 L16 13.8 Z" fill="#fff" stroke="#111" stroke-width="1.4" stroke-linejoin="round"/></svg>'

let cur: HTMLDivElement | null = null
let inner: HTMLDivElement | null = null
let at: Pt | null = null // where the pointer last was
let idle: ReturnType<typeof setTimeout> | undefined
let hideTag: HTMLStyleElement | null = null
let running = false
let listening = false

function ensure(): HTMLDivElement {
  if (cur && inner && cur.isConnected) return cur
  const d = document.createElement('div')
  d.setAttribute('aria-hidden', 'true')
  d.setAttribute('data-demo-cursor', '')
  Object.assign(d.style, {
    position: 'fixed', left: '0', top: '0', width: '16px', height: '22px', pointerEvents: 'none', zIndex: Z,
    opacity: '0', transition: 'opacity .35s ease', willChange: 'transform', filter: 'drop-shadow(0 2px 3px rgba(0,0,0,.4))',
  })
  const i = document.createElement('div')
  i.style.transformOrigin = '0 0'
  i.style.transition = `transform ${PRESS_MS}ms ease-out`
  i.innerHTML = ARROW
  d.appendChild(i)
  document.body.appendChild(d)
  cur = d
  inner = i
  return d
}

function place(p: Pt) {
  if (cur) cur.style.transform = `translate(${p.x}px, ${p.y}px)`
}

function wake() {
  clearTimeout(idle)
  if (cur) cur.style.opacity = '1'
}

function rest() {
  clearTimeout(idle)
  idle = setTimeout(() => { if (cur) cur.style.opacity = '0' }, IDLE_MS)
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

/** A checkpoint starts: the real cursor goes away until it ends or stalls (or the presenter moves the mouse). */
export function runStart() {
  running = true
  hideSystem()
  if (!listening) {
    listening = true
    addEventListener('mousemove', (e) => { if (e.isTrusted) showSystem() }, true)
  }
}

export function runEnd() {
  running = false
  showSystem()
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

/** A point near the middle of the element, always inside it. */
function aim(el: HTMLElement): Pt {
  const r = el.getBoundingClientRect()
  const mx = Math.min(r.width * 0.2, 14)
  const my = Math.min(r.height * 0.2, 8)
  return { x: r.left + r.width / 2 + (Math.random() * 2 - 1) * mx, y: r.top + r.height / 2 + (Math.random() * 2 - 1) * my }
}

/** Moves the pointer from where it was to `to` along a gentle curve, easing in and out. */
function glide(to: Pt, stop: AbortSignal): Promise<void> {
  ensure()
  if (running) hideSystem()
  if (!at) {
    const side = Math.random() < 0.5 ? -1 : 1
    at = { x: clamp(to.x + side * (160 + Math.random() * 120), 20, innerWidth - 20), y: clamp(to.y + 120 + Math.random() * 100, 20, innerHeight - 20) }
  }
  const from = at
  place(from)
  void cur?.offsetWidth // settle the start position before the fade-in
  wake()
  const dx = to.x - from.x
  const dy = to.y - from.y
  const dist = Math.hypot(dx, dy)
  if (dist < 2) return sleep(80)
  const dur = reduced() ? 160 : clamp(350 + dist * 0.6, 350, 900)
  const bend = (Math.random() < 0.5 ? -1 : 1) * dist * 0.12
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
      if (stop.aborted || k >= 1) end()
      else requestAnimationFrame(frame)
    }
    requestAnimationFrame(frame)
  })
}

/** The soft expanding ring at the click point. */
function ripple(p: Pt) {
  const o = document.createElement('div')
  o.setAttribute('aria-hidden', 'true')
  Object.assign(o.style, {
    position: 'fixed', left: `${p.x - 16}px`, top: `${p.y - 16}px`, width: '32px', height: '32px', borderRadius: '50%', boxSizing: 'border-box',
    border: '2px solid rgba(255,255,255,.95)', boxShadow: '0 0 0 1px rgba(0,0,0,.25)', pointerEvents: 'none', zIndex: Z, opacity: '0',
  })
  document.body.appendChild(o)
  o.animate?.(
    [{ transform: 'scale(.3)', opacity: 0.9 }, { transform: 'scale(1.5)', opacity: 0 }],
    { duration: 450, easing: 'ease-out', fill: 'forwards' },
  )
  setTimeout(() => o.remove(), 520)
}

/** Scrolls to the element if needed, glides to it, presses, clicks it, releases. Stops quietly if aborted. */
export async function clickLike(el: HTMLElement, stop: AbortSignal): Promise<void> {
  await bringIntoView(el)
  if (stop.aborted) return
  const p = aim(el)
  await glide(p, stop)
  if (stop.aborted) return
  if (inner) inner.style.transform = 'scale(.85)'
  ripple(p)
  await sleep(PRESS_MS)
  el.click()
  if (inner) inner.style.transform = 'scale(1)'
  rest()
}
