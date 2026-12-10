/**
 * Today's deck as agentiquette.dev's chapter wheel, on the design system's task cards (src/base/cards TaskCard, the
 * energy-card face at its smallest: the kind's field and its clay emblem; the title shows in the caption over the arc). Two layers, one clock (stage.ts):
 *   the mark   five cards pop at the middle of the screen, crouch, are tossed up spinning one after another, land on
 *              the arc's top and squash, then fade as the wheel takes over from the same spot;
 *   the wheel  the day's cards on a 480 px circle, 72 px apart, fanning out from the top on a spring, then turning
 *              slowly for good. It stops while the pointer is on it, glides a picked card to the top and stays there (till Plux spins it or it is dragged), and whips round
 *              when Plux spins (motion blur rides the speed).
 * The step sits at the top at rest; the deck runs on to its right and wraps round. Positions are written to each card's
 * transform from one frame loop; nothing here re-renders per frame.
 */
import { useEffect, useRef, useState } from 'react'
import Icon from '@/base/Icon'
import { cx } from '@/base/cx'
import { TaskCard, skillArt, type FamilyKey, type SetCard, type TaskKind } from '@/base/cards'
import { AGENT_AT, BURST, FAN_AT, drive, MARK_N, T, T_GO_SETTLE, T_HIT, T_LAND, easeInOut, easeOut, spinEase, spring, stage, stageNow } from './stage'

/** `when` marks this week's other days: past ones are done (or missed), coming ones are ahead. Only today's are picked. */
export interface WheelItem { id: string; word: string; title: string; kind: TaskKind; skill?: SetCard; family?: FamilyKey; days?: string[]; count?: number; done: boolean; optional?: boolean; when?: 'past' | 'coming' | 'missed' | 'planned'; day?: string }

/* wide: the wheel spans well past the column (agentiquette's spans most of its own) */
export const STAGE_W = 644
export const CARD_W = 64
export const CARD_H = 86
/* raised with the width, so the ends turn down about as steeply as before (about 40°) */
const R = 720
const PITCH = 72
/** the top card's centre sits this far down the stage */
const TOP_Y = CARD_H / 2 + 6
/* deep enough for the lower ends of the wider arc; Plux's margin (today.css) moves with it */
export const STAGE_H = 208 + (CARD_H - CARD_W)
const COPIES = 3
/** The loop always holds this many slots (the arc shows about ten cards), so a short week leaves gaps and never repeats a card. */
export const MIN_SLOTS = 11
export const loopSlots = (n: number) => Math.max(n, MIN_SLOTS)
const BASE_SPEED = 56

/** Where a card sits, by its distance along the arc from the top. Pure, for the test. */
export function arcPoint(s: number) {
  const t = s / R
  return { x: STAGE_W / 2 + R * Math.sin(t), y: TOP_Y + R * (1 - Math.cos(t)), rot: (180 * t) / Math.PI }
}

/** A week card's caption: "Wed · Recall: Graphs · proven", "Sat · coming". */
export function caption(it: WheelItem) {
  const day = it.days && it.days.length > 1 ? it.days.join(it.days.length > 2 ? ', ' : ' and ') : it.day
  if (it.when === 'coming') return `${day} · coming`
  if (it.when === 'planned') return `${day} · ${it.word}: ${it.title} · planned`
  return `${it.day} · ${it.word}: ${it.title} · ${it.when === 'missed' ? 'missed' : 'proven'}`
}

/** The card's face on the wheel: the task card at its smallest. The wheel moves it, so the card itself never tilts. */
function Face({ it }: { it: WheelItem; still?: boolean }) {
  return (
    <span className="td-face">
      <TaskCard t={{ kind: it.kind, title: it.title, skill: it.skill, optional: it.optional, family: it.family }} size="mini" w={CARD_W} still art={it.skill?.art ? skillArt(it.skill) : undefined} />
    </span>
  )
}

