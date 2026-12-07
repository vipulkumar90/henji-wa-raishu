import { expect, it } from 'vitest';
import { loadClues } from './clues';
import { tagValues } from './story';

const inks = import.meta.glob<string>('../../stories/vol1/ch*.ink', {
  eager: true,
  import: 'default',
  query: '?raw',
});
const catalogs = import.meta.glob<unknown>('../../stories/vol1/ch*.clues.json', {
  eager: true,
  import: 'default',
});
const chapterOf = (path: string) => /(ch\d+)/.exec(path)?.[1] ?? path;
const sources = Object.entries(inks)
  .map(([path, text]) => ({ id: chapterOf(path), text }))
  .sort((a, b) => a.id.localeCompare(b.id));
const catalog = new Map<string, string>(); // clue id -> declaring chapter
for (const [path, json] of Object.entries(catalogs)) {
  for (const id of loadClues(json).clues.keys()) {
    expect(catalog.has(id), `duplicate clue id ${id}`).toBe(false);
    catalog.set(id, chapterOf(path));
  }
}

it('ships seven chapters in order', () => {
  expect(sources.map((entry) => entry.id)).toEqual([
    'ch01',
    'ch02',
    'ch03',
    'ch04',
    'ch05',
    'ch06',
    'ch07',
  ]);
});

it('only references clues that an earlier or the same chapter can grant', () => {
  const granted = new Set<string>();
  for (const { id, text } of sources) {
    for (const clue of tagValues(
      text.split('#').map((part) => part.trim()),
      'clue',
    ))
      granted.add(clue);
    for (const known of catalog.keys()) {
      if (text.includes(`"${known}"`)) {
        expect(granted.has(known), `${id} uses "${known}" before any chapter grants it`).toBe(true);
      }
    }
  }
});

it('declares every LIST clue in its own chapter catalog', () => {
  for (const { id, text } of sources) {
    const list = /^LIST clues = (.+)$/m.exec(text)?.[1] ?? '';
    for (const name of list.split(',').map((part) => part.trim())) {
      expect(catalog.get(name), `${id}: ${name}`).toBe(id);
    }
  }
});
