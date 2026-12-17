import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol2/ch03.clues.json';
import source from '../../stories/vol2/ch03.ink?raw';
import meta from '../../stories/vol2/ch03.meta.json';
import { loadClues } from './clues';
import { parseLine } from './markup';
import { tagValues } from './story';
import { declaredNames, stitchOf } from './walk';

const H = 'Use the slip Aya brought to supper.';
const G = '封筒 = envelope';
const R = 'Aya lays out a fresh cloth.';
const allowed = new Set([H, G, R, 'Inspect', 'Count', 'Return', 'Settle']);
const deduction = new Set([
  'exhibits',
  'receipt',
  'prices',
  'gloss',
  'count_tender',
  'count_change',
  'count_retained',
  'choose_settlement',
  'review',
  'retry',
]);
const fields = ['tender', 'change', 'retained', 'settlement'] as const;
const values = (story: Story) => fields.map((field) => story.variablesState.$(field));
const lines: { text: string; tags: string[]; stitch: string }[] = [];
const reached = new Set<string>();
const json = compileInk(source, 'vol2/ch03.ink');
const fresh = (lead = 'jin') => {
  const story = new Story(json);
  story.allowExternalFunctionFallbacks = true;
  story.BindExternalFunction('present', () => false);
  story.onError = (message) => {
    throw new Error(message);
  };
  story.variablesState.$('lead', lead);
  return story;
};
function read(story: Story, collect = false) {
  const text: string[] = [];
  while (story.canContinue) {
    const content = (story.Continue() ?? '').trim();
    text.push(content);
    if (collect) {
      const stitch = stitchOf(story.state.previousPointer.path?.toString() ?? '');
      reached.add(stitch);
      if (content) lines.push({ text: content, tags: story.currentTags ?? [], stitch });
    }
  }
  return text.join('\n');
}
function choose(story: Story, label: string, collect = false) {
  const choice = story.currentChoices.find((entry) => entry.text === label);
  expect(choice, label).toBeDefined();
  story.ChooseChoiceIndex(choice!.index);
  return read(story, collect);
}
function draft(story: Story, entries: readonly (number | string)[]) {
  fields.forEach((field, index) => story.variablesState.$(field, entries[index]));
}
function solve(story: Story, collect = false) {
  for (const [label, answer] of [
    ['アヤとして、お札を出す', '10000'],
    ['センとして、お札を返す', '2000'],
    ['レジに残す額を書く', '8000'],
    ['何の分かを書く', '代金'],
  ]) {
    choose(story, label, collect);
    choose(story, answer, collect);
  }
  return choose(story, 'この会計を閉じる', collect);
}

