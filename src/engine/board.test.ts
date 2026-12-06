import { expect, it, vi } from 'vitest';
import { addLink, canTry, grantClue, hasLink, removeLink, tryLink } from './board';
import type { BoardState } from './board';

const empty: BoardState = { owned: [], links: [] };
const owned = grantClue(grantClue(empty, 'b'), 'a');

it('grants clues once and treats links as sorted unordered pairs', () => {
  const linked = addLink(owned, 'b', 'a');
  expect(empty.owned).toEqual([]);
  expect(grantClue(owned, 'a')).toBe(owned);
  expect(linked.links).toEqual([['a', 'b']]);
  expect(hasLink(linked, 'b', 'a')).toBe(true);
  expect(addLink(linked, 'a', 'b')).toBe(linked);
  expect(removeLink(linked, 'b', 'a')).toEqual(owned);
});

it('refuses self-links, unowned clues and duplicates without consulting Ink', () => {
  const check = vi.fn(() => true);
  const linked = addLink(owned, 'a', 'b');
  for (const [a, b] of [
    ['a', 'a'],
    ['b', 'c'],
    ['b', 'a'],
  ]) {
    expect(canTry(linked, a, b)).toBe(false);
    expect(addLink(linked, a, b)).toBe(linked);
    expect(tryLink(linked, a, b, check)).toEqual({ state: linked, result: 'invalid' });
  }
  expect(check).not.toHaveBeenCalled();
});

it('keeps a wrong attempt retryable and only records an Ink-approved pair', () => {
  const check = vi.fn().mockReturnValueOnce(false).mockReturnValueOnce(true);
  expect(tryLink(owned, 'b', 'a', check)).toEqual({ state: owned, result: 'no-link' });
  expect(canTry(owned, 'a', 'b')).toBe(true);
  expect(tryLink(owned, 'a', 'b', check)).toMatchObject({
    state: { links: [['a', 'b']] },
    result: 'linked',
  });
  expect(check.mock.calls).toEqual([
    ['a', 'b'],
    ['a', 'b'],
  ]);
});
