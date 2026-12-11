/**
 * The peak of a lesson (review K9): the card you just proved draws itself in, stroke by stroke (about 600ms), and only
 * then says "Proven" with the evidence that did it. Replay draws it again. "Open it" tears the card's pack open
 * (`celebrate`, the holo thread's openPack: src/mvp/holo/Pack.tsx), the full moment, once the student asks for it.
 */
import { useEffect, useRef, useState, type CSSProperties } from 'react'
import { journey, type Skill } from '@/base/journey'
import CardFront from './CardFront'
import { useCardStyle } from '@/base/SkillCard'
import { DeckFace } from './PlainCard'
import { openPack } from './holo/Pack'
import { PackLayers, SkillCard, openSkillPack, type Detail, type SetCard } from '@/base/cards'
import { get, sid } from '@/api/client'
import { ownCard, setCards, type RawModelTopic } from '@/riffs/cards/v2/live'

/** A student's own card (the Cards page's face, drawn from GET /model), for the reveal of a topic they just proved. */
/** The "new card" toast: a small dark pill at the bottom of the screen, over the desk. */
const TOAST: CSSProperties = {
  position: 'fixed', left: '50%', bottom: 28, translate: '-50% 0', zIndex: 40, display: 'flex', alignItems: 'center', gap: 16,
  padding: '12px 14px 12px 18px', borderRadius: 16, color: '#f3efe6',
  background: 'linear-gradient(180deg, rgba(34,44,39,.97), rgba(20,27,24,.98))', border: '1px solid rgba(255,255,255,.08)',
  boxShadow: '0 18px 50px rgba(0,0,0,.45)', animation: 'none',
}

/** The reveal's panel on the app's own dark ground: deep green glass, a hairline edge, light ink (11 Dec: it was a
 *  white paper slab on the dark screen). */
const DARK_PANEL: CSSProperties = {
  display: 'flex', gap: 24, alignItems: 'center', padding: 24, borderRadius: 20,
  background: 'linear-gradient(180deg, rgba(34,44,39,.96), rgba(20,27,24,.97))',
  border: '1px solid rgba(255,255,255,.08)', color: '#f3efe6',
  boxShadow: '0 24px 80px rgba(0,0,0,.5), inset 0 1px 0 rgba(255,255,255,.05)',
}

export type RealCard = { c: SetCard; detail?: Detail }
/** Cards stamped "proven just now" (sessionStorage, this browser only): the Cards page leads with the newest of them. */
export const JUST_PROVEN_KEY = 'plux.justProven'
export const JUST_PROVEN_MS = 30 * 60 * 1000

const findSkill = (id: string): Skill | undefined =>
  Object.values(journey.personas)
    .flatMap((p) => p.branches)
    .flatMap((b) => [...b.skills, b.more])
    .find((s) => s.id === id)

/**
 * The card's pack: it tears open, the card rises out in its foil and settles in the open view. Resolves once the
 * student has put the card back (to `home`, or it fades out) or left the screen.
 */
export async function celebrate(card: string | Skill, home?: Element | null): Promise<void> {
  const skill = typeof card === 'string' ? findSkill(card) : card
  if (skill) await openPack({ ...skill, proof: 'proven' }, { home })
}

