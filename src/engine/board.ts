export type Link = [string, string];
export type BoardState = { owned: string[]; links: Link[] };
export type LinkResult = 'linked' | 'no-link' | 'invalid';

export function sortedLink(a: string, b: string): Link {
  return a < b ? [a, b] : [b, a];
}

export function grantClue(state: BoardState, id: string): BoardState {
  if (state.owned.includes(id)) return state;
  return { ...state, owned: [...state.owned, id] };
}

export function hasLink(state: BoardState, a: string, b: string) {
  const [first, second] = sortedLink(a, b);
  return state.links.some(([left, right]) => left === first && right === second);
}

export function canTry(state: BoardState, a: string, b: string) {
  return a !== b && state.owned.includes(a) && state.owned.includes(b) && !hasLink(state, a, b);
}

export function addLink(state: BoardState, a: string, b: string): BoardState {
  if (!canTry(state, a, b)) return state;
  return { ...state, links: [...state.links, sortedLink(a, b)] };
}

export function removeLink(state: BoardState, a: string, b: string): BoardState {
  const [first, second] = sortedLink(a, b);
  return {
    ...state,
    links: state.links.filter(([left, right]) => left !== first || right !== second),
  };
}

export function tryLink(
  state: BoardState,
  a: string,
  b: string,
  check: (a: string, b: string) => boolean,
): { state: BoardState; result: LinkResult } {
  if (!canTry(state, a, b)) return { state, result: 'invalid' };
  if (!check(...sortedLink(a, b))) return { state, result: 'no-link' };
  return { state: addLink(state, a, b), result: 'linked' };
}
