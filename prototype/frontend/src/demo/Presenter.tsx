'use client'
import { useCallback, useEffect, useRef, useState, type CSSProperties } from 'react'
import { checkpoints } from './checkpoints'
import { attachNotes, focusNotes, isNotesWindow, NOTES_NAME, notesOpen, updateNotes } from './notes'
import { runCheckpoint } from './runner'
import { showCursor } from './cursor'
import { armRecorder } from './recorder'

/**
 * Presenter mode for the live demo. Off unless the address has ?present=1 (then remembered for the tab). The screen is
 * shared and recorded, so nothing shows on screen by default (Shift+H brings back a tiny control pill for rehearsals).
 * Enter runs the next checkpoint's steps on the real screens and stops; PageDown / PageUp (a slide clicker) do Next /
 * Back. Enter is taken only while the run lasts: after the last checkpoint, and inside a text field, it is the app's again.
 * Shift+N opens the speaker notes window. A checkpoint with `fallbackFor` runs only if that checkpoint stalled.
 * See demo-presentation-plan.md.
 */
const FLAG = 'plux.present'
const AT = 'plux.present.at'
const RUN = 'plux.present.run' // the checkpoint and step running now, so a full page load can pick it up
const HIDE = 'plux.present.hide'
const NOTES = 'plux.present.notes' // the notes window was open, so a full page load tries to reconnect to it
const T0 = 'plux.present.t0' // when checkpoint 1 started
const T1 = 'plux.present.t1' // when the current checkpoint started
const STALLED = 'plux.present.stalled' // ids of checkpoints that stalled this run, so their fallback runs
const TOP = 2147483647

const store = {
  get: (k: string) => { try { return sessionStorage.getItem(k) } catch { return null } },
  set: (k: string, v: string) => { try { sessionStorage.setItem(k, v) } catch { /* private mode: not remembered */ } },
  del: (k: string) => { try { sessionStorage.removeItem(k) } catch { /* nothing to clear */ } },
}
const readTime = (k: string) => {
  const n = Number(store.get(k))
  return Number.isFinite(n) && n > 0 ? n : null
}

const stalledIds = (): string[] => {
  try {
    const v = JSON.parse(store.get(STALLED) ?? '[]')
    return Array.isArray(v) ? v : []
  } catch {
    return []
  }
}

/** Reads the Arena record ahead of time, so the Arena opens on it with no "Reading your record" wait (record.ts). */
const warmArena = () => { void import('@/riffs/arena/v2/record').then((m) => m.warmRecord(), () => {}) }

type Status = { kind: 'ready' } | { kind: 'running'; step: number; of: number } | { kind: 'stalled'; hint: string }

const typing = (t: EventTarget | null) => t instanceof HTMLElement && (t.isContentEditable || ['INPUT', 'TEXTAREA', 'SELECT'].includes(t.tagName))
/* Enter in an empty field (the onboarding name box has focus from the start) has nothing to send, so it is Next. */
const filled = (t: EventTarget | null) => typing(t) && ((t as HTMLInputElement).value ?? (t as HTMLElement).textContent ?? '').trim() !== ''

const panel: CSSProperties = {
  background: 'rgba(14,16,24,.88)', backdropFilter: 'blur(12px)', WebkitBackdropFilter: 'blur(12px)', border: '1px solid rgba(255,255,255,.14)',
  color: '#f4f6fb', font: '500 12px/1.3 system-ui, sans-serif', borderRadius: 10,
}
const quiet: CSSProperties = { font: 'inherit', fontWeight: 600, color: 'rgba(244,246,251,.9)', background: 'none', border: 0, padding: '3px 6px', cursor: 'pointer', borderRadius: 6 }
/** Keeps the button from taking focus, so a later Space or Enter reaches the app, never this control. */
const noFocus = { onMouseDown: (e: { preventDefault: () => void }) => e.preventDefault() }

