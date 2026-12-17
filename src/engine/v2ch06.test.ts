import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import dispatch from '../../stories/vol2/ch02.clues.json';
import local from '../../stories/vol2/ch06.clues.json';
import source from '../../stories/vol2/ch06.ink?raw';
import meta from '../../stories/vol2/ch06.meta.json';
import { parseLine } from './markup';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

const plain = (text: string) => text.replace(/｜([^《]+)《[^》]+》/g, '$1');

const stock = '紙月出荷票';
const pair = ['十八号の入金控え', '二十三号の入金控え'];
const fields = ['cash_a1', 'cash_a2', 'cash_j1', 'cash_j2'];
const hint = "Read each writer's entry before closing the book.";
const controls = 'Inspect / Link / Review / Close';
const retry = 'The desk is yours again.';
const gloss = '控え = copy';
const deduction = new Set(['orientation', 'desk', 'leaves', 'notice', 'gloss', 'review', 'retry']);
const leads = ['jin', 'uta'].map((lead) => {
  const text = source.replace('VAR lead = ""', `VAR lead = "${lead}"`);
  const json = compileInk(text, 'vol2/ch06.ink');
  return { lead, json, walk: walkChapter({ source: text, json }) };
});

describe('Volume 2 Chapter 6: reconcile', () => {
  it('has exactly the intended winning complete draft for each lead', () => {
    for (const { lead, walk } of leads) {
      expect(walk.stuck, lead).toEqual([]);
      expect(walk.ends.length).toBeGreaterThan(0);
      expect(new Set(walk.ends.map((end) => end.stitch))).toEqual(new Set(['chapter_end']));
      expect(walk.ends.every((end) => end.vars.won === 'true')).toBe(true);
      const attempts = walk.submissions;
      expect(new Set(attempts.map((sub) => fields.map((f) => sub.before[f]).join(','))).size).toBe(
        16,
      );
      const wins = new Set(
        attempts
          .filter((sub) => sub.after.won === 'true')
          .map((sub) =>
            [...fields.map((f) => sub.before[f]), sub.before.proposed_pair, sub.clue].join('|'),
          ),
      );
      expect([...wins], lead).toEqual([`false|true|true|false|い・う|${stock}`]);
      for (const sub of attempts.filter((attempt) => attempt.after.won !== 'true')) {
        expect(
          fields.map((f) => sub.after[f]),
          lead,
        ).toEqual(['false', 'false', 'false', 'false']);
        expect(sub.after.proposed_pair).toBe('');
        expect(sub.after.submitted_clue).toBe('');
      }
      for (const name of declaredNames(source).stitches.filter((n) => !meta.silent.includes(n))) {
        expect(walk.reachedStitches, `${lead}: ${name}`).toContain(name);
      }
      expect(walk.grants).toEqual(new Set([stock, ...pair]));
    }
  });

  it('requires both the exact exhibit and ownership, and gates the unordered board pair', () => {
    for (const { json } of leads) {
      for (const clue of [stock, ...pair, 'not-an-exhibit']) {
        for (const owned of [false, true]) {
          const story = new Story(json);
          story.allowExternalFunctionFallbacks = true;
          story.BindExternalFunction('present', (id: string) => owned && id === stock);
          while (story.canContinue) story.Continue();
          expect(story.EvaluateFunction('check_link', pair)).toBe(false);
          story.variablesState.$('cash_a2', true);
          story.variablesState.$('cash_j1', true);
          story.ChoosePathString('v2_tokyo.derive');
          while (story.canContinue) story.Continue();
          expect(story.variablesState.$('proposed_pair')).toBe('い・う');
          story.variablesState.$('submitted_clue', clue);
          story.ChooseChoiceIndex(
            story.currentChoices.find((c) => plain(c.text) === '紙を添えて、本を閉じる')!.index,
          );
          while (story.canContinue) story.Continue();
          const won = clue === stock && owned;
          expect(story.variablesState.$('won')).toBe(won);
          expect(story.EvaluateFunction('check_link', pair)).toBe(won);
          expect(story.EvaluateFunction('check_link', [...pair].reverse())).toBe(won);
          expect(story.EvaluateFunction('check_link', [stock, pair[0]])).toBe(false);
        }
      }
    }
  });

  it('uses only H/G/C/R English inside the complete live deduction', () => {
    for (const { walk } of leads) {
      const entries = [...walk.lines.filter((l) => l.text), ...walk.choiceTags];
      for (const entry of entries) {
        expect(tagValues(entry.tags, 'en')).toHaveLength(1);
        if (deduction.has(entry.stitch)) {
          expect([hint, controls, retry, gloss], entry.text).toContain(
            tagValues(entry.tags, 'en')[0],
          );
        }
        for (const form of meta.decisive) {
          expect(tagValues(entry.tags, 'en')[0]).not.toContain(form);
        }
      }
      for (const line of walk.lines.filter((l) => l.text)) {
        for (const key of ['speaker', 'expr', 'bg'])
          expect(tagValues(line.tags, key)).toHaveLength(1);
        for (const segment of parseLine(line.text)) {
          if (segment.kind === 'text') expect(segment.base).not.toMatch(/[｜《》〖〗]/);
          if (segment.kind === 'ruby') expect(segment.reading).toMatch(/^[ぁ-ゖァ-ヺー]+$/);
        }
      }
    }
  });

  it('preserves every complete mark draft and derived pair across save and reload', () => {
    for (const { json } of leads) {
      for (let mask = 0; mask < 16; mask++) {
        const story = new Story(json);
        story.allowExternalFunctionFallbacks = true;
        story.BindExternalFunction('present', () => false);
        while (story.canContinue) story.Continue();
        fields.forEach((field, bit) => story.variablesState.$(field, Boolean(mask & (1 << bit))));
        story.ChoosePathString('v2_tokyo.derive');
        while (story.canContinue) story.Continue();
        const saved = story.state.ToJson();
        const expectedPair = story.variablesState.$('proposed_pair');
        fields.forEach((field) => story.variablesState.$(field, false));
        story.state.LoadJson(saved);
        fields.forEach((field, bit) => {
          expect(story.variablesState.$(field)).toBe(Boolean(mask & (1 << bit)));
        });
        expect(story.variablesState.$('proposed_pair')).toBe(expectedPair);
        expect(story.variablesState.$('won')).toBe(false);
      }
    }
  });

  it('leaves all four one-per-buyer drafts possible under the predicate mask', () => {
    for (const { walk } of leads) {
      const leaves = walk.lines.filter(
        (l) => l.stitch === 'leaves' && /^[あいうえ]　/.test(l.text),
      );
      expect(leaves).toHaveLength(4);
      const mask = (text: string) =>
        plain(text)
          .slice(2)
          .replace(/代金八千円(?:を頂戴しました|の品をお取り置きします)/g, '代金八千円＿＿');
      expect(mask(leaves[0].text)).toBe(mask(leaves[1].text));
      expect(mask(leaves[2].text)).toBe(mask(leaves[3].text));
      expect(leaves.every((l) => tagValues(l.tags, 'expr')[0] === 'neutral')).toBe(true);
      const staged = new Set(
        walk.submissions.map((sub) => sub.before.proposed_pair).filter(Boolean),
      );
      expect(staged).toEqual(new Set(['あ・う', 'あ・え', 'い・う', 'い・え']));
    }
  });

  it('preserves the pinned proof, policy, wage record, refund promise, and post-win card', () => {
    for (const text of [
      '取り置きのみ。ご入金は別途記録します。',
      '代金八千円を頂戴しました',
      '代金八千円の品をお取り置きします',
      '入金　18号 8,000円／23号 8,000円。支出　スタッフ賃金 16,000円',
      '一枚しかないK-06の代金を、センはアヤさんとジンさんの二人から頂戴したと書いた。',
      '今、僕が立て替えて返します。来週の制作料で穴埋めします。',
    ])
      expect(plain(source)).toContain(text);
    expect(source.indexOf('# yokai: shadow_pond')).toBeGreaterThan(source.indexOf('= reconcile'));
    expect(local.map((c) => c.id)).toEqual(pair);
    expect(dispatch.some((c) => c.id === stock)).toBe(true);
    expect(plain(source)).not.toContain('??');
  });
});
