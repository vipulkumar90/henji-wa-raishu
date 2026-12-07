// Portrait files in public/art/chars, as <speaker>_<expression>. art.test.ts keeps this list honest.
export const portraitFiles = [
  'ito_neutral',
  'ito_serious',
  'ito_smile',
  'mame_neutral',
  'naho_neutral',
  'naho_smile',
  'riku_embarrassed',
  'riku_neutral',
  'riku_serious',
  'riku_surprised',
  'sumi_neutral',
  'sumi_serious',
  'sumi_smile',
] as const;

export const backgroundIds = ['cafe_day', 'cafe_night', 'wakato_dusk', 'cg_wet_hand'] as const;

const available = new Set<string>(portraitFiles);

/** File id for a speaker and expression; falls back to neutral, then to the speaker's first file, else null. */
export function portraitFor(speaker: string | undefined, expression: string | undefined) {
  if (!speaker) return null;
  for (const id of [`${speaker}_${expression}`, `${speaker}_neutral`])
    if (available.has(id)) return id;
  return portraitFiles.find((id) => id.startsWith(`${speaker}_`)) ?? null;
}
