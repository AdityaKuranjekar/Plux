/**
 * Presenter mode, onboarding replay: the drawn pointer fills each card in the way a student would before its answer
 * lands. It ticks both consent boxes, then goes to Agree; picks the course to prove, then Prove it; picks the goal,
 * the programme and the semester, the ways to learn, then the card's button. Ticks and picks are real clicks (the
 * card shows them); the card's own button is only pressed on screen, and the replay's answer (Flow's autoFill) lands
 * right after, so the saved answers are the student's recorded ones whatever the card holds.
 */
import { inRun, pointAt, presenting, setPace, setValue, tapReal, typeLike } from '@/demo/cursor'
import { LEARN_BY } from './script'
import type { Logged } from './autopilot'

/** The onboarding's hand runs quicker than the rest of the demo: moves take this share of their usual time. */
const ONBOARDING_PACE = 0.7

const sleep = (ms: number) => new Promise<void>((r) => setTimeout(r, ms))
const beat = () => sleep(220 + Math.random() * 260)
const norm = (s: string | null | undefined) => (s ?? '').replace(/\s+/g, ' ').trim().toLowerCase()

const shown = (el: Element) => {
  if (!el.isConnected || el.closest('.leaving, [inert]')) return false
  const r = el.getBoundingClientRect()
  return r.width > 0 && r.height > 0 && r.bottom > 0 && r.top < innerHeight
}
const last = <T extends Element>(xs: Iterable<T>) => [...xs].filter(shown).pop() ?? null

/** The card asking now: the newest visible one in the dock. */
const card = () => last(document.querySelectorAll<HTMLElement>('.v2-card'))

/** A button in the card whose words start with `text`. */
function button(root: ParentNode, sel: string, text: string | undefined) {
  const want = norm(text)
  if (!want) return null
  return [...root.querySelectorAll<HTMLElement>(sel)].filter(shown).find((b) => norm(b.textContent).startsWith(want)) ?? null
}

const on = (el: Element) => el.getAttribute('aria-pressed') === 'true' || el.getAttribute('aria-checked') === 'true' || el.hasAttribute('data-checked') || el.classList.contains('picked')

/** Picks `el` if it isn't picked yet. */
async function pick(el: HTMLElement | null) {
  if (!el || on(el)) return
  await tapReal(el)
  await beat()
}

/** Presses the card's button on screen (the answer itself lands from Flow). */
async function go(root: ParentNode | null, text?: string) {
  const b = (root && (button(root, '.v2-go', text) ?? last(root.querySelectorAll<HTMLElement>('.v2-go')))) ?? null
  if (b) await pointAt(b, true)
}

/** Fills the card for this step, then presses its button. Resolves when the hand is done; never throws. */
export async function pilotHand(step: string, a: Logged): Promise<void> {
  if (!presenting() || !inRun()) return
  setPace(ONBOARDING_PACE)
  try {
    const c = card()
    switch (step) {
      case 'consent': {
        for (const box of c ? [...c.querySelectorAll<HTMLElement>('.ui-check')] : []) await pick(box)
        return go(c)
      }
      case 'goals': {
        if (c) await pick(button(c, '.v2-pick', a.said))
        return go(c)
      }
      case 'background': {
        const [prog, sem] = (a.said ?? '').split(', semester ')
        if (c) {
          await pick(button(c, '.v2-pick', prog))
          await pick([...c.querySelectorAll<HTMLElement>('.ui-seg-item')].find((s) => norm(s.textContent) === norm(sem)) ?? null)
        }
        return go(c)
      }
      case 'time': {
        const [, session, learnBy] = (a.v as [number, number, string[]]) ?? []
        if (c) {
          await pick([...c.querySelectorAll<HTMLElement>('.ui-seg-item')].find((s) => norm(s.textContent) === `${session} min`) ?? null)
          for (const id of learnBy ?? []) await pick(button(c, '.v2-pick', LEARN_BY.find((l) => l.id === id)?.name))
        }
        return go(c)
      }
      case 'cores':
      case 'voice':
        return go(c, a.said)
      case 'cgpa':
      case 'about': {
        // a typed answer: type it into the chat box like a person, then press Send on screen
        const field = last(document.querySelectorAll<HTMLTextAreaElement>('.cht-input-text'))
        if (field && a.said && step === 'cgpa' && a.said !== 'Not sure') {
          await tapReal(field)
          await typeLike(field, a.said)
          await beat()
          const send = last(document.querySelectorAll<HTMLElement>('.cht-compose .cht-key'))
          if (send) await pointAt(send, true)
          setTimeout(() => field.isConnected && setValue(field, ''), 400) // the replay's answer has landed by then
          return
        }
        const chip = last([...document.querySelectorAll<HTMLElement>('button')].filter((b) => norm(b.textContent) === norm(a.said)))
        if (chip) await pointAt(chip, true)
        return
      }
      default: {
        // one tap answers it (a course to prove, Prove it, Type it in, Skip, Finish): press that button on screen
        const b = (c && button(c, 'button', a.said)) ?? last([...document.querySelectorAll<HTMLElement>('button')].filter((x) => norm(x.textContent).startsWith(norm(a.said)) && !!norm(a.said)))
        if (b) await pointAt(b, true)
      }
    }
  } catch {
    /* the hand is only for show: the answer still lands */
  } finally {
    setPace(1)
  }
}
