import { isDifficulty } from './difficulty';
import type { Difficulty } from './difficulty';
import type { SafeStorage } from './storage';

export const slots = [1, 2, 3] as const;
export type Slot = (typeof slots)[number];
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
  };
};
export type SlotState = { status: 'empty' | 'corrupt' | 'old' } | { status: 'ok'; save: Save };

const settingsKey = 'kd-settings';
const slotKey = (slot: Slot) => `kd-save-${slot}`;
const isRecord = (value: unknown): value is Record<string, unknown> =>
  typeof value === 'object' && value !== null && !Array.isArray(value);
const isStrings = (value: unknown): value is string[] =>
  Array.isArray(value) && value.every((item) => typeof item === 'string');

function parse(raw: string): unknown {
  try {
    return JSON.parse(raw);
  } catch {
    return null;
  }
}

function isSave(value: unknown): value is Save {
  if (!isRecord(value) || value.version !== 1 || typeof value.savedAt !== 'string') return false;
  if (typeof value.inkState !== 'string' || !isRecord(value.app)) return false;
  const { clues, board, casebook, chapter } = value.app;
  return (
    isStrings(clues) &&
    Array.isArray(board) &&
    board.every(
      (link) => isRecord(link) && typeof link.from === 'string' && typeof link.to === 'string',
    ) &&
    isRecord(casebook) &&
    isStrings(casebook.yokai) &&
    isStrings(casebook.notes) &&
    typeof chapter === 'string'
  );
}

export function readSave(storage: SafeStorage, slot: Slot): SlotState {
  const raw = storage.getItem(slotKey(slot));
  if (raw === null) return { status: 'empty' };
  const value = parse(raw);
  if (isRecord(value) && Number.isInteger(value.version) && value.version !== 1) {
    return { status: 'old' };
  }
  return isSave(value) ? { status: 'ok', save: value } : { status: 'corrupt' };
}

export function writeSave(storage: SafeStorage, slot: Slot, save: Save) {
  storage.setItem(slotKey(slot), JSON.stringify(save));
}

export function deleteSave(storage: SafeStorage, slot: Slot) {
  storage.removeItem(slotKey(slot));
}

export function readSettings(storage: SafeStorage): Settings {
  const value = parse(storage.getItem(settingsKey) ?? 'null');
  return {
    difficulty: isRecord(value) && isDifficulty(value.difficulty) ? value.difficulty : 'guided',
  };
}

export function writeSettings(storage: SafeStorage, settings: Settings) {
  storage.setItem(settingsKey, JSON.stringify(settings));
}
