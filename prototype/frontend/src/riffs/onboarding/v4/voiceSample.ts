/**
 * The voice card's sample: a short clip made once from the server voice (public/assets/voice/warm.mp3), so picking
 * Warm is heard at once with no model call. Only Warm has a clip. It keeps playing while the flow moves on.
 */
const CLIPS: Record<string, string> = { warm: '/assets/voice/warm.mp3' }
let current: HTMLAudioElement | null = null

export function playVoiceSample(id: string) {
  const src = CLIPS[id]
  if (!src || typeof Audio === 'undefined') return
  current?.pause()
  current = new Audio(src)
  void current.play().catch(() => {}) // blocked autoplay or a missing file: the card still works, just silent
}
