import { sortedLink } from './board';
import type { Link } from './board';
import { isDifficulty } from './difficulty';
import type { Difficulty } from './difficulty';
import type { SafeStorage } from './storage';

export const slots = [1, 2, 3] as const;
export type Slot = (typeof slots)[number];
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
    story?: string;
    lead?: string;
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

function readLink(value: unknown): Link | null {
  if (Array.isArray(value) && value.length === 2 && isStrings(value)) {
    return sortedLink(value[0], value[1]);
  }
  if (isRecord(value) && typeof value.from === 'string' && typeof value.to === 'string') {
    return sortedLink(value.from, value.to);
  }
  return null;
}

function parseSave(value: unknown): Save | null {
  if (!isRecord(value) || value.version !== 1 || typeof value.savedAt !== 'string') return null;
  if (typeof value.inkState !== 'string' || !isRecord(value.app)) return null;
  const { clues, board, casebook, chapter, story, lead } = value.app;
  if (
    !isStrings(clues) ||
    !Array.isArray(board) ||
    !isRecord(casebook) ||
    !isStrings(casebook.yokai) ||
    !isStrings(casebook.notes) ||
    typeof chapter !== 'string'
  )
    return null;
  const links: Link[] = [];
  for (const entry of board) {
    const link = readLink(entry);
    if (!link) return null;
    const [a, b] = link;
    if (a !== b && !links.some(([left, right]) => left === a && right === b)) links.push(link);
  }
  return {
    version: 1,
    savedAt: value.savedAt,
    inkState: value.inkState,
    app: {
      clues,
      board: links,
      casebook: { yokai: casebook.yokai, notes: casebook.notes },
      chapter,
      ...(typeof story === 'string' ? { story } : {}),
      ...(typeof lead === 'string' ? { lead } : {}),
    },
  };
}

export function readSave(storage: SafeStorage, slot: Slot): SlotState {
  const raw = storage.getItem(slotKey(slot));
  if (raw === null) return { status: 'empty' };
  const value = parse(raw);
  if (isRecord(value) && Number.isInteger(value.version) && value.version !== 1) {
    return { status: 'old' };
  }
  const save = parseSave(value);
  return save ? { status: 'ok', save } : { status: 'corrupt' };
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
