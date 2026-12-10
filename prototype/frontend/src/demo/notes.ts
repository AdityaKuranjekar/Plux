/**
 * Presenter mode, the speaker notes: a pop-up window (same origin, so we write into it directly) for the presenter's own
 * screen. Presenter.tsx opens it inside a key press or click, then pushes the state in with updateNotes().
 */
import type { Checkpoint } from './types'

export const TARGET_S = 300
export const NOTES_NAME = 'plux-notes'

export type NotesState = {
  cp: Checkpoint
  index: number
  total: number
  upFirst: boolean // nothing run yet: this is the checkpoint the next press starts
  next: Checkpoint | null
  status: string
  state: 'ready' | 'running' | 'stalled'
  t0: number | null // when checkpoint 1 started
  t1: number | null // when this checkpoint started
}
export type NotesHandlers = { next: () => void; back: () => void; restart: () => void }

const PAGE = `<!doctype html><html><head><meta charset="utf-8"><title>Plux speaker notes</title><style>
*{box-sizing:border-box}
body{margin:0;padding:22px 26px 28px;background:#0e1018;color:#f4f6fb;font:500 20px/1.45 system-ui,sans-serif}
h1{margin:0 0 6px;font-size:24px;line-height:1.25}
#status{font-size:17px;font-weight:600;margin-bottom:10px}
body[data-state=ready] #status{color:#7ee2a0}
body[data-state=running] #status{color:#f5b53d}
body[data-state=stalled] #status{color:#ff8f80}
#timers{display:flex;flex-wrap:wrap;gap:6px 22px;font-size:16px;color:#aab3c8;margin-bottom:16px;font-variant-numeric:tabular-nums}
#timers b{color:#f4f6fb}
#timers .over b{color:#f5b53d}
h2{margin:18px 0 6px;font-size:13px;letter-spacing:.12em;text-transform:uppercase;color:#8fb0ff}
ul{margin:0;padding-left:26px;font-size:26px;line-height:1.35;font-weight:600}
li{margin:4px 0}
#say{margin:0;font-size:24px;line-height:1.5;font-weight:500;white-space:pre-wrap}
#next{margin:0;font-size:18px;color:#c3cadb}
.bar{display:flex;gap:10px;margin-top:24px}
button{font:inherit;font-size:17px;font-weight:600;color:#f4f6fb;background:rgba(255,255,255,.12);border:1px solid rgba(255,255,255,.22);border-radius:10px;padding:9px 18px;cursor:pointer}
button:hover{background:rgba(255,255,255,.2)}
#nx{background:rgba(120,160,255,.35)}
#restart{margin-left:auto;font-weight:500;font-size:15px}
</style></head><body data-plux-notes="1" data-state="ready">
<h1 id="head"></h1><div id="status"></div>
<div id="timers"><span>Total <b id="tot">0:00</b></span><span id="thisw">This checkpoint <b id="cpt">0:00</b></span><span>Target ${fmt(TARGET_S * 1000)}</span></div>
<h2 id="ph">Point at</h2><ul id="point"></ul>
<h2>Say</h2><p id="say"></p>
<h2>Next up</h2><p id="next"></p>
<div class="bar"><button id="bk" type="button">Back</button><button id="nx" type="button">Next</button><button id="restart" type="button">Restart timer</button></div>
</body></html>`

let win: Window | null = null
let last: NotesState | null = null
let handlers: NotesHandlers | null = null
let tick: ReturnType<typeof setInterval> | undefined
let listKey = ''

function fmt(ms: number) {
  const s = Math.max(0, Math.floor(ms / 1000))
  return `${Math.floor(s / 60)}:${String(s % 60).padStart(2, '0')}`
}

export function notesOpen(): boolean {
  return !!win && !win.closed
}

export function focusNotes() {
  try { win?.focus() } catch { /* a window we can't reach */ }
}

/** True when `w` is a notes window we wrote earlier (it survives a full page load of the app). */
export function isNotesWindow(w: Window): boolean {
  try { return w.document.body?.dataset.pluxNotes === '1' } catch { return false }
}

/** Writes the page into `w`, wires its buttons and keys to the opener's functions, and starts the timer refresh. */
export function attachNotes(w: Window, h: NotesHandlers) {
  win = w
  handlers = h
  listKey = ''
  const d = w.document
  d.open()
  d.write(PAGE)
  d.close()
  const on = (id: string, name: keyof NotesHandlers) => d.getElementById(id)?.addEventListener('click', () => handlers?.[name]())
  on('bk', 'back')
  on('nx', 'next')
  on('restart', 'restart')
  d.addEventListener('keydown', (e) => {
    if (e.key !== 'PageDown' && e.key !== 'PageUp') return
    e.preventDefault()
    if (e.key === 'PageDown') handlers?.next()
    else handlers?.back()
  })
  clearInterval(tick)
  tick = setInterval(paint, 1000)
  paint()
}

export function updateNotes(s: NotesState) {
  last = s
  paint()
}

function paint() {
  if (!win || win.closed) {
    win = null
    clearInterval(tick)
    tick = undefined
    return
  }
  const s = last
  if (!s) return
  try {
    const d = win.document
    const set = (id: string, text: string) => {
      const e = d.getElementById(id)
      if (e && e.textContent !== text) e.textContent = text
    }
    d.body.dataset.state = s.state
    set('head', `Checkpoint ${s.index + 1} of ${s.total} · ${s.cp.title}`)
    set('status', s.upFirst ? `Up first. ${s.status}` : s.status)
    const now = Date.now()
    set('tot', fmt(s.t0 === null ? 0 : now - s.t0))
    set('cpt', fmt(s.t1 === null ? 0 : now - s.t1))
    d.getElementById('timers')?.classList.toggle('over', s.t0 !== null && now - s.t0 > TARGET_S * 1000)
    set('say', s.cp.say)
    const next = s.next ? `${s.next.title}${s.next.point?.[0] ? ` · ${s.next.point[0]}` : ''}` : 'That was the last one.'
    set('next', next)
    const points = s.cp.point ?? []
    const key = `${s.cp.id}|${points.join('|')}`
    if (key !== listKey) {
      listKey = key
      const ul = d.getElementById('point')
      ul?.replaceChildren(...points.map((p) => {
        const li = d.createElement('li')
        li.textContent = p
        return li
      }))
      const ph = d.getElementById('ph')
      if (ph) ph.style.display = points.length ? '' : 'none'
    }
    const bk = d.getElementById('bk') as HTMLButtonElement | null
    const nx = d.getElementById('nx') as HTMLButtonElement | null
    if (bk) bk.disabled = s.state === 'running' || s.upFirst || s.index <= 0
    if (nx) nx.disabled = s.state === 'running' || (!s.upFirst && s.index >= s.total - 1)
  } catch {
    /* the window went away mid-update */
  }
}