export default function Presenter() {
  const [on, setOn] = useState(false)
  const [at, setAt] = useState(-1) // the checkpoint last run; -1 = none yet
  const [started, setStarted] = useState(false) // a checkpoint ran in this page view (hides the team code)
  const [sound, setSound] = useState<'idle' | 'playing' | 'done' | 'failed'>('idle') // the name screen's audio check
  const checkSound = useCallback((e: { currentTarget: HTMLElement }) => {
    e.currentTarget.blur() // Enter must start the demo, not press this again
    // a short instrumental chime made in the browser (three soft notes, C E G, then the octave): no voice, no file
    try {
      const Ctx = window.AudioContext ?? (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext
      const ctx = new Ctx()
      const t0 = ctx.currentTime + 0.05
      const notes = [523.25, 659.25, 783.99, 1046.5]
      notes.forEach((f, i) => {
        const at = t0 + i * 0.22
        const o = ctx.createOscillator(), g = ctx.createGain()
        o.type = 'triangle'
        o.frequency.value = f
        g.gain.setValueAtTime(0.0001, at)
        g.gain.exponentialRampToValueAtTime(0.28, at + 0.02)
        g.gain.exponentialRampToValueAtTime(0.0001, at + (i === notes.length - 1 ? 1.1 : 0.5))
        o.connect(g).connect(ctx.destination)
        o.start(at)
        o.stop(at + 1.2)
      })
      setSound('playing')
      void ctx.resume().then(() => setTimeout(() => { setSound('done'); void ctx.close() }, 1900)).catch(() => setSound('failed'))
    } catch { setSound('failed') }
  }, [])
  const [status, setStatus] = useState<Status>({ kind: 'ready' })
  const [hidden, setHidden] = useState(false)
  const [hover, setHover] = useState(false)
  const [menu, setMenu] = useState(false)
  const busy = useRef<AbortController | null>(null)
  const atRef = useRef(-1)
  const statusRef = useRef<Status>({ kind: 'ready' })
  const t0 = useRef<number | null>(null)
  const t1 = useRef<number | null>(null)

  useEffect(() => {
    if (new URLSearchParams(location.search).get('present') === '1') store.set(FLAG, '1')
    try { if (localStorage.getItem('plux.pin')) store.set(FLAG, '1') } catch { /* storage blocked */ } // pinned by /demo
    if (store.get(FLAG) !== '1') return
    const saved = store.get(AT)
    const n = saved === null ? NaN : Number(saved) // Number(null) is 0: a fresh tab would skip the first checkpoint
    if (Number.isInteger(n) && n >= 0 && n < checkpoints.length) { atRef.current = n; setAt(n) }
    t0.current = readTime(T0)
    t1.current = readTime(T1)
    setHidden(store.get(HIDE) !== '0') // hidden unless Shift+H showed it in this tab
    setOn(true)
    showCursor() // the drawn pointer is on screen for the whole demo, not only while a click runs
    /* no keyboard focus rings while presenting: Enter drives the demo, so every focus looks like a keyboard one and the
       browser ringed things like a pack as it came up (11 Dec) */
    if (!document.getElementById('plux-present-norings')) {
      const st = document.createElement('style')
      st.id = 'plux-present-norings'
      st.textContent = ':focus-visible, :focus-visible::after, :focus-visible::before { outline: none !important; }'
      document.head.appendChild(st)
    }
    armRecorder() // Shift+R records the presenter's own hand (recorder.ts)
    warmArena()
  }, [])

  /** Sends the current state to the notes window, if it is open. Reads refs only, so it never changes. */
  const push = useCallback(() => {
    const index = Math.max(atRef.current, 0)
    const cp = checkpoints[index]
    if (!cp) return
    const s = statusRef.current
    updateNotes({
      cp, index, total: checkpoints.length, upFirst: atRef.current < 0, next: checkpoints[index + 1] ?? null,
      state: s.kind,
      status: s.kind === 'running' ? `Running, step ${s.step} of ${s.of}` : s.kind === 'stalled' ? `Stalled: ${s.hint} by hand` : 'Ready',
      t0: t0.current, t1: t1.current,
    })
  }, [])

  useEffect(() => {
    statusRef.current = status
    if (on) push()
  }, [on, at, status, push])

  const run = useCallback(async (start: number, from = 0, dir: 1 | -1 = 1) => {
    if (busy.current || start < 0 || start >= checkpoints.length) return
    if (start === 0 && from === 0) store.del(STALLED) // a new run from the top forgets the last rehearsal's stalls
    /* a fallback stop runs only when the stop it covers for stalled; otherwise step over it */
    let i = start
    const skip = (k: number) => {
      const cover = checkpoints[k]?.fallbackFor
      return from === 0 && !!cover && !stalledIds().includes(cover)
    }
    while (i >= 0 && i < checkpoints.length && skip(i)) i += dir
    if (i < 0 || i >= checkpoints.length) return
    const stop = new AbortController()
    busy.current = stop
    atRef.current = i
    setAt(i)
    setStarted(true)
    store.set(AT, String(i))
    setMenu(false)
    if (from === 0 || !t1.current) {
      const now = Date.now()
      if (!t0.current) { t0.current = now; store.set(T0, String(now)) }
      t1.current = now
      store.set(T1, String(now))
    }
    const cp = checkpoints[i]!
    setStatus({ kind: 'running', step: from, of: cp.steps.length })
    warmArena() // the record can change on any stop (a proof, a goal switch): keep the Arena's copy fresh
    const r = await runCheckpoint(cp, stop.signal, (step, of) => {
      store.set(RUN, JSON.stringify({ i, step, t: Date.now() }))
      setStatus({ kind: 'running', step, of })
    }, from)
    store.del(RUN)
    busy.current = null
    const ids = stalledIds().filter((x) => x !== cp.id)
    store.set(STALLED, JSON.stringify(r.ok ? ids : [...ids, cp.id]))
    setStatus(r.ok ? { kind: 'ready' } : { kind: 'stalled', hint: r.hint })
  }, [])

  /* Some places (Admin) load as a whole new page, which ends the run mid-checkpoint. Pick it up from where it was:
     after the step that navigated, or at the step that was cut off. */
  useEffect(() => {
    if (!on) return
    let pending: { i: number; step: number; t: number } | null = null
    try { pending = JSON.parse(store.get(RUN) ?? 'null') } catch { pending = null }
    store.del(RUN)
    if (!pending || Date.now() - pending.t > 45000) return
    const cp = checkpoints[pending.i]
    const cut = cp?.steps[pending.step - 1]
    if (!cp || !cut) return
    void run(pending.i, 'go' in cut ? pending.step : pending.step - 1)
  }, [on, run])

  const next = useCallback(() => void run(Math.min(atRef.current + 1, checkpoints.length - 1)), [run])
  const back = useCallback(() => void run(Math.max(atRef.current - 1, 0), 0, -1), [run])
  const restart = useCallback(() => {
    const now = Date.now()
    store.del(STALLED)
    t0.current = now
    t1.current = now
    store.set(T0, String(now))
    store.set(T1, String(now))
    push()
  }, [push])

  /** Opens (or focuses) the notes window. Must be called from a key press or click, or the browser blocks the pop-up. */
  const openNotes = useCallback(() => {
    if (notesOpen()) { focusNotes(); return }
    const w = window.open('', NOTES_NAME, 'width=560,height=720')
    if (!w) return
    attachNotes(w, { next, back, restart })
    store.set(NOTES, '1')
    push()
  }, [next, back, restart, push])

  /* After a full page load the notes window is still there but its buttons point at the old page: write it again. */
  useEffect(() => {
    if (!on || store.get(NOTES) !== '1' || notesOpen()) return
    try {
      const w = window.open('', NOTES_NAME)
      if (w && isNotesWindow(w)) { attachNotes(w, { next, back, restart }); push(); return }
      w?.close() // a fresh blank window: there was no notes window any more
    } catch { /* blocked: Shift+N opens it again */ }
    store.del(NOTES)
  }, [on, next, back, restart, push])

  useEffect(() => { if (on) store.set(HIDE, hidden ? '1' : '0') }, [on, hidden])

  useEffect(() => {
    if (!on) return
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'PageDown' || e.key === 'PageUp') {
        e.preventDefault()
        if (e.key === 'PageDown') next()
        else back()
        return
      }
      /* 11 Dec: on the onboarding name screen, Enter (box empty, or N01 typed by hand) always starts the demo from
         checkpoint 1, whatever the last rehearsal left: the run types N01 and the replay takes it from there. */
      const hero = document.querySelector<HTMLTextAreaElement>('.v2-talk[data-mode="hero"] #v2-say')
      const splash = !document.querySelector('.v2-talk') // still on the splash: the name box comes next
      const starting = busy.current && atRef.current === 0
      /* Shift+Enter is Next everywhere, even with the cursor in a text box (11 Dec) */
      const shiftEnter = e.key === 'Enter' && e.shiftKey && e.isTrusted && !e.ctrlKey && !e.metaKey && !e.altKey
      if (e.key === 'Enter' && e.isTrusted && !e.ctrlKey && !e.metaKey && !e.altKey && !starting
        && location.pathname.startsWith('/onboarding') && (splash || (hero && (shiftEnter || /^(n01)?$/i.test(hero.value.trim()))))) {
        e.preventDefault()
        e.stopPropagation()
        if (e.repeat) return
        /* a run left over from a rehearsal (waiting on something that will never come) is dropped first */
        busy.current?.abort()
        let tries = 0
        const go = () => { if (!busy.current) void run(0); else if (++tries < 40) setTimeout(go, 100) }
        go()
        return
      }
      if (shiftEnter) {
        e.preventDefault()
        e.stopPropagation()
        if (!e.repeat && !starting) next()
        return
      }
      /* Enter = Next while the run lasts. A script-sent Enter (the runner's own key steps) and Enter in a text field
         pass through; after the last checkpoint Enter belongs to the app again, for the judges' questions. */
      if (e.key === 'Enter' && e.isTrusted && !e.shiftKey && !e.ctrlKey && !e.metaKey && !e.altKey && !filled(e.target)
        && !(atRef.current >= checkpoints.length - 1 && statusRef.current.kind !== 'running')) {
        e.preventDefault()
        e.stopPropagation()
        if (!e.repeat) next()
        return
      }
      if (!e.shiftKey || e.ctrlKey || e.metaKey || e.altKey || e.repeat || typing(e.target)) return
      if (e.code === 'KeyH') { e.preventDefault(); setHidden((h) => !h); setHover(false); setMenu(false) }
      else if (e.code === 'KeyN') { e.preventDefault(); openNotes() }
    }
    // capture phase: an open sheet traps keys and makes this control inert, but a clicker's Page Down still gets through
    addEventListener('keydown', onKey, true)
    return () => removeEventListener('keydown', onKey, true)
  }, [on, next, back, openNotes, run])

  /* The team code, bottom right on the onboarding name screen before the demo starts (like the deck's cover); the
  first Enter runs a checkpoint and it goes (a saved stop from an earlier run doesn't hide it). Shown even when the pill is hidden. */
  const teamCode = on && !started && typeof location !== 'undefined' && location.pathname.startsWith('/onboarding') ? (
    <>
    <button type="button" data-demo-soundcheck="" onClick={checkSound} onMouseDown={(e) => e.preventDefault()}
      style={{ position: 'fixed', top: 24, right: 28, zIndex: TOP - 1, display: 'flex', alignItems: 'center', gap: 8, height: 34, padding: '0 14px', borderRadius: 17, border: '1px solid rgba(255,255,255,.16)', background: 'rgba(20,24,28,.55)', backdropFilter: 'blur(8px)', color: sound === 'failed' ? '#ffb4a8' : 'rgba(255,255,255,.82)', font: '600 13px/1 system-ui, sans-serif', cursor: 'pointer', outline: 'none' }}>
      <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
        <path d="M11 5 6 9H3v6h3l5 4V5z" />
        {sound === 'playing' ? <><path d="M15.5 8.5a5 5 0 0 1 0 7" style={{ animation: 'plux-pulse 1s ease-in-out infinite' }} /><path d="M18.5 5.5a9 9 0 0 1 0 13" style={{ animation: 'plux-pulse 1s ease-in-out .3s infinite' }} /></> : <path d="M15.5 8.5a5 5 0 0 1 0 7" />}
      </svg>
      {sound === 'playing' ? 'Playing…' : sound === 'done' ? 'Sound OK · again' : sound === 'failed' ? 'No sound · try again' : 'Audio check'}
    </button>
    <div data-demo-teamcode="" aria-label="Team code 5709" style={{ position: 'fixed', right: 40, bottom: 32, zIndex: TOP - 1, textAlign: 'right', pointerEvents: 'none', lineHeight: 1 }}>
      <div style={{ fontSize: 15, fontWeight: 700, letterSpacing: '.16em', color: 'rgba(255,255,255,.62)', marginBottom: 7 }}>TEAM CODE</div>
      <div style={{ fontSize: 46, fontWeight: 800, letterSpacing: '.01em', color: '#e3b46a' }}>5709</div>
    </div>
    <style>{'@keyframes plux-pulse{0%,100%{opacity:1}50%{opacity:.3}}'}</style>
    </>
  ) : null
  if (!on) return null
  if (hidden) return teamCode
  const running = status.kind === 'running'
  const stalled = status.kind === 'stalled'
  const dot = running ? '#f5a524' : stalled ? '#ef4444' : '#4ade80'

  return (
    <>
    {teamCode}
    <div data-demo-presenter="" data-state={status.kind} data-at={at} data-hint={stalled ? status.hint : undefined} aria-label="Presenter" style={{ position: 'fixed', right: 12, bottom: 12, zIndex: TOP, display: 'flex', flexDirection: 'column', alignItems: 'flex-end', gap: 6 }}
      onMouseEnter={() => setHover(true)} onMouseLeave={() => { setHover(false); setMenu(false) }}>
      <style>{'@keyframes plux-pulse{0%,100%{opacity:1}50%{opacity:.3}}'}</style>
      {hover && stalled && <div role="status" style={{ ...panel, padding: '6px 10px', color: '#ffb4a8', maxWidth: 320 }}>{status.hint} by hand</div>}
      {hover && menu && (
        <ol style={{ ...panel, margin: 0, padding: 4, listStyle: 'none', maxHeight: 260, overflow: 'auto', minWidth: 220 }}>
          {checkpoints.map((c, i) => (
            <li key={c.id}>
              <button type="button" {...noFocus} disabled={running} onClick={() => void run(i)}
                style={{ ...quiet, width: '100%', textAlign: 'left', fontWeight: i === at ? 700 : 500, color: i === at ? '#fff' : undefined }}>
                {i + 1}. {c.title}
              </button>
            </li>
          ))}
        </ol>
      )}
      <div style={{ ...panel, height: 26, display: 'flex', alignItems: 'center', gap: 4, padding: '0 9px', borderRadius: 13, opacity: hover ? 0.95 : 0.35, transition: 'opacity .2s' }}>
        <i aria-hidden="true" style={{ width: 8, height: 8, borderRadius: 8, background: dot, marginRight: 3, animation: running ? 'plux-pulse 1s ease-in-out infinite' : 'none' }} />
        {hover && (
          <>
            <button type="button" {...noFocus} style={quiet} disabled={running || at <= 0} onClick={back}>Back</button>
            <button type="button" {...noFocus} style={quiet} disabled={running || at >= checkpoints.length - 1} onClick={next}>Next</button>
            <button type="button" {...noFocus} style={quiet} onClick={() => setMenu((m) => !m)} aria-expanded={menu}>Jump</button>
            <button type="button" {...noFocus} style={quiet} onClick={openNotes}>Notes</button>
          </>
        )}
      </div>
    </div>
    </>
  )
}
