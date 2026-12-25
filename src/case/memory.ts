import type { SafeStorage } from '../engine/storage';
import { words } from './content';

/** Days until the next review after 1, 2, 3... correct answers in a row. */
const intervals = [1, 3, 7, 14, 30];
const day = 86_400_000;

export type Card = { taps: number; box: number; due: number };
export type Memory = Record<string, Card>;
const key = 'kd-words';

export function readMemory(storage: SafeStorage): Memory {
  try {
    const value: unknown = JSON.parse(storage.getItem(key) ?? '{}');
    if (typeof value !== 'object' || value === null) return {};
    return Object.fromEntries(
      Object.entries(value as Memory).filter(
        ([id, card]) =>
          id in words && [card?.taps, card?.box, card?.due].every((n) => Number.isFinite(n)),
      ),
    );
  } catch {
    return {};
  }
}
export const writeMemory = (storage: SafeStorage, memory: Memory) =>
  storage.setItem(key, JSON.stringify(memory));

const hasKanji = (id: string) => /\p{Script=Han}/u.test(words[id].word);
const isName = (id: string) => /\(name|’s name/.test(words[id].meaning);

/** Looking a word up means it was hard: it goes back to the start and is due now. */
export function looked(memory: Memory, id: string, now = Date.now()): Memory {
  if (isName(id)) return memory;
  return { ...memory, [id]: { taps: (memory[id]?.taps ?? 0) + 1, box: 0, due: now } };
}

export function answered(memory: Memory, id: string, correct: boolean, now = Date.now()): Memory {
  const card = memory[id] ?? { taps: 0, box: 0, due: now };
  const box = correct ? Math.min(card.box + 1, intervals.length) : 0;
  return { ...memory, [id]: { ...card, box, due: correct ? now + intervals[box - 1] * day : now } };
}

/** Kanji words that are due, hardest first. */
export const dueWords = (memory: Memory, now = Date.now()) =>
  Object.keys(memory)
    .filter((id) => hasKanji(id) && memory[id].due <= now)
    .sort((a, b) => memory[b].taps - memory[a].taps);

/** The right meaning plus three others, in a stable shuffled order. */
export function choicesFor(id: string, seed: number) {
  const pool = Object.keys(words).filter(
    (other) => hasKanji(other) && !isName(other) && words[other].meaning !== words[id].meaning,
  );
  const start = (seed * 37) % pool.length;
  const others = [0, 1, 2].map((n) => pool[(start + n * 53) % pool.length]);
  others.splice(seed % 4, 0, id);
  return others;
}