export default function ProvenReveal({ card, title, line, real }: { card: string; title: string; line: string; real?: RealCard }) {
  const [n, setN] = useState(0)
  const [ready, setReady] = useState(!!real)
  const plain = useCardStyle() === 'plain'
  useEffect(() => {
    if (real) return undefined // the student's own card is already in hand: no sample pack first
    let live = true
    void celebrate(card).then(() => live && setReady(true))
    return () => {
      live = false
    }
  }, [card, real])
  if (real) {
    return (
      <div className="mv-reveal" key={n} data-demo="proven-reveal" data-card={real.c.id} style={DARK_PANEL}>
        <div className="mv-reveal-card" id={`reveal-${card}`} style={{ flex: 'none' }}>
          <SkillCard c={real.c} proof="proven" w={260} detail={real.detail} />
        </div>
        <div className="mv-reveal-copy" style={{ display: 'grid', gap: 8, justifyItems: 'start', maxWidth: 320 }}>
          <small style={{ color: 'var(--brand-amber, #d8a25e)', fontWeight: 700, letterSpacing: '.08em', textTransform: 'uppercase' }}>Proven</small>
          <h2 style={{ margin: 0 }}>{title}</h2>
          <p style={{ margin: 0, color: 'rgba(243,239,230,.72)' }}>{line}</p>
          <button type="button" className="pill small matte accent mv-reveal-again" data-demo="proven-open" onClick={() => void openSkillPack('bronze', real.c, 'proven', document.getElementById(`reveal-${card}`), real.detail)}>
            Open it
          </button>
        </div>
      </div>
    )
  }
  const skill = findSkill(card)
  if (!skill || !ready) return null
  return (
    <div className="mv-reveal" key={n}>
      <div className="mv-reveal-card" id={`reveal-${skill.id}`}>
        {plain ? <DeckFace skill={skill} proof="proven" as="div" /> : <CardFront skill={skill} proof="proven" as="div" draw />}
      </div>
      <div className="mv-reveal-copy">
        <small>Proven</small>
        <h2>{title}</h2>
        <p>{line}</p>
        <button type="button" className="pill small outline mv-reveal-again" onClick={() => setN(n + 1)}>
          Replay the card
        </button>
        <button type="button" className="pill small outline mv-reveal-again" onClick={() => celebrate(skill, document.getElementById(`reveal-${skill.id}`))}>
          Open it
        </button>
      </div>
    </div>
  )
}

/**
 * The moment a topic turns Proven on an answer screen: the answer's `proven_now` names the topic, GET /model names the
 * skill card it feeds, and the reveal plays with that card (the same face as /cards, foil and all). A topic that feeds
 * no card still gets the line. Mounts its own pack layers; leave it out of a page that already has them.
 */
export function ProvenNow({ topic, onClose }: { topic: { id: string; name: string }; onClose: () => void }) {
  const [real, setReal] = useState<RealCard | null | undefined>(undefined)
  useEffect(() => {
    let live = true
    void get<{ topics?: RawModelTopic[] }>(`/api/students/${sid()}/model`)
      .then((m) => {
        const row = (m.topics ?? []).find((t) => t.topic === topic.id)
        const g = setCards(m.topics).cards.find((c) => c.topics.some((t) => t.id === topic.id))
        const own = row ? ownCard(row) : null
        if (live) setReal(g ? { c: g.card, detail: g.detail } : own?.card.art ? { c: own.card } : null)
        try { sessionStorage.setItem(JUST_PROVEN_KEY, JSON.stringify({ topic: topic.id, at: Date.now() })) } catch { /* private window: the page still plays */ }
      })
      .catch(() => live && setReal(null))
    return () => { live = false }
  }, [topic.id])
  /* 11 Dec: no dialog. A toast says a card came in; tapping it opens the pack straight away (tear, turn, keep). The pack
     layers stay mounted until the pack is put away, then the toast's work is done. */
  const [opened, setOpened] = useState(false)
  const close = useRef(onClose)
  close.current = onClose
  useEffect(() => {
    if (!opened) return undefined
    let seen = false
    let gone = 0
    const t = setInterval(() => {
      const up = !!document.querySelector('.pk-hit, .kp-reveal')
      if (up) { seen = true; gone = 0 } else if (seen && ++gone >= 3) { clearInterval(t); close.current() }
    }, 250)
    const cap = setTimeout(() => { clearInterval(t); if (!seen) close.current() }, 15000)
    return () => { clearInterval(t); clearTimeout(cap) }
  }, [opened])
  if (real === undefined) return null
  const open = (e: { currentTarget: Element }) => {
    if (!real || opened) return
    setOpened(true)
    void openSkillPack('bronze', real.c, 'proven', e.currentTarget, real.detail)
  }
  return (
    <>
      {!opened && (
        <div role="status" data-demo="proven-reveal" data-card={real?.c.id} style={TOAST}>
          <span style={{ display: 'grid', gap: 2 }}>
            <small style={{ color: 'var(--brand-amber, #d8a25e)', fontWeight: 700, letterSpacing: '.08em', textTransform: 'uppercase' }}>Proven · {topic.name}</small>
            <b>{real ? 'You’ve got a new card.' : 'It’s on your record now.'}</b>
          </span>
          {real ? (
            <button type="button" className="pill small matte accent" data-demo="proven-open" onClick={open}>Open it</button>
          ) : (
            <button type="button" className="pill small ghosted" data-demo="proven-continue" onClick={onClose}>OK</button>
          )}
        </div>
      )}
      <PackLayers />
    </>
  )
}
