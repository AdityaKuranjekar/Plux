/**
 * The hand model: how the drawn pointer moves and clicks and how the runner types. The defaults are a reasonable
 * person; `style.json` holds the presenter's own numbers, fitted from their recordings (Shift+R in presenter mode,
 * recorder.ts; then `node demo-run/fit-hand.mjs <recordings…>` writes style.json). Anything style.json leaves out
 * keeps its default.
 *
 * Moves follow Fitts's law (time = a + b·log2(1 + distance / target size)), with the speed peak a little before the
 * middle of the move, a slight curve, and on long moves an overshoot and a short correction. When style.json carries
 * recorded strokes (`shapes`), a move instead follows one of the presenter's own paths, turned and stretched to fit,
 * so the pointer moves the way their hand did.
 */
import fitted from './style.json'

/** One recorded stroke, normalised: it starts at (0,0) and ends at (1,0); y is sideways, as a share of the distance.
 *  `t` is time from 0 to 1. `d` is the stroke's real length in px (to pick strokes of a similar size). */
export type Shape = { d: number; pts: [t: number, x: number, y: number][] }

export type Hand = {
  move: { a: number; b: number; peakAt: number; bend: [number, number]; overshootP: number; overshoot: [number, number]; correctMs: [number, number] }
  click: { aimMs: [number, number]; holdMs: [number, number] }
  idle: { driftPx: number; everyMs: [number, number] }
  type: { mu: number; sigma: number; spaceMs: number; punctMs: number; shiftMs: number; thinkP: number; thinkMs: [number, number]; startMs: [number, number] }
  shapes: Shape[]
}

const DEFAULTS: Hand = {
  move: { a: 230, b: 120, peakAt: 0.42, bend: [0.04, 0.13], overshootP: 0.55, overshoot: [5, 12], correctMs: [110, 190] },
  click: { aimMs: [90, 220], holdMs: [70, 120] },
  idle: { driftPx: 4, everyMs: [1600, 2800] },
  // inter-key time is log-normal: median e^mu ms (about 150 ms here), spread sigma
  type: { mu: Math.log(150), sigma: 0.38, spaceMs: 45, punctMs: 120, shiftMs: 60, thinkP: 0.06, thinkMs: [220, 520], startMs: [250, 450] },
  shapes: [],
}

type Partial2<T> = { [K in keyof T]?: T[K] extends unknown[] ? T[K] : T[K] extends object ? Partial<T[K]> : T[K] }
const f = fitted as Partial2<Hand>

export const HAND: Hand = {
  move: { ...DEFAULTS.move, ...f.move },
  click: { ...DEFAULTS.click, ...f.click },
  idle: { ...DEFAULTS.idle, ...f.idle },
  type: { ...DEFAULTS.type, ...f.type },
  shapes: Array.isArray(f.shapes) ? f.shapes : [],
}

export const rand = (lo: number, hi: number) => lo + Math.random() * (hi - lo)
export const within = ([lo, hi]: [number, number]) => rand(lo, hi)

/** A standard normal draw (Box–Muller). */
export function gauss() {
  let u = 0
  while (u === 0) u = Math.random()
  return Math.sqrt(-2 * Math.log(u)) * Math.cos(2 * Math.PI * Math.random())
}

/** On stage the pointer runs faster than the recorded hand (11 Dec: "accelerate it, but keep it natural"): every move
 *  takes this share of the hand's own time. The path, the speed curve and the clicks stay the hand's own. */
export const SPEED = 0.46 // 11 Dec: 30% quicker again (was 0.6)

/** Fitts's law: how long a move of `dist` px onto a target `size` px across takes this hand, sped up by SPEED. */
export const fitts = (dist: number, size: number) => (HAND.move.a + HAND.move.b * Math.log2(1 + dist / Math.max(8, size))) * SPEED

/** A recorded stroke of about this length (within a factor of two), at random; null when none fits. */
export function shapeFor(dist: number): Shape | null {
  const near = HAND.shapes.filter((s) => s.d > dist / 2 && s.d < dist * 2)
  return near.length ? near[Math.floor(Math.random() * near.length)]! : null
}
