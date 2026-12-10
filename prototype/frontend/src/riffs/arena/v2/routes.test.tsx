// @vitest-environment happy-dom
/* Review fix 1 (round 3): rooms only /mvp draws open without the Arena record. */
import { act, cleanup, render, screen, waitFor } from '@testing-library/react'
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import '@/plux/register'
import Arena from './Arena'

const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), { status, headers: { 'content-type': 'application/json' } })

beforeEach(() => {
  vi.spyOn(console, 'warn').mockImplementation(() => undefined)
  vi.spyOn(console, 'error').mockImplementation(() => undefined)
})
afterEach(() => {
  cleanup()
  vi.unstubAllGlobals()
  vi.restoreAllMocks()
  location.hash = ''
})

describe('v2 Arena routes', () => {
  it('#arena/rapid opens while GET /arena fails', async () => {
    const fetch = vi.fn(async (input: RequestInfo | URL, init?: RequestInit) => {
      const url = String(input)
      if (/\/arena$/.test(url)) return Promise.reject(new TypeError('fetch failed'))
      if (/rapid-fire\/next$/.test(url) && init?.method === 'POST')
        return json({ done: false, progress: { asked: 0, min: 3, max: 8 }, topic: { name: 'Heaps' }, question: { item_id: 'q', format: 'mcq', text: 'Which is linear?', options: ['O(n)', 'O(n²)'] } })
      return json({ detail: 'not here' }, 404)
    })
    vi.stubGlobal('fetch', fetch)
    location.hash = 'arena/rapid'
    await act(async () => {
      render(<Arena />)
    })
    expect(await screen.findByText('Which is linear?')).toBeTruthy()
    expect(screen.queryByText('Your record didn’t load.')).toBeNull()
  })

  it('a room that reads the record still waits for it (the mock says the record failed)', async () => {
    vi.stubGlobal('fetch', vi.fn(async () => Promise.reject(new TypeError('fetch failed'))))
    location.hash = 'arena/mock'
    await act(async () => {
      render(<Arena />)
    })
    expect(await screen.findByText('Your record didn’t load.')).toBeTruthy()
  })

  it('Practice on Plan lands on the home: the topic alone in Up next, picked and gold, and no room opens by itself', async () => {
    const urls: string[] = []
    vi.stubGlobal('fetch', vi.fn(async (input: RequestInfo | URL) => {
      const url = String(input)
      urls.push(url)
      if (/\/arena$/.test(url)) return json({ goal: 'backend', levels: {}, played: [], plan: { topics: ['Forces'], n: 3 } })
      if (/\/plan\/loop$/.test(url)) return json({ room: 'plan', title: 'Practice: your plan', loop: true, n: 3, next_topic: 'graphs', topics: [{ topic: 'force_vectors_moments', name: 'Force vectors and moments' }] })
      if (/\/today$/.test(url)) return json({ step: { topic: 'graphs', topic_name: 'Graphs' }, alternatives: [] })
      return json({ detail: 'not here' }, 404)
    }))
    location.hash = 'arena/enter/plan/force_vectors_moments'
    await act(async () => {
      render(<Arena />)
    })
    const row = await screen.findByRole('radio', { name: /Force vectors and moments/ })
    expect(row.getAttribute('aria-checked')).toBe('true')
    await waitFor(() => expect(row.className).toMatch(/\bhot\b/))
    expect(row.closest('.ak-roster-group')?.querySelector('.ak-roster-word')?.textContent).toBe('Up next')
    expect(screen.getAllByText(/You picked this on Plan · 5 questions · 10 min/).length).toBeGreaterThan(0)
    expect(location.hash).toBe('')
    expect(urls.some((u) => /\/blocks\//.test(u))).toBe(false)
  })
})
