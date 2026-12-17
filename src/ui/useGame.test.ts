import { expect, it, vi } from 'vitest';
import { readSave } from '../engine/save';
import { createSafeStorage } from '../engine/storage';
import type { SafeStorage } from '../engine/storage';
import sample from '../generated/sample.json';
import sampleClues from '../../stories/sample.clues.json';
import { useGame } from './useGame';

const hooks = vi.hoisted(() => ({
  cells: [] as unknown[],
  cursor: 0,
}));

vi.mock('react', () => ({
  useState<T>(initial: T | (() => T)) {
    const index = hooks.cursor++;
    if (index === hooks.cells.length) {
      hooks.cells.push(typeof initial === 'function' ? (initial as () => T)() : initial);
    }
    function setState(value: T | ((previous: T) => T)) {
      hooks.cells[index] =
        typeof value === 'function'
          ? (value as (previous: T) => T)(hooks.cells[index] as T)
          : value;
    }
    return [hooks.cells[index], setState];
  },
  useRef<T>(current: T) {
    const index = hooks.cursor++;
    if (index === hooks.cells.length) hooks.cells.push({ current });
    return hooks.cells[index];
  },
}));

function mount(storage: SafeStorage, list?: Parameters<typeof useGame>[1]) {
  hooks.cells = [];
  const renderHook = (hook: typeof useGame) => {
    hooks.cursor = 0;
    return hook(storage, list);
  };
  return () => renderHook(useGame);
}

it('continues at the displayed beat and restores a picked-up clue for present()', () => {
  const values = new Map<string, string>();
  const storage = createSafeStorage(() => ({
    getItem: (key) => values.get(key) ?? null,
    setItem: (key, value) => values.set(key, value),
    removeItem: (key) => values.delete(key),
  }));
  const render = mount(storage);
  render().changeDifficulty('immersion');
  render().open(1, 'new');
  const displayed = render().current;
  expect(displayed).toMatchObject({ kind: 'beat', chapter: 'arrival' });
  render().addClue('青色切符');
  const raw = values.get('kd-save-1')!;
  const legacy = JSON.parse(raw);
  expect(legacy.app).not.toHaveProperty('difficulty');
  legacy.app.difficulty = 'guided';
  values.set('kd-save-1', JSON.stringify(legacy));

  const resume = mount(storage);
  expect(resume().settings.difficulty).toBe('immersion');
  expect(resume().saves[0].status).toBe('ok');
  resume().open(1, 'continue');
  expect(resume().current).toEqual(displayed);
  expect(resume().clues).toEqual(new Set(['青色切符']));
  expect(JSON.parse(values.get('kd-save-1')!).app).not.toHaveProperty('difficulty');
  resume().next(1);
  resume().presentClue('青色切符');
  expect(resume().current).toMatchObject({
    tags: ['en: The owner saw the ticket and nodded.'],
  });
});

it('can continue an in-memory game when the browser blocks storage', () => {
  const storage = createSafeStorage(() => {
    throw new Error('Storage blocked');
  });
  const render = mount(storage);
  expect(render().temporaryStorage).toBe(true);
  render().open(2, 'new');
  const displayed = render().current;
  expect(displayed).toMatchObject({ kind: 'beat' });
  expect(readSave(storage, 2).status).toBe('ok');
  const resume = mount(storage);
  resume().open(2, 'continue');
  expect(resume().current).toEqual(displayed);
});

it('preserves a corrupt slot until overwrite is explicitly requested', () => {
  const storage = createSafeStorage(() => undefined);
  storage.setItem('kd-save-1', '{');
  const render = mount(storage);
  expect(render().saves[0]).toEqual({ status: 'corrupt' });
  render().open(1, 'new');
  expect(render().current).toBeNull();
  expect(storage.getItem('kd-save-1')).toBe('{');
  render().open(1, 'overwrite');
  expect(render().saves[0].status).toBe('ok');
});

it.each(['{', '{}', '{"state":"{}","clues":[]}'])(
  'reports a broken checkpoint and preserves the stored bytes: %s',
  (inkState) => {
    const storage = createSafeStorage(() => undefined);
    const render = mount(storage);
    render().open(3, 'new');
    const key = 'kd-save-3';
    const raw = JSON.stringify({ ...JSON.parse(storage.getItem(key)!), inkState });
    storage.setItem(key, raw);

    const resume = mount(storage);
    expect(resume().saves[2].status).toBe('ok');
    resume().open(3, 'continue');
    expect(resume().error).toBe('loadError');
    expect(resume().current).toBeNull();
    expect(resume().saves[2]).toEqual({ status: 'corrupt' });
    expect(storage.getItem(key)).toBe(raw);
  },
);

