// Speaker ids used by `# speaker:` and their Japanese display names.
export const speakers: Record<string, string> = {
  ito: '糸',
  sumi: '澄',
  naho: '奈保',
  riku: '陸',
  mame: 'まめ',
  ritsu: '律',
  kayo: '佳代',
  yae: '八重',
  towa: 'とわ',
  grandmother: '祖母',
  sen: 'セン',
  toki: 'トキ',
  fusa: 'フサ',
  aya: 'アヤ',
  jin: 'ジン',
  uta: 'ウタ',
  maker: '工房の人',
};

/** The narrator has no display name. */
export const narrator = 'narrator';

export const expressions = [
  'neutral',
  'smile',
  'surprised',
  'serious',
  'embarrassed',
  'angry',
] as const;
