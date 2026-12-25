import wordsJson from '../generated/case1/words.json';
import docsJson from '../../stories/case1/docs.json';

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
export const docs = docsJson as Record<string, Doc>;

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
};

/** Fills the night review when the player looked up fewer than four words. */
export const keyWords = ['控え', '原票', '振替票', '立会人', '引き受ける', '本人'];
