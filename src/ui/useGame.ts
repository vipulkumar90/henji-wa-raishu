import { useRef, useState } from 'react';
import { grantClue, removeLink, tryLink } from '../engine/board';
import type { BoardState, LinkResult } from '../engine/board';
import { loadClues } from '../engine/clues';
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
import chapter1 from '../generated/vol1/ch01.json';
import sampleClues from '../../stories/sample.clues.json';
import chapter1Clues from '../../stories/vol1/ch01.clues.json';

// The shipped game plays Chapter 1. Tests use the small sample story; ?story=sample picks it in a browser.
const useSample =
  import.meta.env.MODE === 'test' ||
  (typeof location !== 'undefined' &&
    new URLSearchParams(location.search).get('story') === 'sample');
const storyJson = useSample ? sample : chapter1;
const { clues: catalog, errors: catalogErrors } = loadClues(
  useSample ? sampleClues : chapter1Clues,
);
const storyId = useSample ? 'sample' : 'ch01';
type AppSave = Omit<Save['app'], 'clues' | 'board'>;
type ActiveGame = {
  slot: Slot;
  engine: ReturnType<typeof loadStory>;
  board: BoardState;
  app: AppSave;
  checkpoint: string;
  missingClues: Set<string>;
  current?: Beat | End;
};

function knownClue(id: string, missingClues: Set<string>) {
  if (catalog.has(id)) return true;
  missingClues.add(id);
  return false;
}

function collectClue(game: ActiveGame, id: string) {
  if (knownClue(id, game.missingClues)) game.board = grantClue(game.board, id);
}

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

function applyTags(game: ActiveGame, tags: string[]) {
  for (const id of tagValues(tags, 'clue')) collectClue(game, id);
  const { yokai, notes } = game.app.casebook;
  game.app.casebook = {
    yokai: [...new Set([...yokai, ...tagValues(tags, 'yokai')])],
    notes: [...new Set([...notes, ...tagValues(tags, 'note')])],
  };
}

export function useGame(storage = browserStorage) {
  const [settings, setSettings] = useState(() => readSettings(storage));
  const [saves, setSaves] = useState(() => slots.map((slot) => readSave(storage, slot)));
  const [current, setCurrent] = useState<Beat | End | null>(null);
  const [board, setBoard] = useState<BoardState>({ owned: [], links: [] });
  const [error, setError] = useState<'loadError' | null>(null);
  const [missingClues, setMissingClues] = useState<string[]>([]);
  const active = useRef<ActiveGame | null>(null);

  function updateSlot(slot: Slot, state: SlotState) {
    setSaves((previous) => previous.map((entry, index) => (index + 1 === slot ? state : entry)));
  }

  function persist(game: ActiveGame) {
    const save: Save = {
      version: 1,
      savedAt: new Date().toISOString(),
      inkState: game.checkpoint,
      app: { ...game.app, clues: game.board.owned, board: game.board.links },
    };
    setBoard(game.board);
    setMissingClues([...game.missingClues]);
    writeSave(storage, game.slot, save);
    updateSlot(game.slot, { status: 'ok', save });
    setError(null);
  }

  function advance(game: ActiveGame, restoredClues: string[] = []) {
    game.checkpoint = JSON.stringify({ state: game.engine.saveState(), clues: game.board.owned });
    const beat = game.engine.next();
    if (beat.kind === 'beat') {
      applyTags(game, beat.tags);
      for (const line of [beat, ...beat.choices]) {
        for (const segment of line.segments) {
          if (segment.kind === 'clue') knownClue(segment.base, game.missingClues);
        }
      }
      if (beat.chapter) game.app.chapter = beat.chapter;
    }
    for (const clue of restoredClues) collectClue(game, clue);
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
    // A save from another story cannot be replayed here; refuse without marking it corrupt.
    if (save && (save.app.story ?? 'sample') !== storyId) {
      setError('loadError');
      return 'loadError';
    }
    const {
      clues: savedClues = [],
      board = [],
      casebook = { yokai: [], notes: [] },
      chapter = '',
    } = save?.app ?? {};
    try {
      const checkpoint = save && readCheckpoint(save.inkState);
      const missingClues = new Set<string>();
      const engine = loadStory(storyJson, {
        present: (id) => game.board.owned.includes(id),
        grantClue: (id) => collectClue(game, id),
      });
      const game: ActiveGame = {
        slot,
        engine,
        board: {
          owned: (checkpoint ? checkpoint.clues : savedClues).filter((id) =>
            knownClue(id, missingClues),
          ),
          links: board.filter(([a, b]) => {
            const knownA = knownClue(a, missingClues);
            const knownB = knownClue(b, missingClues);
            return knownA && knownB;
          }),
        },
        app: { casebook, chapter, story: storyId },
        checkpoint: '',
        missingClues,
      };
      if (checkpoint) engine.loadState(checkpoint.state);
      advance(game, savedClues);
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
      if (!choice || tagValues(choice.tags, 'present').includes(game.current.contradiction ?? ''))
        return;
      game.engine.choose(choiceIndex);
      applyTags(game, choice.tags);
    }
    advance(game);
  }

  function addClue(id: string) {
    const game = active.current;
    if (!game || game.board.owned.includes(id)) return;
    collectClue(game, id);
    persist(game);
  }

  function linkClues(a: string, b: string): LinkResult {
    const game = active.current;
    if (!game) return 'invalid';
    const { state, result } = tryLink(game.board, a, b, game.engine.tryLinkViaStory);
    if (result === 'linked') {
      game.board = state;
      persist(game);
    }
    return result;
  }

  function unlinkClues(a: string, b: string) {
    const game = active.current;
    if (!game) return;
    game.board = removeLink(game.board, a, b);
    persist(game);
  }

  function presentClue(id: string) {
    const game = active.current;
    const beat = game?.current;
    if (!game || beat?.kind !== 'beat' || !beat.contradiction || !game.board.owned.includes(id)) {
      return;
    }
    const prompt = beat.contradiction;
    const choice = beat.choices.find((entry) => tagValues(entry.tags, 'present').includes(prompt));
    if (!choice || !game.engine.presentViaStory(id, choice.index)) return;
    applyTags(game, choice.tags);
    advance(game);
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
    setBoard({ owned: [], links: [] });
    setMissingClues([]);
  }

  return {
    settings,
    saves,
    current,
    error,
    catalogErrors,
    missingClues,
    temporaryStorage: storage.temporary,
    open,
    next,
    addClue,
    remove,
    changeDifficulty,
    back,
    clues: new Set(board.owned),
    catalog,
    board,
    linkClues,
    unlinkClues,
    presentClue,
  };
}