export default function Wheel({ items, sel, onPick, spinAt }: {
  items: WheelItem[]
  sel: string
  onPick: (id: string) => void
  /** real time (performance.now) Plux last started a spin, and how hard */
  spinAt: { at: number; k: number }
}) {
  const n = loopSlots(items.length)
  const ring = useRef<HTMLDivElement>(null)
  const bob = useRef<HTMLDivElement>(null)
  const blur = useRef<SVGFEGaussianBlurElement>(null)
  const cards = useRef<(HTMLDivElement | null)[]>([])
  const marks = useRef<(HTMLSpanElement | null)[]>([])
  const box = useRef<HTMLDivElement>(null)
  /* park: when a pick last stopped the wheel; it stays still with that card at the top until Plux spins it or it is dragged */
  const live = useRef({ hover: false, seek: null as null | { from: number; to: number; t0: number; dur: number; out: boolean }, park: -Infinity, p: 0, sel, spinAt,
    /* a drag: where the wheel should be (the pointer's travel), which the wheel chases with a little lag */
    drag: null as null | { id: number; x0: number; p0: number; to: number; on: boolean; v: number; lx: number; lt: number }, dragged: false })
  live.current.sel = sel
  live.current.spinAt = spinAt
  const [cap, setCap] = useState<WheelItem | null>(null)

  /* a pick glides the nearest copy of that card to the top */
  const pick = (id: string, k: number, from?: number, out?: boolean) => {
    const L = live.current
    if (!items.some((x) => x.id === id)) return
    const span = COPIES * n * PITCH
    let a = ((k - Math.floor(COPIES / 2) * n) * PITCH + (from ?? L.p)) % span
    a = ((a + span / 2) % span + span) % span - span / 2
    const to = (from ?? L.p) - a
    L.seek = { from: L.p, to, t0: performance.now(), dur: out ? Math.min(720, Math.max(380, Math.abs(to - L.p) * 2.4)) : 620, out: !!out }
    L.park = L.seek.t0
    onPick(id)
  }

  /* a scroll over the cards steps the wheel (10 Dec): a swipe or a wheel notch glides the next card still to do to the
     top (back the other way), skipping done ones and wrapping round. A short pause between steps lets a long trackpad
     swipe move a few cards, not spin the wheel; with nothing left to do the page scrolls as usual. */
  const stepper = useRef({ acc: 0, at: 0, items, sel, pick })
  stepper.current.items = items
  stepper.current.sel = sel
  stepper.current.pick = pick
  useEffect(() => {
    const el = box.current
    if (!el) return
    const onWheel = (e: WheelEvent) => {
      if (e.ctrlKey) return
      const S = stepper.current
      const open = S.items.map((it, i) => ({ it, i })).filter(({ it }) => !it.when && !it.done)
      if (!open.length) return
      e.preventDefault()
      const now = performance.now()
      if (now - S.at > 420) S.acc = 0
      S.acc += Math.abs(e.deltaX) > Math.abs(e.deltaY) ? e.deltaX : e.deltaY
      if (Math.abs(S.acc) < 40 || now - S.at < 260) return
      const dir = S.acc > 0 ? 1 : -1
      S.acc = 0
      S.at = now
      const today = S.items.map((it, i) => ({ it, i })).filter(({ it }) => !it.when)
      const here = Math.max(0, today.findIndex(({ it }) => it.id === S.sel))
      for (let j = 1; j <= today.length; j++) {
        const next = today[(((here + dir * j) % today.length) + today.length) % today.length]!
        if (next.it.done) continue
        S.pick(next.it.id, Math.floor(COPIES / 2) * loopSlots(S.items.length) + next.i)
        return
      }
    }
    el.addEventListener('wheel', onWheel, { passive: false })
    return () => el.removeEventListener('wheel', onWheel)
  }, [])

  /* drag (10 Dec): the wheel follows the pointer along the arc, a beat behind it (the frame chases drag.to), so it feels
     heavy rather than glued. Past a 6 px threshold it's a drag, not a click. Let go and it carries the throw's speed a
     little way and settles on the nearest card; a card still to do is picked, any other just rests at the top. */
  const down = (e: React.PointerEvent) => {
    if (e.button !== 0 || matchMedia('(prefers-reduced-motion: reduce)').matches) return
    const L = live.current
    L.drag = { id: e.pointerId, x0: e.clientX, p0: L.p, to: L.p, on: false, v: 0, lx: e.clientX, lt: e.timeStamp }
    L.dragged = false
  }
  const move = (e: React.PointerEvent) => {
    const D = live.current.drag
    if (!D || D.id !== e.pointerId) return
    const dx = e.clientX - D.x0
    if (!D.on) {
      if (Math.abs(dx) < 6) return
      D.on = true
      live.current.seek = null
      box.current?.setPointerCapture(e.pointerId)
      box.current?.setAttribute('data-drag', '')
      setCap(null)
    }
    D.to = D.p0 + dx
    const dt = e.timeStamp - D.lt
    if (dt > 0) D.v = 0.8 * ((e.clientX - D.lx) / dt) + 0.2 * D.v
    D.lx = e.clientX
    D.lt = e.timeStamp
  }
  const up = (e: React.PointerEvent) => {
    const L = live.current
    const D = L.drag
    if (!D || D.id !== e.pointerId) return
    L.drag = null
    if (!D.on) return
    L.dragged = true
    box.current?.removeAttribute('data-drag')
    /* a pause before letting go is no throw */
    const v = e.timeStamp - D.lt > 90 ? 0 : D.v
    const rest = D.to + Math.max(-3, Math.min(3, v)) * 140
    /* the ring repeats every lap (n slots), so the nearest card is measured within one lap, never a lap away */
    const lap = n * PITCH
    let best = { i: -1, a: 0 }
    items.forEach((_, i) => {
      const a = ((((i * PITCH + rest) % lap) + lap * 1.5) % lap) - lap / 2
      if (best.i < 0 || Math.abs(a) < Math.abs(best.a)) best = { i, a }
    })
    const it = items[best.i]
    if (!it) return void (L.park = performance.now())
    const to = rest - best.a
    L.seek = { from: L.p, to, t0: performance.now(), dur: Math.min(720, Math.max(380, Math.abs(to - L.p) * 2.4)), out: true }
    L.park = L.seek.t0
    if (!it.when && !it.done) onPick(it.id)
  }

  useEffect(() => {
    const L = live.current
    const reduce = matchMedia('(prefers-reduced-motion: reduce)').matches
    const span = COPIES * n * PITCH
    let raf = 0
    let last = 0
    let speed = stage.played ? BASE_SPEED : 168
    let blurOn = ''
    const rect = () => box.current?.getBoundingClientRect()
    const r0 = rect()
    /* the mark starts at the middle of the screen, or just under the arc if the arc is already low */
    const startY = r0 ? (innerHeight / 2 - r0.top > TOP_Y + 64 ? innerHeight / 2 - r0.top : TOP_Y + 104) : 300

    const place = (spread: number, squash: number) => {
      cards.current.forEach((el, k) => {
        if (!el) return
        let a = (k - Math.floor(COPIES / 2) * n) * PITCH * spread + L.p
        a = ((a + span / 2) % span + span) % span - span / 2
        const c = arcPoint(a)
        el.style.transform = `translate(${(c.x - CARD_W / 2).toFixed(2)}px, ${(c.y - CARD_H / 2).toFixed(2)}px) rotate(${c.rot.toFixed(2)}deg)`
        el.style.opacity = '1'
        const inner = el.firstElementChild as HTMLElement | null
        if (inner) inner.style.transform = squash ? `scale(${(1 + 0.22 * squash).toFixed(3)}, ${(1 - 0.22 * squash).toFixed(3)})` : ''
      })
    }

    const drawMarks = (e: number) => {
      for (let r = 0; r < MARK_N; r++) {
        const m = marks.current[r]
        if (!m) continue
        const land = TOP_Y
        const top = land - 32
        let y = startY
        let s = spring((e - T.pop) / T.popLen)
        let rot = 0
        let sx = 1
        let sy = 1
        if (e >= T.toss - T.crouch && e < T.toss) {
          const k = easeOut((e - (T.toss - T.crouch)) / T.crouch)
          sx = 1 + 0.108 * k
          sy = 1 - 0.18 * k
        }
        if (e >= T.toss && e < T.toss + 220) {
          const back = 1 - easeOut((e - T.toss) / 220)
          const k = easeOut((e - T.toss) / 70)
          sx = 1.108 + (1 - 0.084 * back - 1.108) * k
          sy = 0.82 + (1 + 0.14 * back - 0.82) * k
        }
        if (e >= T.toss && e < T.toss + T.rise) {
          const k = easeOut((e - T.toss) / T.rise)
          y = startY + (top - startY) * k
          s *= 1 + 0.12 * k
        } else if (e >= T.toss + T.rise && e < T_LAND) {
          const k = (e - T.toss - T.rise) / (T_LAND - T.toss - T.rise)
          y = top - 40 * k * (1 - k)
          s *= 1.12
        } else if (e >= T_LAND && e < T_HIT) {
          const k = Math.pow((e - T_LAND) / T.fallLen, 2)
          y = top + (land - top) * k
          s *= 1 + 0.12 * (1 - k)
        }
        const st = T.spin + r * T.lag
        if (e >= st && e < st + T.spinLen) rot = 360 * spinEase((e - st) / T.spinLen)
        if (e >= T_LAND) s = 1
        if (e >= T_HIT) y = land
        if (e >= T_HIT && e < T_HIT + T.squashLen) {
          const k = Math.sin((Math.PI * (e - T_HIT)) / T.squashLen)
          sx = 1 + 0.22 * k
          sy = 1 - 0.22 * k
        }
        const fade = e >= FAN_AT ? 1 - easeOut((e - FAN_AT) / T.settleLen) : 1
        m.style.transformOrigin = e < T.toss - T.crouch ? '50% 50%' : '50% 100%'
        m.style.transform = `translate(${(STAGE_W / 2 - CARD_W / 2).toFixed(2)}px, ${(y - CARD_H / 2).toFixed(2)}px) rotate(${rot.toFixed(2)}deg) scale(${(s * sx).toFixed(3)}, ${(s * sy).toFixed(3)})`
        m.style.opacity = s < 0.01 ? '0' : Math.max(0, fade).toFixed(3)
      }
    }

    if (reduce) {
      place(1, 0)
      marks.current.forEach((m) => m && (m.style.opacity = '0'))
      return
    }

    const frame = (now: number) => {
      const e = stageNow(now)
      const dt = last ? Math.min(0.05, (now - last) / 1000) : 0
      last = now
      if (e < T_GO_SETTLE) drawMarks(e)
      else marks.current.forEach((m) => m && m.style.opacity !== '0' && (m.style.opacity = '0'))
      const r = e - FAN_AT
      if (r < 0) {
        cards.current.forEach((el) => el && (el.style.opacity = '0'))
        raf = requestAnimationFrame(frame)
        return
      }
      const t = Math.max(0, Math.min(1, r / T.fanLen))
      const spread = stage.played ? 1 : 1 - Math.exp(-7 * t) * Math.cos(5.6 * t)
      const squash = !stage.played && r < 160 ? Math.sin((Math.PI * r) / 160) : 0
      const lift = !stage.played && r < 260 ? 8 * Math.sin((Math.PI * r) / 260) : 0
      if (bob.current) bob.current.style.transform = lift > 0.05 ? `translateY(${lift.toFixed(2)}px)` : ''
      /* Plux's spin whips the wheel round: 23x at the start of the spin, back to cruising by its end */
      const m = (now - L.spinAt.at) / (BURST.spinEnd - BURST.spin)
      const boost = m >= 0 && m < 1 ? 1 + 22 * Math.pow(1 - m, 2) : 1
      if (drive.held || L.spinAt.at > L.park) L.park = -Infinity
      const parked = L.park > -Infinity
      const want = drive.held ? drive.v : L.hover || L.seek || parked ? 0 : BASE_SPEED * boost * L.spinAt.k
      speed += (want - speed) * (drive.held ? 0.35 : L.hover && boost === 1 ? 0.2 : 0.12)
      if (L.drag?.on) {
        /* chase the pointer: about 70 ms behind it */
        L.p += (L.drag.to - L.p) * (1 - Math.exp(-dt * 16))
        speed = 0
        L.park = now
      } else if (L.seek) {
        const k = Math.min(1, (now - L.seek.t0) / L.seek.dur)
        L.p = L.seek.from + (L.seek.to - L.seek.from) * (L.seek.out ? easeOut(k) : easeInOut(k))
        if (k >= 1) (L.seek = null), (speed = 0)
      } else L.p += speed * dt
      place(spread, squash)
      const w = Math.min(5, Math.max(0, Math.abs(speed) - BASE_SPEED) / 64)
      const b = w > 0.2 ? `${w.toFixed(2)} 0` : ''
      if (b !== blurOn) {
        blurOn = b
        blur.current?.setAttribute('stdDeviation', b || '0 0')
        if (ring.current) ring.current.style.filter = b ? 'url(#td-wheel-blur)' : ''
      }
      raf = requestAnimationFrame(frame)
    }
    raf = requestAnimationFrame(frame)
    return () => cancelAnimationFrame(raf)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [n, items.length, stage.run])

  const all = Array.from({ length: COPIES }, (_, c) => items.map((it, i) => ({ it, k: c * n + i })))
  /* the dealt cards that fly in are today's, never the week's */
  const todays = items.filter((x) => !x.when)
  const markItems = Array.from({ length: MARK_N }, (_, i) => todays[i % todays.length]!)
  return (
    <div className="td-hero-stage" ref={box} style={{ width: STAGE_W, height: STAGE_H }} onPointerEnter={() => (live.current.hover = true)} onPointerLeave={() => ((live.current.hover = false), setCap(null))}
      onPointerDown={down} onPointerMove={move} onPointerUp={up} onPointerCancel={up}
      /* the click that ends a drag is not a pick (it would glide the card the drag started on back to the top) */
      onClickCapture={(e) => { if (live.current.dragged) (live.current.dragged = false), e.stopPropagation(), e.preventDefault() }}>
      <svg aria-hidden="true" width="0" height="0" className="td-abs">
        <filter id="td-wheel-blur" x="-20%" y="-20%" width="140%" height="140%"><feGaussianBlur ref={blur} stdDeviation="0 0" /></filter>
      </svg>
      <div ref={bob} className="td-wheel-bob">
        <div ref={ring} className="td-wheel" role="tablist" aria-label="Today’s deck">
          {all.flat().map(({ it, k }) => {
            const week = !!it.when
            const main = !week && Math.floor(k / n) === Math.floor(COPIES / 2)
            return (
              <div key={k} ref={(el) => void (cards.current[k] = el)} className="td-wcard" style={{ zIndex: COPIES * n - Math.abs(k - Math.floor(COPIES / 2) * n), opacity: 0 }}>
                <button role={main ? 'tab' : undefined} aria-selected={main ? it.id === sel : undefined} tabIndex={main ? 0 : -1} aria-hidden={main ? undefined : true}
                  aria-label={`${it.word}: ${it.title}${it.count && it.count > 1 ? `, ${it.count} questions` : ''}${it.done ? ', done' : ''}`}
                  className={cx('td-wbtn', it.id === sel && 'on', it.done && 'done', it.optional && 'opt', it.when && `is-${it.when === 'planned' ? 'coming' : it.when}`)}
                  onClick={() => !week && pick(it.id, k)} onPointerEnter={() => !live.current.drag?.on && setCap(it)} onFocus={() => ((live.current.hover = true), setCap(it))} onBlur={() => (live.current.hover = false)}>
                  <Face it={it} />
                  {it.done && <span className="td-wtick"><Icon name="check" size={12} /></span>}
                  {!it.done && it.count && it.count > 1 ? <span className="td-wcount">{it.count}</span> : null}
                </button>
              </div>
            )
          })}
        </div>
      </div>
      <div className="td-marks" aria-hidden="true">
        {markItems.map((it, i) => (
          <span key={i} ref={(el) => void (marks.current[i] = el)} className="td-mark" style={{ zIndex: MARK_N - i }}><Face it={it} still={i > 0} /></span>
        ))}
      </div>
      {/* agentiquette's ArcCaption: the hovered card's name, over the arc (under it, Plux would cover it) */}
      <div className={cx('td-caption', cap && 'in')} aria-live="polite"><span key={cap?.id ?? 'none'}>{cap ? cap.when ? caption(cap) : <><b>{cap.word}</b> {cap.title}{cap.count && cap.count > 1 ? ` · ${cap.count} questions` : ''}</> : null}</span></div>
    </div>
  )
}

export { AGENT_AT }
