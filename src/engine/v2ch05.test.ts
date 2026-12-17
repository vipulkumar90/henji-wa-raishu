import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol2/ch05.clues.json';
import source from '../../stories/vol2/ch05.ink?raw';
import meta from '../../stories/vol2/ch05.meta.json';
import { loadClues } from './clues';
import { parseLine } from './markup';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

const plain = (text: string) => text.replace(/｜([^《]+)《[^》]+》/g, '$1');

const H = "Read the maker's order before authorizing work.";
const G = '工房 = workshop';
const C = 'Inspect / Mark / Revise / Authorize';
const R = 'The maker takes out a clean sheet.';
const allowed = new Set([H, G, C, R, ...C.split(' / ')]);
const protectedStitches = new Set([
  'intake',
  'draft',
  'order',
  'receipt',
  'hint',
  'gloss',
  'review',
  'authorize',
  'retry',
]);
const fields = ['frame', 'edge', 'size', 'shape'];
const pair = ['注文書', '返却品の受領控え'];
const json = compileInk(source, 'vol2/ch05.ink');
const catalog = loadClues(catalogJson);
const walks = ['jin', 'uta'].map((lead) => {
  const seeded = source.replace('VAR lead = ""', `VAR lead = "${lead}"`);
  return walkChapter({ json: compileInk(seeded, 'vol2/ch05.ink'), source: seeded });
});

function fresh(lead = 'jin') {
  const story = new Story(json);
  story.allowExternalFunctionFallbacks = true;
  story.BindExternalFunction('present', () => false);
  story.variablesState.$('lead', lead);
  return story;
}

function settle(story: Story) {
  const lines: { text: string; tags: string[] }[] = [];
  while (story.canContinue)
    lines.push({ text: story.Continue() ?? '', tags: story.currentTags ?? [] });
  return lines;
}

