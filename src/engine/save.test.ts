import { describe, expect, it } from 'vitest';
import { languageKey } from '../i18n';
import { deleteSave, readSave, readSettings, slots, writeSave, writeSettings } from './save';
import type { Save } from './save';

const save: Save = {
  version: 1,
  savedAt: '2026-12-06T00:00:00.000Z',
  inkState: '{}',
  app: {
    clues: ['合鍵'],
    board: [{ from: '合鍵', to: '青色切符' }],
    casebook: { yokai: ['kodama'], notes: ['kissaten'] },
    chapter: 'contradiction',
    difficulty: 'reading',
  },
};

function makeStorage() {
  const values = new Map<string, string>();
  return {
    values,
    getItem: (key: string) => values.get(key) ?? null,
    setItem: (key: string, value: string) => values.set(key, value),
    removeItem: (key: string) => values.delete(key),
  };
}

describe('save storage', () => {
  it('round-trips and deletes three independent, prefixed slots and stores settings separately', () => {
    const storage = makeStorage();
    for (const slot of slots) writeSave(storage, slot, save);
    writeSettings(storage, { difficulty: 'immersion' });
    expect([...storage.values.keys(), languageKey]).toEqual([
      'kd-save-1',
      'kd-save-2',
      'kd-save-3',
      'kd-settings',
      'kd-lang',
    ]);
    for (const slot of slots) expect(readSave(storage, slot)).toEqual(save);
    expect(readSettings(storage)).toEqual({ difficulty: 'immersion' });
    deleteSave(storage, 2);
    expect(readSave(storage, 2)).toBeNull();
    expect(readSave(storage, 3)).toEqual(save);
  });

  it.each([
    '{',
    JSON.stringify({ ...save, version: 0 }),
    JSON.stringify({ ...save, version: 2 }),
    JSON.stringify({ ...save, app: { ...save.app, clues: [1] } }),
  ])('ignores corrupt, malformed, and unsupported saves: %s', (value) => {
    const storage = makeStorage();
    storage.setItem('kd-save-1', value);
    storage.setItem('kd-settings', '{"difficulty":"unknown"}');
    expect(readSave(storage, 1)).toBeNull();
    expect(readSettings(storage)).toEqual({ difficulty: 'guided' });
  });
});
