/**
 * Onboarding's last card in the demo build (match.ts): the Arena's own step loader while the answers are matched, then
 * the closest demo student it found, the answers that line up ticked, and one button. OK opens Today as that student.
 */
import { useEffect, useState } from 'react'
import Icon from '@/base/Icon'
import { StepLoader } from '@/base/ds/States'
import { goal, programme } from './script'
import type { Match as Found } from './match'

const STEPS = [
  { label: 'Reading your answers', secs: 1 },
  { label: 'Comparing them with the plans we run', secs: 1 },
  { label: 'Picking the closest one', secs: 1 }
]
const STEP_MS = 760

export default function Match({ found, onOk }: { found: Found; onOk: () => void }) {
  const [at, setAt] = useState(0)
  const done = at >= STEPS.length
  useEffect(() => {
    if (done) return
    const t = setTimeout(() => setAt((a) => a + 1), STEP_MS)
    return () => clearTimeout(t)
  }, [at, done])
  const { seat, same } = found
  const rows: { k: string; v: string; on: boolean }[] = [
    { k: 'Branch', v: programme(seat.programme)?.short ?? seat.programme, on: same.includes('programme') },
    { k: 'Semester', v: String(seat.semester), on: same.includes('semester') },
    { k: 'Goal', v: goal(seat.goal)?.name ?? seat.goal, on: same.includes('goal') },
    { k: 'Hours a week', v: String(seat.hours), on: false }
  ]
  return (
    <section className="ob-match" aria-label="Your plan">
      <StepLoader steps={STEPS} at={Math.min(at, STEPS.length - 1)} state={done ? 'done' : 'working'} open={!done} />
      {done && (
        <div className="ob-match-card">
          <header>
            <small>Closest profile</small>
            <b>{seat.id}</b>
          </header>
          <dl>
            {rows.map((r) => (
              <div key={r.k} data-on={r.on ? '' : undefined}>
                <dt>{r.k}</dt>
                <dd>{r.on && <Icon name="check" size={12} />}{r.v}</dd>
              </div>
            ))}
          </dl>
          <p>Your plan starts from this one. The ticks are where your answers match.</p>
          <button type="button" className="pill accent" onClick={onOk} autoFocus>OK, open Today</button>
        </div>
      )}
    </section>
  )
}
