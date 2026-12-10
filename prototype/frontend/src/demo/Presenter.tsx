'use client'
import { useCallback, useEffect, useRef, useState, type CSSProperties } from 'react'
import { checkpoints } from './checkpoints'
import { attachNotes, focusNotes, isNotesWindow, NOTES_NAME, notesOpen, updateNotes } from './notes'
import { runCheckpoint } from './runner'

/**
 * Presenter mode for the live demo. Off unless the address has ?present=1 (then remembered for the tab). The screen is
 * shared and recorded, so the control is a tiny pill at the bottom right (more visible on hover). Next runs the next
 * checkpoint's steps on the real screens and stops; PageDown / PageUp (a slide clicker) do Next / Back. Shift+H hides the
 * pill, Shift+N opens the speaker notes window. It binds no other key (the app uses /, Space, arrows, Enter and A to D).
 * See demo-presentation-plan.md.
 */
const FLAG = 'plux.present'
const AT = 'plux.present.at'
const RUN = 'plux.present.run' // the checkpoint and step running now, so a full page load can pick it up
const HIDE = 'plux.present.hide'
const NOTES = 'plux.present.notes' // the notes window was open, so a full page load tries to reconnect to it
const T0 = 'plux.present.t0' // when checkpoint 1 started
const T1 = 'plux.present.t1' // when the current checkpoint started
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

type Status = { kind: 'ready' } | { kind: 'running'; step: number; of: number } | { kind: 'stalled'; hint: string }

const typing = (t: EventTarget | null) => t instanceof HTMLElement && (t.isContentEditable || ['INPUT', 'TEXTAREA', 'SELECT'].includes(t.tagName))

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
    if (store.get(FLAG) !== '1') return
    const saved = store.get(AT)
    const n = saved === null ? NaN : Number(saved) // Number(null) is 0: a fresh tab would skip the first checkpoint
    if (Number.isInteger(n) && n >= 0 && n < checkpoints.length) { atRef.current = n; setAt(n) }
    t0.current = readTime(T0)
    t1.current = readTime(T1)
    setHidden(store.get(HIDE) === '1')
    setOn(true)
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

  const run = useCallback(async (i: number, from = 0) => {
    if (busy.current || i < 0 || i >= checkpoints.length) return
    const stop = new AbortController()
    busy.current = stop
    atRef.current = i
    setAt(i)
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
    const r = await runCheckpoint(cp, stop.signal, (step, of) => {
      store.set(RUN, JSON.stringify({ i, step, t: Date.now() }))
      setStatus({ kind: 'running', step, of })
    }, from)
    store.del(RUN)
    busy.current = null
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
  const back = useCallback(() => void run(Math.max(atRef.current - 1, 0)), [run])
  const restart = useCallback(() => {
    const now = Date.now()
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
      if (!e.shiftKey || e.ctrlKey || e.metaKey || e.altKey || e.repeat || typing(e.target)) return
      if (e.code === 'KeyH') { e.preventDefault(); setHidden((h) => !h); setHover(false); setMenu(false) }
      else if (e.code === 'KeyN') { e.preventDefault(); openNotes() }
    }
    // capture phase: an open sheet traps keys and makes this control inert, but a clicker's Page Down still gets through
    addEventListener('keydown', onKey, true)
    return () => removeEventListener('keydown', onKey, true)
  }, [on, next, back, openNotes])

  if (!on || hidden) return null
  const running = status.kind === 'running'
  const stalled = status.kind === 'stalled'
  const dot = running ? '#f5a524' : stalled ? '#ef4444' : '#4ade80'

  return (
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
        <span style={{ fontWeight: 700, fontVariantNumeric: 'tabular-nums' }}>{at + 1}/{checkpoints.length}</span>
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
  )
}
