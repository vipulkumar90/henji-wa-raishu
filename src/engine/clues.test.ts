import { expect, it } from 'vitest';
import sample from '../../stories/sample.clues.json';
import { loadClues } from './clues';

it('loads sample clues by ID from parsed or raw JSON', () => {
  for (const input of [sample, JSON.stringify(sample)]) {
    const { clues, errors } = loadClues(input);
    expect(errors).toEqual([]);
    expect([...clues.keys()]).toEqual(['青色切符', '合鍵', '受付簿']);
    expect(clues.get('青色切符')?.lines[0]).toBe('〖青色切符〗');
  }
});

it('reports invalid documents, missing or unknown fields, and duplicate IDs', () => {
  const valid = { id: 'ticket', kind: 'slip', titleJa: '切符', lines: ['〖切符〗'] };
  const { clues, errors } = loadClues([
    null,
    {},
    { ...valid, kind: 'other' },
    { ...valid, lines: [1] },
    { ...valid, unknown: true },
    { ...valid, titleEn: null },
    { ...valid, enLines: 'ticket' },
    valid,
    valid,
  ]);
  expect(errors).toHaveLength(8);
  expect(errors).toContain('Invalid clue ID: ticket.');
  expect(errors).toContain('Invalid clue at index 0.');
  expect(clues.get('ticket')).toBe(valid);
  for (const input of [null, '{}', '{']) {
    expect(loadClues(input).errors).toHaveLength(1);
  }
});
