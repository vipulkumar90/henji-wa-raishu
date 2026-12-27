import wordsJson from '../generated/words.json';
import docs1 from '../../stories/case1/docs.json';
import docs2 from '../../stories/case2/docs.json';

export type Word = {
  word: string;
  reading: string;
  meaning: string;
  /** Japanese, English, Tatoeba sentence id. */
  example?: string[];
};
/** [parts as [base, reading?], word key?] */
export type Token = [string[][], string?];
export type Doc = { title: string; en: string; lines: string[][] };

export const words = wordsJson.entries as Record<string, Word>;
const lines = wordsJson.lines as unknown as Record<string, Token[]>;
export const docs = { ...docs1, ...docs2 } as Record<string, Doc>;

export const tokensFor = (text: string): Token[] => lines[text] ?? [[[[text]][0]]];

/** Names and tricky readings are ours, so spell them out for the browser's voice. */
export const spoken = (text: string) =>
  tokensFor(text)
    .map(([parts, key]) =>
      parts.map(([base, reading]) => (key && !/^\d/.test(key) && reading) || base).join(''),
    )
    .join('');

export type Option = { id: string; label: string; item?: string };
export type Order =
  | { kind: 'mix'; groups: { name: string; options: Option[] }[] }
  | { kind: 'sequence'; options: Option[] };

const drink = {
  name: '飲み物',
  options: [
    { id: 'blend', label: 'ブレンド', item: 'blend' },
    { id: 'iced', label: 'アイスコーヒー', item: 'iced' },
  ],
};
const coffee: Order = {
  kind: 'mix',
  groups: [
    drink,
    {
      name: '砂糖',
      options: [
        { id: 'sugar', label: '入れる', item: 'sugar' },
        { id: 'nosugar', label: '入れない' },
      ],
    },
    {
      name: 'ミルク',
      options: [
        { id: 'none', label: 'なし' },
        { id: 'in', label: '入れる', item: 'milky' },
        { id: 'side', label: '別に出す', item: 'milk' },
      ],
    },
  ],
};
const fill = (id: string, name: string): { name: string; options: Option[] } => ({
  name,
  options: [
    { id: `${id}-full`, label: 'コーヒー', item: 'blend' },
    { id: `${id}-empty`, label: '何も入れない', item: id },
  ],
});

/** What each `# order:` lets the player prepare. The joined ids become the Ink variable `served`. */
export const orders: Record<string, Order> = {
  ito: coffee,
  riku: coffee,
  kayo: { kind: 'mix', groups: [fill('white', '白いカップ'), fill('navy', '紺のカップ')] },
  ritsu: {
    kind: 'mix',
    groups: [
      {
        name: '律さん',
        options: [
          { id: 'me-blend', label: 'ブレンド', item: 'blend' },
          { id: 'me-iced', label: 'アイスコーヒー', item: 'iced' },
        ],
      },
      {
        name: '奈保さん',
        options: [
          { id: 'naho-now', label: '今、入れる', item: 'blend' },
          { id: 'naho-later', label: 'まだ入れない', item: 'white' },
        ],
      },
    ],
  },
  naho: {
    kind: 'sequence',
    options: [
      { id: 'naho', label: '奈保', item: 'milky' },
      { id: 'kayo', label: '佳代', item: 'white' },
      { id: 'ito', label: '糸', item: 'blend' },
    ],
  },
  // Case 2
  toki: {
    kind: 'mix',
    groups: [
      drink,
      {
        name: '砂糖',
        options: [
          { id: 'sugar-more', label: '多め', item: 'sugar' },
          { id: 'sugar-less', label: '少なめ', item: 'sugar' },
          { id: 'sugar-none', label: 'なし' },
        ],
      },
      {
        name: 'ミルク',
        options: [
          { id: 'milk-more', label: '多め', item: 'milk' },
          { id: 'milk-less', label: '少なめ', item: 'milk' },
          { id: 'milk-none', label: 'なし' },
        ],
      },
    ],
  },
  sen: {
    kind: 'mix',
    groups: [
      {
        name: 'センさん',
        options: [
          { id: 'sen-blend', label: 'ブレンド', item: 'blend' },
          { id: 'sen-water', label: '水', item: 'water' },
        ],
      },
      {
        name: 'ほかの三人',
        options: [
          { id: 'crew-blend', label: 'ブレンド', item: 'blend' },
          { id: 'crew-water', label: '水', item: 'water' },
        ],
      },
    ],
  },
  aya: {
    kind: 'mix',
    groups: [
      {
        name: '席',
        options: [
          { id: 'seat-window', label: '窓際' },
          { id: 'seat-back', label: '奥の席' },
        ],
      },
      {
        name: 'トースト',
        options: [
          { id: 'toast-now', label: '今、出す', item: 'toast' },
          { id: 'toast-later', label: 'まだ出さない' },
        ],
      },
      {
        name: '飲み物',
        options: [
          { id: 'drink-now', label: '今、出す', item: 'blend' },
          { id: 'drink-later', label: 'まだ出さない' },
        ],
      },
    ],
  },
  jin: {
    kind: 'mix',
    groups: [
      drink,
      {
        name: '領収書',
        options: [
          { id: 'receipt', label: '付ける', item: 'receipt' },
          { id: 'nothing', label: '付けない' },
        ],
      },
      {
        name: '名前',
        options: [
          { id: 'to-shop', label: '店の名前' },
          { id: 'to-jin', label: 'ジン様' },
        ],
      },
    ],
  },
  asa: {
    kind: 'sequence',
    options: [
      { id: 'uta', label: 'ウタ', item: 'milky' },
      { id: 'fusa', label: 'フサ', item: 'white' },
      { id: 'jin', label: 'ジン', item: 'iced' },
    ],
  },
  uta: {
    kind: 'mix',
    groups: [
      {
        name: 'ウタさん',
        options: [
          { id: 'uta-blend', label: 'ブレンド', item: 'blend' },
          { id: 'uta-iced', label: 'アイスコーヒー', item: 'iced' },
        ],
      },
      {
        name: 'センさん',
        options: [
          { id: 'sen-water', label: '水', item: 'water' },
          { id: 'sen-blend', label: 'ブレンド', item: 'blend' },
        ],
      },
    ],
  },
};

export type CaseId = 'case1' | 'case2';
/** `keyWords` fill the night review when the player looked up fewer than four words. */
export const cases: Record<CaseId, { title: string; art: string; keyWords: string[] }> = {
  case1: {
    title: '六杯目は、まだ',
    art: 'cg_wet_hand',
    keyWords: ['控え', '原票', '振替票', '立会人', '引き受ける', '本人'],
  },
  case2: {
    title: '影だけ、売約済み',
    art: 'cg_shadow_bow',
    keyWords: ['原画', '保管', '引き渡す', '領収書', '取り置き', '制作'],
  },
};
