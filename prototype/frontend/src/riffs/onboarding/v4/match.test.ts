import { describe, expect, it } from 'vitest'
import { closestSeat } from './match'

describe('closestSeat', () => {
  it('is exact when branch, semester and goal are a demo student’s', () => {
    expect(closestSeat({ goal: 'GOAL_FOUNDER', programme: 'cse', semester: 3 })).toMatchObject({ seat: { id: 'S037' }, exact: true })
    expect(closestSeat({ goal: 'GOAL_QUANT', programme: 'econ', semester: 5 })).toMatchObject({ seat: { id: 'C011' }, exact: true })
    expect(closestSeat({ goal: 'GOAL_SDE', programme: 'me', semester: 3 })).toMatchObject({ seat: { id: 'N01' }, exact: true })
  })
  it('weighs the goal before the branch', () => {
    expect(closestSeat({ goal: 'GOAL_SDE', programme: 'cse', semester: 3 })).toMatchObject({ seat: { id: 'N01' }, exact: false, same: ['goal', 'semester'] })
    expect(closestSeat({ goal: 'GOAL_QUANT', programme: 'cse', semester: 3 }).seat.id).toBe('C011')
  })
  it('sends a goal none of them has to the nearest plan', () => {
    expect(closestSeat({ goal: 'GOAL_AI', programme: 'aids', semester: 5 }).seat.id).toBe('N01')
    expect(closestSeat({ goal: 'GOAL_DESIGNER', programme: 'other', semester: 1 }).seat.id).toBe('S037')
  })
  it('falls back on the branch with no goal', () => {
    expect(closestSeat({ goal: null, programme: 'econ', semester: 7 }).seat.id).toBe('C011')
    expect(closestSeat({}).seat.id).toBe('N01')
  })
})