describe('Volume 2 Chapter 3', () => {
  it('accepts exactly one whole exchange per lead; every other draft resets all four fields', () => {
    const numbers = [-1, 0, 2000, 8000, 10000];
    for (const lead of ['jin', 'uta']) {
      const story = fresh(lead);
      read(story);
      const initial = story.state.ToJson();
      const wins: unknown[][] = [];
      let failures = 0;
      for (const tender of numbers)
        for (const change of numbers)
          for (const retained of numbers)
            for (const settlement of ['', '代金', '予約金']) {
              story.state.LoadJson(initial);
              const move = [tender, change, retained, settlement];
              draft(story, move);
              expect(story.EvaluateFunction('check_link', ['十八号のレシート', '料金表'])).toBe(
                false,
              );
              const result = choose(story, 'この会計を閉じる');
              if (story.variablesState.$('won')) {
                wins.push(move);
                expect(result).toContain('アヤの名前');
                expect(story.currentChoices).toHaveLength(0);
                expect(story.variablesState.$('lead')).toBe(lead);
                expect(result).toContain('次に開くための白いページ');
              } else {
                failures++;
                expect(values(story)).toEqual([-1, -1, -1, '']);
                expect(result).toContain('おわんの湯気が少なくなった');
                expect(result).not.toContain('アヤの名前');
                choose(story, 'もう一度、布に向かう');
                expect(story.currentChoices.some((c) => c.text === 'この会計を閉じる')).toBe(true);
              }
            }
      expect(wins, lead).toEqual([[10000, 2000, 8000, '代金']]);
      expect(failures, lead).toBe(374);
    }
  });

  it('keeps every field editable without grading and restores both plausible masked drafts', () => {
    for (const lead of ['jin', 'uta']) {
      const story = fresh(lead);
      read(story);
      for (const [menu, field] of [
        ['アヤとして、お札を出す', 'tender'],
        ['センとして、お札を返す', 'change'],
        ['レジに残す額を書く', 'retained'],
        ['何の分かを書く', 'settlement'],
      ] as const) {
        const alternatives =
          field === 'settlement' ? ['代金', '予約金'] : ['0', '2000', '8000', '10000'];
        for (const answer of alternatives) {
          const before = values(story);
          choose(story, menu);
          expect(story.currentChoices.map((c) => c.text)).toEqual(alternatives);
          choose(story, answer);
          expect(story.variablesState.$(field)).toBe(
            field === 'settlement' ? answer : Number(answer),
          );
          fields.forEach((other, index) => {
            if (other !== field) expect(story.variablesState.$(other)).toBe(before[index]);
          });
          expect(story.variablesState.$('won')).toBe(false);
        }
      }
      for (const candidate of [
        [10000, 2000, 8000, '代金'],
        [10000, 8000, 2000, '予約金'],
      ]) {
        draft(story, candidate);
        const restored = fresh(lead);
        restored.state.LoadJson(story.state.ToJson());
        expect(values(restored)).toEqual(candidate);
        const review = choose(restored, '四つの欄を見る');
        expect(review).not.toMatch(/正解|不正解|正しい|違います/);
        expect(restored.variablesState.$('won')).toBe(false);
        expect(restored.currentChoices[0].text).toBe('布に戻す');
      }
    }
  });

  it('reaches every visible stitch, both leads finish, and only then unlocks the unordered pair', () => {
    for (const lead of ['jin', 'uta']) {
      const story = fresh(lead);
      read(story, true);
      for (const label of [
        'レシートを読む',
        '料金表を読む',
        '封筒の言葉を聞く',
        '四つの欄を見る',
      ]) {
        choose(story, label, true);
        choose(story, '布に戻す', true);
      }
      choose(story, 'この会計を閉じる', true);
      choose(story, 'もう一度、布に向かう', true);
      solve(story, true);
      expect(story.variablesState.$('lead')).toBe(lead);
      expect(story.variablesState.$('won')).toBe(true);
      for (const pair of [
        ['十八号のレシート', '料金表'],
        ['料金表', '十八号のレシート'],
      ]) {
        expect(story.EvaluateFunction('check_link', pair)).toBe(true);
      }
      expect(story.EvaluateFunction('check_link', ['料金表', '料金表'])).toBe(false);
      expect(story.EvaluateFunction('check_link', ['十八号のレシート', '受渡記録'])).toBe(false);
    }
    expect(reached).toEqual(
      new Set([
        '(start)',
        ...declaredNames(source).stitches.filter((name) => !meta.silent.includes(name)),
      ]),
    );
  });

  it('uses only the H/G/C/R copy inside the deduction and neutral protected exhibit translations', () => {
    const check = (text: string) => expect(allowed.has(text), text).toBe(true);
    for (const line of lines) {
      const english = tagValues(line.tags, 'en');
      expect(english).toHaveLength(1);
      for (const key of ['speaker', 'expr', 'bg'])
        expect(tagValues(line.tags, key)).toHaveLength(1);
      if (deduction.has(line.stitch)) check(english[0]);
      for (const decisive of meta.decisive) expect(english[0]).not.toContain(decisive);
      for (const segment of parseLine(line.text)) {
        if (segment.kind === 'text') expect(segment.base).not.toMatch(/[｜《》〖〗]/);
        if (segment.kind === 'ruby') expect(segment.reading).toMatch(/^[ぁ-ゖァ-ヺー]+$/);
      }
    }
    // All choices in this chapter are live controls, including the retry choice.
    for (const match of source.matchAll(/^\+.*# en: ([^\]\n]+)\]/gm)) check(match[1]);
    for (const clue of catalogJson) for (const en of clue.enLines) expect(en).toBe(H);
    expect(source.match(/# speaker:/g)!.length).toBeGreaterThanOrEqual(120);
  });

  it('pins raw strings, distinct practice cards, unique local clues and the later handover plants', () => {
    const catalog = loadClues(catalogJson);
    expect(catalog.errors).toEqual([]);
    expect([...catalog.clues.keys()].sort()).toEqual(['十八号のレシート', '料金表'].sort());
    expect(source).toContain('LIST clues = 十八号のレシート, 料金表');
    const grants = new Set(lines.flatMap((line) => tagValues(line.tags, 'clue')));
    expect([...grants].sort()).toEqual([...catalog.clues.keys()].sort());
    for (const pinned of [
      '｜お預り《おあずかり》五百円／｜お釣《おつり》七十円',
      '代金（税込） 八千円／予約金 二千円（代金の一部）',
      'お預り一万円／お釣二千円',
      '一〇一',
      '一〇二',
    ])
      expect(source).toContain(pinned);
    expect(source).toContain('別の紙に「お預り」');
    const intake = source.slice(0, source.indexOf('= accepted'));
    expect(intake).not.toMatch(/八千円の代金が残った|一万円。センの席から二千円/);
    expect(intake).not.toContain('cg_shadow_supper');
    const handover = source.slice(source.indexOf('= carbon'));
    expect(handover).toContain('電話の帳面');
    expect(handover).toContain('一晩あずけた');
    expect(handover).toContain('立て替');
    expect(handover).not.toMatch(/こちらから|伺います|渡した人|十六時|\bdeliver(y|ed)?\b/i);
    expect(source).toContain('# note: shadow_hakata_clay');
    expect(source).toContain('=== v2_hakata ===');
  });
});
