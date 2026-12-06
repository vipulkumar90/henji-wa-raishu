import { useRef, useState } from 'react';
import { isDifficulty } from '../engine/difficulty';
import {
  deleteSave,
  readSave,
  readSettings,
  slots,
  writeSave,
  writeSettings,
} from '../engine/save';
import type { Save, Slot, SlotState } from '../engine/save';
import { browserStorage } from '../engine/storage';
import { loadStory, tagValues } from '../engine/story';
import type { Beat, End } from '../engine/story';
import sample from '../generated/sample.json';

type AppSave = Save['app'];
type ActiveGame = {
  slot: Slot;
  engine: ReturnType<typeof loadStory>;
  clues: Set<string>;
  app: AppSave;
  checkpoint: string;
  current?: Beat | End;
};

// Replay the displayed beat with the inventory it originally read, even after a clue click.
function readCheckpoint(checkpoint: string): { state: string; clues: string[] } {
  const data: unknown = JSON.parse(checkpoint);
  if (
    typeof data !== 'object' ||
    data === null ||
    !('state' in data) ||
    !('clues' in data) ||
    typeof data.state !== 'string' ||
    !Array.isArray(data.clues) ||
    !data.clues.every((clue) => typeof clue === 'string')
  ) {
    throw new Error('Invalid reader checkpoint');
  }
  return { state: data.state, clues: data.clues };
}

function applyTags(app: AppSave, tags: string[], clues: Set<string>): AppSave {
  for (const id of tagValues(tags, 'clue')) clues.add(id);
  return {
    ...app,
    casebook: {
      yokai: [...new Set([...app.casebook.yokai, ...tagValues(tags, 'yokai')])],
      notes: [...new Set([...app.casebook.notes, ...tagValues(tags, 'note')])],
    },
  };
}

export function useGame(storage = browserStorage) {
  const [settings, setSettings] = useState(() => readSettings(storage));
  const [saves, setSaves] = useState(() => slots.map((slot) => readSave(storage, slot)));
  const [current, setCurrent] = useState<Beat | End | null>(null);
  const [clues, setClues] = useState<ReadonlySet<string>>(new Set());
  const [error, setError] = useState<'loadError' | null>(null);
  const active = useRef<ActiveGame | null>(null);

  function updateSlot(slot: Slot, state: SlotState) {
    setSaves((previous) => previous.map((entry, index) => (index + 1 === slot ? state : entry)));
  }

  function persist(game: ActiveGame) {
    const save: Save = {
      version: 1,
      savedAt: new Date().toISOString(),
      inkState: game.checkpoint,
      app: { ...game.app, clues: [...game.clues] },
    };
    setClues(new Set(save.app.clues));
    writeSave(storage, game.slot, save);
    updateSlot(game.slot, { status: 'ok', save });
    setError(null);
  }

  function advance(game: ActiveGame, restoredClues: string[] = []) {
    game.checkpoint = JSON.stringify({ state: game.engine.saveState(), clues: [...game.clues] });
    const beat = game.engine.next();
    if (beat.kind === 'beat') {
      game.app = applyTags(game.app, beat.tags, game.clues);
      if (beat.chapter) game.app.chapter = beat.chapter;
    }
    for (const clue of restoredClues) game.clues.add(clue);
    game.current = beat;
    setCurrent(beat);
    persist(game);
  }

  function open(slot: Slot, action: 'continue' | 'new' | 'overwrite') {
    const entry = saves[slot - 1];
    if (action === 'continue' && entry.status !== 'ok') return;
    if (action === 'new') {
      const latest = readSave(storage, slot);
      if (latest.status !== 'empty') {
        updateSlot(slot, latest);
        return;
      }
    }
    const save = action === 'continue' && entry.status === 'ok' ? entry.save : null;
    const {
      clues: savedClues = [],
      board = [],
      casebook = { yokai: [], notes: [] },
      chapter = '',
    } = save?.app ?? {};
    const app: AppSave = { clues: savedClues, board, casebook, chapter };
    try {
      const checkpoint = save && readCheckpoint(save.inkState);
      const clues = new Set(checkpoint ? checkpoint.clues : app.clues);
      const engine = loadStory(sample, {
        present: (id) => clues.has(id),
        grantClue: (id) => clues.add(id),
      });
      if (checkpoint) engine.loadState(checkpoint.state);
      const game = { slot, engine, clues, app, checkpoint: '' };
      advance(game, app.clues);
      active.current = game;
    } catch {
      if (save) updateSlot(slot, { status: 'corrupt' });
      setError('loadError');
      return 'loadError';
    }
  }

  function next(choiceIndex?: number) {
    const game = active.current;
    if (!game || game.current?.kind !== 'beat') return;
    if (choiceIndex !== undefined) {
      const choice = game.current.choices.find((candidate) => candidate.index === choiceIndex);
      if (!choice) return;
      game.engine.choose(choiceIndex);
      game.app = applyTags(game.app, choice.tags, game.clues);
    }
    advance(game);
  }

  function addClue(id: string) {
    const game = active.current;
    if (!game || game.clues.has(id)) return;
    game.clues.add(id);
    persist(game);
  }

  function remove(slot: Slot) {
    deleteSave(storage, slot);
    updateSlot(slot, { status: 'empty' });
    setError(null);
  }

  function changeDifficulty(value: unknown) {
    if (!isDifficulty(value)) return;
    const updated = { difficulty: value };
    setSettings(updated);
    writeSettings(storage, updated);
    setError(null);
  }

  function back() {
    active.current = null;
    setCurrent(null);
    setError(null);
    setClues(new Set());
  }

  return {
    settings,
    saves,
    current,
    error,
    temporaryStorage: storage.temporary,
    open,
    next,
    addClue,
    remove,
    changeDifficulty,
    back,
    clues,
  };
}
