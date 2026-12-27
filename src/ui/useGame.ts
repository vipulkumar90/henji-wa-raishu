import { useRef, useState } from 'react';
import { grantClue, removeLink, tryLink } from '../engine/board';
import type { BoardState, LinkResult } from '../engine/board';
import { loadClues } from '../engine/clues';
import type { Clue } from '../engine/clues';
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
import { chapterId, volumeOf } from '../engine/chapterId';
import sample from '../generated/sample.json';
import sampleClues from '../../stories/sample.clues.json';

type StoryJson = Record<string, unknown>;
export type Chapter = { id: string; json: StoryJson; clues: unknown };
const byName = <T>(files: Record<string, T>) =>
  Object.entries(files)
    .sort(([left], [right]) => left.localeCompare(right))
    .map(([path, value]) => ({ id: chapterId(path), value }));

// The shipped game plays Vol.1 chapter by chapter; tests use the small sample story.
// Vol.2 stays out: Case 2 retells its mystery, so its chapters would give the answer away.
const testMode = import.meta.env.MODE === 'test';
const shipped = testMode
  ? [{ id: 'sample', json: sample as StoryJson, clues: sampleClues as unknown }]
  : (() => {
      const clueFiles = new Map(
        byName(
          import.meta.glob<unknown>('../../stories/vol1/*.clues.json', {
            eager: true,
            import: 'default',
          }),
        ).map(({ id, value }) => [id, value]),
      );
      return byName(
        import.meta.glob<StoryJson>('../generated/vol1/ch*.json', {
          eager: true,
          import: 'default',
        }),
      ).map(({ id, value }) => ({ id, json: value, clues: clueFiles.get(id) ?? [] }));
    })();
const catalog = new Map<string, Clue>();
const catalogErrors: string[] = [];
for (const chapter of shipped) {
  const loaded = loadClues(chapter.clues);
  for (const [id, clue] of loaded.clues) catalog.set(id, clue);
  catalogErrors.push(...loaded.errors);
}
type AppSave = Omit<Save['app'], 'clues' | 'board'>;
type ActiveGame = {
  slot: Slot;
  index: number;
  engine: ReturnType<typeof loadStory>;
  board: BoardState;
  app: AppSave;
  checkpoint: string;
  missingClues: Set<string>;
  current?: Beat | End;
};

function createEngine(game: ActiveGame, list: Chapter[], index: number) {
  return loadStory(list[index].json, {
    present: (id) => game.board.owned.includes(id),
    grantClue: (id) => collectClue(game, id),
  });
}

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

export function useGame(storage = browserStorage, chapters: Chapter[] = shipped) {
  const [settings, setSettings] = useState(() => readSettings(storage));
  const [saves, setSaves] = useState(() => slots.map((slot) => readSave(storage, slot)));
  const [current, setCurrent] = useState<Beat | End | null>(null);
  const [chapterIndex, setChapterIndex] = useState(0);
  const [casebook, setCasebook] = useState<{ yokai: string[]; notes: string[] }>({
    yokai: [],
    notes: [],
  });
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
    setCasebook(game.app.casebook);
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
    setChapterIndex(game.index);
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
    // A save from a story this build does not ship cannot be replayed; refuse without marking it corrupt.
    const index = save ? chapters.findIndex(({ id }) => id === (save.app.story ?? 'sample')) : 0;
    if (index < 0) {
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
      const game: ActiveGame = {
        slot,
        index,
        engine: undefined as unknown as ActiveGame['engine'],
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
        app: {
          casebook,
          chapter,
          story: chapters[index].id,
          ...(save?.app.lead ? { lead: save.app.lead } : {}),
        },
        checkpoint: '',
        missingClues,
      };
      game.engine = createEngine(game, chapters, index);
      if (checkpoint) game.engine.loadState(checkpoint.state);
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

  function nextChapter() {
    const game = active.current;
    if (!game || game.current?.kind !== 'end' || game.index + 1 >= chapters.length) return;
    const sameVolume = volumeOf(chapters[game.index].id) === volumeOf(chapters[game.index + 1].id);
    const lead = sameVolume ? game.engine.getVariable('lead') || game.app.lead : undefined;
    game.index += 1;
    game.engine = createEngine(game, chapters, game.index);
    if (lead) {
      game.engine.setVariable('lead', lead);
      game.app.lead = lead;
    } else delete game.app.lead;
    game.app.story = chapters[game.index].id;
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
    setCasebook({ yokai: [], notes: [] });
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
    nextChapter,
    chapter: chapterIndex,
    casebook,
    hasNextChapter: current?.kind === 'end' && chapterIndex + 1 < chapters.length,
    clues: new Set(board.owned),
    catalog,
    board,
    linkClues,
    unlinkClues,
    presentClue,
  };
}
