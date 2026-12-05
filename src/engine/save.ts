import { isDifficulty } from './difficulty';
import type { Difficulty } from './difficulty';

export const slots = [1, 2, 3] as const;
export type Slot = (typeof slots)[number];
export type Storage = Pick<globalThis.Storage, 'getItem' | 'setItem' | 'removeItem'>;
export type Link = { from: string; to: string };
export type Settings = { difficulty: Difficulty };
export type Save = {
  version: 1;
  savedAt: string;
  inkState: string;
  app: {
    clues: string[];
    board: Link[];
    casebook: { yokai: string[]; notes: string[] };
    chapter: string;
    difficulty: Difficulty;
  };
};

const settingsKey = 'kd-settings';
const slotKey = (slot: Slot) => `kd-save-${slot}`;
const isRecord = (value: unknown): value is Record<string, unknown> =>
  typeof value === 'object' && value !== null && !Array.isArray(value);
const isStrings = (value: unknown): value is string[] =>
  Array.isArray(value) && value.every((item) => typeof item === 'string');

function read(storage: Storage, key: string): unknown {
  try {
    return JSON.parse(storage.getItem(key) ?? 'null');
  } catch {
    return null;
  }
}

function isSave(value: unknown): value is Save {
  if (!isRecord(value) || value.version !== 1 || typeof value.savedAt !== 'string') return false;
  if (typeof value.inkState !== 'string' || !isRecord(value.app)) return false;
  const { clues, board, casebook, chapter, difficulty } = value.app;
  return (
    isStrings(clues) &&
    Array.isArray(board) &&
    board.every(
      (link) => isRecord(link) && typeof link.from === 'string' && typeof link.to === 'string',
    ) &&
    isRecord(casebook) &&
    isStrings(casebook.yokai) &&
    isStrings(casebook.notes) &&
    typeof chapter === 'string' &&
    isDifficulty(difficulty)
  );
}

export function readSave(storage: Storage, slot: Slot): Save | null {
  const value = read(storage, slotKey(slot));
  return isSave(value) ? value : null;
}

export function writeSave(storage: Storage, slot: Slot, save: Save) {
  storage.setItem(slotKey(slot), JSON.stringify(save));
}

export function deleteSave(storage: Storage, slot: Slot) {
  storage.removeItem(slotKey(slot));
}

export function readSettings(storage: Storage): Settings {
  const value = read(storage, settingsKey);
  return {
    difficulty: isRecord(value) && isDifficulty(value.difficulty) ? value.difficulty : 'guided',
  };
}

export function writeSettings(storage: Storage, settings: Settings) {
  storage.setItem(settingsKey, JSON.stringify(settings));
}
