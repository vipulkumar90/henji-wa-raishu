// Portrait files in public/art/chars, as <speaker>_<expression>. art.test.ts keeps this list honest.
export const portraitFiles = [
  'grandmother_neutral',
  'grandmother_smile',
  'ito_neutral',
  'ito_serious',
  'ito_smile',
  'kayo_neutral',
  'kayo_serious',
  'kayo_smile',
  'mame_neutral',
  'naho_neutral',
  'naho_smile',
  'riku_embarrassed',
  'riku_neutral',
  'riku_serious',
  'riku_surprised',
  'ritsu_embarrassed',
  'ritsu_neutral',
  'ritsu_serious',
  'sumi_neutral',
  'sumi_serious',
  'sumi_smile',
  'towa_neutral',
  'towa_smile',
  'towa_surprised',
  'yae_neutral',
  'yae_serious',
  'yae_smile',
] as const;

export const backgroundIds = [
  'cafe_counter_guest',
  'cafe_day',
  'cafe_day_guest',
  'cafe_night',
  'cg_finale_cup',
  'cg_hakata_spoons',
  'cg_kokura_bags',
  'cg_nagoya_basket',
  'cg_osaka_latch',
  'cg_tokyo_tray',
  'cg_wet_hand',
  'hakata_dessert',
  'hakata_shrine',
  'harbour_wakamatsu',
  'kokura_counter',
  'kokura_market',
  'nagoya_arcade',
  'nagoya_greengrocer',
  'osaka_dotonbori_night',
  'osaka_stage_door',
  'osaka_table',
  'tokyo_kappabashi',
  'tokyo_workbench',
  'wakato_dusk',
] as const;

const available = new Set<string>(portraitFiles);

/** File id for a speaker and expression; falls back to neutral, then to the speaker's first file, else null. */
export function portraitFor(speaker: string | undefined, expression: string | undefined) {
  if (!speaker) return null;
  for (const id of [`${speaker}_${expression}`, `${speaker}_neutral`])
    if (available.has(id)) return id;
  return portraitFiles.find((id) => id.startsWith(`${speaker}_`)) ?? null;
}
