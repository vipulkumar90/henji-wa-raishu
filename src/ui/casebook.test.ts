import { expect, it } from 'vitest';
import { cards, noteIds, yokaiIds } from './casebook';

it('has a card for every casebook id, of the matching kind', () => {
  for (const id of yokaiIds) expect(cards[id]?.kind, id).toBe('yokai');
  for (const id of noteIds) expect(cards[id]?.kind, id).toBe('note');
  expect(Object.keys(cards).sort()).toEqual([...yokaiIds, ...noteIds].sort());
});
