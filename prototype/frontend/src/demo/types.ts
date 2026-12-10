/** The presenter mode's script format (src/demo/runner.ts runs it, src/demo/checkpoints.ts holds it). */
export type Step =
  | { go: string } // client-side navigate to a route (placeNav's goPlace); ?sid= and present=1 are kept
  | { wait: string; timeout?: number } // wait until a CSS selector is mounted and visible (default 8000 ms)
  | { click: string; text?: string } // click the element matching selector (optionally whose textContent includes text); a soft ring shows ~400 ms first
  | { type: string; text: string } // type text into an input/textarea (native setter + input event)
  | { pause: number } // ms
  | { key: string; sel?: string } // dispatch a keydown (e.g. 'a'..'d' for answers)

/** `say` is the full line for the speaker notes; `point` is the short version: what to point at on screen, in order. */
export type Checkpoint = { id: string; title: string; say: string; point?: string[]; steps: Step[] }