describe('Volume 2 Chapter 5: authorize the Nagoya order', () => {
  it('walks every branch and ends both unchanged leads at chapter_end', () => {
    const declared = declaredNames(source);
    for (const run of walks) {
      expect(run.stuck).toEqual([]);
      expect(run.nodeCount).toBeGreaterThan(16);
      expect(new Set(run.ends.map((end) => end.stitch))).toEqual(new Set(['chapter_end']));
      expect(run.ends.every((end) => end.vars.won === 'true')).toBe(true);
      for (const name of declared.stitches.filter((name) => !meta.silent.includes(name)))
        expect(run.reachedStitches.has(name), name).toBe(true);
    }
    expect(walks.map((run) => run.ends[0].vars.lead)).toEqual(['jin', 'uta']);
    expect(declared.knots).toEqual(['v2_nagoya']);
  });

  it('accepts exactly rows 1+3 of all 16 drafts on each lead, resetting all other drafts', () => {
    for (const lead of ['jin', 'uta']) {
      const winners: number[] = [];
      for (let mask = 0; mask < 16; mask++) {
        const story = fresh(lead);
        fields.forEach((name, i) => story.variablesState.$(name, Boolean(mask & (1 << i))));
        story.ChoosePathString('v2_nagoya.authorize');
        const lines = settle(story);
        if (story.variablesState.$('won')) {
          winners.push(mask);
          expect(story.currentChoices).toHaveLength(0);
          expect(lines.some((line) => plain(line.text).includes('額だけだがね。'))).toBe(true);
        } else {
          expect(lines.some((line) => tagValues(line.tags, 'en').includes(R))).toBe(true);
          expect(fields.map((name) => story.variablesState.$(name))).toEqual([
            true,
            true,
            true,
            true,
          ]);
          expect(
            story.currentChoices.filter((choice) => plain(choice.text).includes('この案')),
          ).toHaveLength(1);
          expect(
            lines.some((line) =>
              line.tags.some((tag) => /cg_shadow|nagoya_frame_bench|yokai:/.test(tag)),
            ),
          ).toBe(false);
        }
      }
      expect(winners).toEqual([5]);
    }
  });

  it('keeps a partly edited draft through inspection, revision and save restoration', () => {
    const story = fresh();
    settle(story);
    const choose = (part: string) => {
      const choice = story.currentChoices.find((entry) => plain(entry.text).includes(part));
      expect(choice, part).toBeDefined();
      story.ChooseChoiceIndex(choice!.index);
      settle(story);
    };
    choose('輪郭');
    choose('紙を切り抜く');
    for (const action of ['注文書を読む', '一番の紙を読む', '案を見直す', '行を直す'])
      choose(action);
    const saved = story.state.ToJson();
    const restored = fresh();
    restored.state.LoadJson(saved);
    expect(fields.map((name) => restored.variablesState.$(name))).toEqual([
      true,
      false,
      true,
      false,
    ]);
    expect(restored.variablesState.$('won')).toBe(false);
    expect(restored.EvaluateFunction('check_link', pair)).toBe(false);
    const submit = restored.currentChoices.find((choice) => plain(choice.text).includes('この案'))!;
    restored.ChooseChoiceIndex(submit.index);
    settle(restored);
    expect(restored.variablesState.$('won')).toBe(true);
  });

  it('allows only the unordered sample/order board pair after commitment', () => {
    const story = fresh();
    expect(story.EvaluateFunction('check_link', pair)).toBe(false);
    expect(story.EvaluateFunction('check_link', [...pair].reverse())).toBe(false);
    fields.forEach((name, i) => story.variablesState.$(name, i === 0 || i === 2));
    story.ChoosePathString('v2_nagoya.authorize');
    settle(story);
    for (const a of [...pair, '紙月出荷票', ''])
      for (const b of [...pair, '紙月出荷票', ''])
        expect(story.EvaluateFunction('check_link', [a, b])).toBe(
          a !== b && pair.includes(a) && pair.includes(b),
        );
  });

  it('keeps protected evidence, retries and every English aid within the copy sheet', () => {
    for (const run of walks) {
      for (const line of [...run.lines, ...run.choiceTags]) {
        const english = tagValues(line.tags, 'en');
        if (line.text.trim()) expect(english).toHaveLength(1);
        for (const text of english) {
          for (const form of meta.decisive) expect(text).not.toContain(form);
          if (protectedStitches.has(line.stitch)) expect(allowed.has(text), text).toBe(true);
        }
        if (protectedStitches.has(line.stitch)) {
          expect(
            line.tags.some((tag) => /bg: (cg_shadow_aperture|nagoya_frame_bench)/.test(tag)),
          ).toBe(false);
          expect(plain(line.text)).not.toContain('額だけだがね。');
        }
      }
      for (const text of [H, G, C, R])
        expect(run.lines.some((line) => tagValues(line.tags, 'en').includes(text))).toBe(true);
    }
    for (const clue of catalogJson) {
      expect(clue.titleEn).toBe('Inspect');
      for (const line of clue.enLines) expect(allowed.has(line)).toBe(true);
    }
  });

  it('uses the counter-neutral order and preserves the prescribed row order and closed-job literals', () => {
    const order = '見本と同じ大きさの開口部がある額／数量 2';
    expect(plain(source)).toContain(order);
    expect(plain(source)).not.toContain('額　二点');
    expect(catalogJson[0].lines.map(plain)).toContain(order);
    const rows = [
      '見本を使って枠を組む',
      '見本を使って輪郭をなぞる',
      '見本を使って内側の幅と高さをそろえる',
      '見本を使って線に沿って紙を切り抜く',
    ];
    expect(rows.map((row) => plain(source).indexOf(row))).toEqual(
      rows.map((row) => plain(source).indexOf(row)).sort((a, b) => a - b),
    );
    for (const literal of ['開演前日 K-06 返送', 'K-06受領（返却品）', '額だけだがね。'])
      expect(plain(source)).toContain(literal);
    // Mask the entire noun phrase, including its reading; the surviving quantity has no counter.
    expect(order.replace(meta.decisive[0], '＿＿')).toBe('＿＿／数量 2');
    expect(plain(source)).toContain('紙の人形を作る案');
  });

  it('grants exactly two unique catalog clues, well-formed markup and the card on either lead', () => {
    expect(catalog.errors).toEqual([]);
    expect([...catalog.clues.keys()]).toEqual(pair);
    const catalogs = import.meta.glob<{ id: string }[]>('../../stories/vol*/ch*.clues.json', {
      import: 'default',
      eager: true,
    });
    for (const id of pair) {
      const occurrences = Object.values(catalogs)
        .flat()
        .filter((entry) => entry.id === id);
      expect(occurrences, id).toHaveLength(1);
    }
    for (const run of walks) {
      expect([...run.grants].sort()).toEqual([...pair].sort());
      expect(run.tagsSeen.has('yokai: shadow_roof_stencil')).toBe(true);
      for (const line of run.lines.filter((entry) => entry.text.trim())) {
        for (const tag of ['speaker', 'expr', 'bg'])
          expect(tagValues(line.tags, tag)).toHaveLength(1);
        for (const segment of parseLine(line.text))
          if (segment.kind === 'text') expect(segment.base).not.toMatch(/[｜《》〖〗]/);
      }
    }
  });
});
