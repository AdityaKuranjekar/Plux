/**
 * The wait between the last answer and Today. Each line is a real step and names what it is doing (design skill:
 * "A loading state names the step it's on"). One wink, on the last line only (copy-voice: one wink per wait).
 * It sits under the chat's last message, which a new tail doesn't scroll to, so it brings itself into view.
 */
import { useEffect, useRef, useState } from 'react'
import Icon from '@/base/Icon'

/** `hold`: the last step stays running (its dot pulses) until the work behind it is done. `stepMs`: time per line. */
export default function Loader({ steps, onDone, hold = false, stepMs = 620 }: { steps: string[]; onDone: () => void; hold?: boolean; stepMs?: number }) {
  const [at, setAt] = useState(0)
  const box = useRef<HTMLOListElement>(null)
  useEffect(() => {
    box.current?.scrollIntoView({ block: 'end', behavior: 'smooth' })
  }, [at])
  useEffect(() => {
    if (at >= steps.length) {
      const t = setTimeout(onDone, Math.max(380, stepMs * 0.6))
      return () => clearTimeout(t)
    }
    if (hold && at >= steps.length - 1) return
    const t = setTimeout(() => setAt((a) => a + 1), stepMs)
    return () => clearTimeout(t)
  }, [at, steps.length, onDone, hold, stepMs])

  return (
    <ol ref={box} className="v2-load" aria-live="polite">
      {steps.map((s, i) => (
        <li key={s} data-state={i < at ? 'done' : i === at ? 'now' : 'next'}>
          <span className="v2-load-mark">{i < at ? <Icon name="check" size={14} /> : <i />}</span>
          {s}
        </li>
      ))}
    </ol>
  )
}
