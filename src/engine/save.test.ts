import { describe, expect, it } from 'vitest';
import { languageKey } from '../i18n';
import { deleteSave, readSave, readSettings, slots, writeSave, writeSettings } from './save';
import type { Save } from './save';
import { createSafeStorage } from './storage';

const save: Save = {
  version: 1,
  savedAt: '2026-12-06T00:00:00.000Z',
  inkState: '{}',
  app: {
    clues: ['合鍵'],
    board: [['合鍵', '青色切符']],
    casebook: { yokai: ['kodama'], notes: ['kissaten'] },
    chapter: 'contradiction',
  },
};

function makeStorage() {
  const values = new Map<string, string>();
  const storage = createSafeStorage(() => ({
    getItem: (key: string) => values.get(key) ?? null,
    setItem: (key: string, value: string) => values.set(key, value),
    removeItem: (key: string) => values.delete(key),
  }));
  return { values, storage };
}

describe('save storage', () => {
  it('round-trips and deletes three independent, prefixed slots and stores settings separately', () => {
    const { storage, values } = makeStorage();
    for (const slot of slots) writeSave(storage, slot, save);
    writeSettings(storage, { difficulty: 'immersion' });
    expect([...values.keys(), languageKey]).toEqual([
      'kd-save-1',
      'kd-save-2',
      'kd-save-3',
      'kd-settings',
      'kd-lang',
    ]);
    for (const slot of slots) expect(readSave(storage, slot)).toEqual({ status: 'ok', save });
    expect(readSettings(storage)).toEqual({ difficulty: 'immersion' });
    deleteSave(storage, 2);
    expect(readSave(storage, 2)).toEqual({ status: 'empty' });
    expect(readSave(storage, 3)).toEqual({ status: 'ok', save });
  });

  it.each([
    ['{', 'corrupt'],
    ['null', 'corrupt'],
    [JSON.stringify({ ...save, version: 0 }), 'old'],
    [JSON.stringify({ ...save, version: 2 }), 'old'],
    [JSON.stringify({ ...save, app: { ...save.app, clues: [1] } }), 'corrupt'],
  ])('classifies %s as %s without modifying the slot', (value, status) => {
    const { storage } = makeStorage();
    storage.setItem('kd-save-1', value);
    storage.setItem('kd-settings', '{"difficulty":"unknown"}');
    expect(readSave(storage, 1)).toEqual({ status });
    expect(storage.getItem('kd-save-1')).toBe(value);
    expect(readSettings(storage)).toEqual({ difficulty: 'guided' });
  });

  it('reads legacy link objects and normalizes pair order and duplicates', () => {
    const { storage } = makeStorage();
    storage.setItem(
      'kd-save-1',
      JSON.stringify({
        ...save,
        app: {
          ...save.app,
          board: [{ from: '青色切符', to: '合鍵' }, ['合鍵', '青色切符']],
        },
      }),
    );
    expect(readSave(storage, 1)).toEqual({ status: 'ok', save });
  });
});
