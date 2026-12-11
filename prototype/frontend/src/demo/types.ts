/** The presenter mode's script format (src/demo/runner.ts runs it, src/demo/checkpoints.ts holds it). */
export type Step =
  | { go: string; reload?: boolean } // navigate to a route (placeNav's goPlace; `reload`: a full page load, for /mvp screens that read their hash on arrival); the run picks up after it
  | { wait: string; text?: string; timeout?: number; optional?: boolean } // wait until a CSS selector is mounted and visible (default 8000 ms)
  | { click: string; text?: string; optional?: boolean } // click the element matching selector (optionally whose textContent includes text); a soft ring shows ~400 ms first
  | { hover: string; text?: string; optional?: boolean } // scroll it into view and rest the pointer on it, no click
  // `optional`: if it isn't there (or isn't ready) within OPTIONAL_MS the step is skipped instead of stalling the run
  | { type: string; text: string } // type text into an input/textarea (native setter + input event)
  | { pause: number } // ms
  | { warm: string } // make this spoken line's server voice now (fire and forget), so a later screen says it at once
  | { key: string; sel?: string } // dispatch a keydown (e.g. 'a'..'d' for answers)
  | { ask: string } // open the Plux chat, type the message into it and send it, the way a student would
  | { select: string; value: string } // pick an option in a <select> (native setter + change event)
  | { pickAnswer: string; from: string; optional?: boolean } // click the option (rows matching pickAnswer) that the revealed answer (text of `from`) names

/** `say` is the full line for the speaker notes; `point` is the short version: what to point at on screen, in order.
 *  `fallbackFor` names a checkpoint this one covers for: it runs only if that one stalled, else Next steps over it. */
export type Checkpoint = { id: string; title: string; say: string; point?: string[]; steps: Step[]; fallbackFor?: string }
