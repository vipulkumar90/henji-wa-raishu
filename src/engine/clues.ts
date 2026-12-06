const kinds = ['slip', 'sign', 'chat', 'timetable', 'object', 'note'] as const;

export type Clue = {
  id: string;
  kind: (typeof kinds)[number];
  titleJa: string;
  titleEn?: string;
  lines: string[];
  enLines?: string[];
};

const requiredFields = ['id', 'kind', 'titleJa', 'lines'];
const fields = new Set([...requiredFields, 'titleEn', 'enLines']);
const nonempty = (value: unknown): value is string =>
  typeof value === 'string' && value.trim().length > 0;
const lines = (value: unknown): value is string[] =>
  Array.isArray(value) && Array.from(value).every((entry) => typeof entry === 'string');

function isClue(value: unknown): value is Clue {
  if (typeof value !== 'object' || value === null || Array.isArray(value)) return false;
  const entry = value as Record<string, unknown>;
  return (
    Object.keys(entry).every((key) => fields.has(key)) &&
    requiredFields.every((key) => Object.hasOwn(entry, key)) &&
    nonempty(entry.id) &&
    kinds.some((kind) => kind === entry.kind) &&
    nonempty(entry.titleJa) &&
    lines(entry.lines) &&
    (!Object.hasOwn(entry, 'titleEn') || nonempty(entry.titleEn)) &&
    (!Object.hasOwn(entry, 'enLines') || lines(entry.enLines))
  );
}

export function loadClues(json: unknown) {
  const clues = new Map<string, Clue>();
  const errors: string[] = [];
  if (typeof json === 'string') {
    try {
      json = JSON.parse(json);
    } catch {
      return { clues, errors: ['Invalid clue JSON.'] };
    }
  }
  if (!Array.isArray(json)) return { clues, errors: ['Expected an array of clues.'] };

  for (const [index, entry] of json.entries()) {
    if (!isClue(entry)) {
      const id = entry?.id;
      errors.push(nonempty(id) ? `Invalid clue ID: ${id}.` : `Invalid clue at index ${index}.`);
    } else if (clues.has(entry.id)) errors.push(`Duplicate clue ID: ${entry.id}.`);
    else clues.set(entry.id, entry);
  }
  return { clues, errors };
}
