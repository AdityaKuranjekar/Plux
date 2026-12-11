'use client'
import { useEffect } from 'react'
import { PIN_KEY, PIN_SID } from '@/api/client'

/* The one address for the live demo (11 Dec): /demo pins N01 for this browser (api/client.ts pinnedSid), turns
   presenter mode on from checkpoint 1, and opens Today. After this the top bar works as is: every place is N01.
   /demo?off removes the pin and presenter mode. */
const PRESENT = ['plux.present.at', 'plux.present.run', 'plux.present.t0', 'plux.present.t1', 'plux.present.stalled']

export default function Page() {
  useEffect(() => {
    const off = new URLSearchParams(location.search).has('off')
    try {
      if (off) {
        localStorage.removeItem(PIN_KEY)
        sessionStorage.removeItem('plux.present')
      } else {
        localStorage.setItem(PIN_KEY, PIN_SID)
        localStorage.setItem('plux.sid', PIN_SID)
        sessionStorage.setItem('plux.present', '1')
      }
      for (const k of PRESENT) sessionStorage.removeItem(k)
    } catch { /* storage blocked: the address alone still opens Today */ }
    location.replace(off ? '/today' : '/onboarding')
  }, [])
  return <div style={{ position: 'fixed', inset: 0, background: '#121815' }} />
}
