import { describe, expect, it } from 'vitest';
import { visibleLine } from './difficulty';
import { parseLine } from './markup';
import { speakableText } from './tts';

describe('Japanese markup', () => {
  it('parses kanji, explicit kana bases, and adjacent clues', () => {
    expect(parseLine('さあ喫茶店《きっさてん》｜お茶《おちゃ》〖合鍵〗。')).toEqual([
      { kind: 'text', base: 'さあ' },
      { kind: 'ruby', base: '喫茶店', reading: 'きっさてん' },
      { kind: 'ruby', base: 'お茶', reading: 'おちゃ' },
      { kind: 'clue', base: '合鍵' },
      { kind: 'text', base: '。' },
    ]);
    expect(parseLine('｜かな《カナ》')).toEqual([{ kind: 'ruby', base: 'かな', reading: 'カナ' }]);
    expect(parseLine('')).toEqual([]);
  });

  it.each([
    '漢字《',
    '漢字》',
    '〖合鍵',
    '合鍵〗',
    '〖〗',
    '｜漢字《》',
    '漢字《　》',
    'かな《カナ》',
    '|かな《カナ》',
    '〖漢字《かんじ》〗',
    '｜漢字《か〖ん〗じ》',
    '〖内〖外〗〗',
  ])('preserves malformed or unsupported markup as text: %s', (base) =>
    expect(parseLine(base)).toEqual([{ kind: 'text', base }]),
  );

  it('keeps an ASCII bar literal before independently valid implicit ruby', () => {
    expect(parseLine('|漢字《かんじ》')).toEqual([
      { kind: 'text', base: '|' },
      { kind: 'ruby', base: '漢字', reading: 'かんじ' },
    ]);
  });
});

describe('difficulty and speech', () => {
  const segments = parseLine('帳簿《ちょうぼ》の下に〖合鍵〗。');

  it.each([
    ['guided', true, 'always'],
    ['reading', true, 'tap'],
    ['immersion', false, 'tap'],
  ] as const)('keeps the Japanese segments in %s', (difficulty, showRuby, english) => {
    expect(visibleLine(segments, ['en: A spare key.'], difficulty)).toEqual({
      segments,
      showRuby,
      english,
    });
  });

  it('speaks ruby readings and Japanese clue text without delimiters', () => {
    expect(speakableText(segments)).toBe('ちょうぼの下に合鍵。');
  });
});