it('clears the current beat and clues when backing out', () => {
  const render = mount(createSafeStorage(() => undefined));
  render().open(1, 'new');
  render().addClue('青色切符');
  expect(render().clues.has('青色切符')).toBe(true);

  render().back();

  expect(render().current).toBeNull();
  expect(render().clues.size).toBe(0);
  expect(render().saves[0].status).toBe('ok');
});

it('clears a load error when backing out', () => {
  const storage = createSafeStorage(() => undefined);
  const render = mount(storage);
  render().open(1, 'new');
  const save = JSON.parse(storage.getItem('kd-save-1')!);
  storage.setItem('kd-save-1', JSON.stringify({ ...save, inkState: '{' }));
  const resume = mount(storage);
  resume().open(1, 'continue');
  expect(resume().error).toBe('loadError');

  resume().back();

  expect(resume().error).toBeNull();
});

it('refuses a save from another story without marking the slot corrupt', () => {
  const values = new Map<string, string>();
  const storage = createSafeStorage(() => ({
    getItem: (key) => values.get(key) ?? null,
    setItem: (key, value) => values.set(key, value),
    removeItem: (key) => values.delete(key),
  }));
  const render = mount(storage);
  render().open(1, 'new');
  const foreign = JSON.parse(values.get('kd-save-1')!);
  foreign.app.story = 'ch01';
  values.set('kd-save-1', JSON.stringify(foreign));

  const resume = mount(storage);
  expect(resume().open(1, 'continue')).toBe('loadError');
  expect(resume().error).toBe('loadError');
  expect(resume().saves[0].status).toBe('ok');
  expect(values.get('kd-save-1')).toBe(JSON.stringify(foreign));
});

it('moves to the next chapter at the end, keeping clues and saving the new chapter id', () => {
  const storage = createSafeStorage(() => undefined);
  const list = [
    { id: 'ch01', json: sample as Record<string, unknown>, clues: sampleClues as unknown },
    { id: 'ch02', json: sample as Record<string, unknown>, clues: sampleClues as unknown },
  ];
  const render = mount(storage, list);
  render().open(1, 'new');
  for (const id of render().catalog.keys()) render().addClue(id);
  for (let step = 0; step < 300 && render().current?.kind !== 'end'; step++) {
    const current = render().current;
    if (current?.kind === 'beat' && current.contradiction) {
      for (const id of render().board.owned) render().presentClue(id);
      if (render().current === current) render().next(current.choices.at(-1)?.index);
      continue;
    }
    render().next(current?.kind === 'beat' ? current.choices[0]?.index : undefined);
  }
  expect(render().current?.kind).toBe('end');
  expect(render().hasNextChapter).toBe(true);
  const owned = [...render().board.owned];

  render().nextChapter();

  expect(render().current?.kind).toBe('beat');
  expect(render().board.owned).toEqual(owned);
  const save = readSave(storage, 1);
  expect(save.status === 'ok' && save.save.app.story).toBe('ch02');
});

it('crossing into the next volume drops the carried lead but keeps clues', () => {
  const storage = createSafeStorage(() => undefined);
  const list = [
    { id: 'ch07', json: sample as Record<string, unknown>, clues: sampleClues as unknown },
    { id: 'v2ch01', json: sample as Record<string, unknown>, clues: sampleClues as unknown },
  ];
  const render = mount(storage, list);
  render().open(1, 'new');
  for (const id of render().catalog.keys()) render().addClue(id);
  for (let step = 0; step < 300 && render().current?.kind !== 'end'; step++) {
    const current = render().current;
    if (current?.kind === 'beat' && current.contradiction) {
      for (const id of render().board.owned) render().presentClue(id);
      if (render().current === current) render().next(current.choices.at(-1)?.index);
      continue;
    }
    render().next(current?.kind === 'beat' ? current.choices[0]?.index : undefined);
  }
  const owned = [...render().board.owned];
  render().nextChapter();
  const save = readSave(storage, 1);
  expect(save.status === 'ok' && save.save.app.story).toBe('v2ch01');
  expect(save.status === 'ok' && save.save.app.lead).toBeUndefined();
  expect(render().board.owned).toEqual(owned);
});
