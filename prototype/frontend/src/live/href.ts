/** Where a link into the Board goes for a card: straight into its lesson when the backend or the stock set teaches it, the Board's picker otherwise. */
import { stockFor } from '@/scenes/stock'
import { CARD_OF, SKILL_OF } from './adapter'
import { placeHref } from '@/base/places'

export const boardHref = (card: string | undefined) => (card && (SKILL_OF[card] || stockFor(card)) ? `#board/${card}` : '#board')

/** The drawn Board lesson a topic or card opens (a stock card, or the card a backend skill is drawn as), or null when
 *  the Board has none: Today and Plan send only these to the Board (6 Dec, product lead). */
export const boardCard = (t?: string | null): string | null => (!t ? null : CARD_OF[t] ?? (stockFor(t) ? t : null))
/** Where Today's or Plan's Start goes: the topic's drawn lesson on the Board; a topic the Board has no lesson for
 *  practises in the Arena's plan desk, opened on that topic (its own address: /mvp#arena only forwards there on a fresh
 *  load, so a second tap from Today landed back on Today); no topic opens the Board's own list. Before 10 Dec it opened
 *  the Arena's front page, which read as "no questions on this topic". */
export const boardPlace = (t?: string | null, from: TapFrom = 'today') => (!t ? '/mvp#board' : boardCard(t) ? `/mvp#board/${encodeURIComponent(boardCard(t)!)}` : arenaPractice(t, from))
/** Which page the Practise tap came from: the Arena says so on its Next opponent screen. */
export type TapFrom = 'today' | 'plan'
/** The Arena home with this topic's room waiting in Up next, picked and in gold; the student slides to start it
 *  (riffs/arena/v2/Arena.tsx reads `arena/enter/<from>/<topic>`, 10 Dec, product lead). */
export const arenaPractice = (t: string, from: TapFrom = 'today') => `${placeHref('arena')}#arena/enter/${from}/${encodeURIComponent(t)}`
