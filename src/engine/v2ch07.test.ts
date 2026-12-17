import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import source from '../../stories/vol2/ch07.ink?raw';
import catalogJson from '../../stories/vol2/ch07.clues.json';
import meta from '../../stories/vol2/ch07.meta.json';
import { loadClues } from './clues';
import { parseLine } from './markup';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

const plain = (text: string) => text.replace(/｜([^《]+)《[^》]+》/g, '$1');

const H = 'Read the notice beside the program.';
const G = '鉛筆 = pencil';
const R = 'Fusa sets the page again.';
const allowed = new Set([H, G, R, 'Inspect', 'Edit', 'Preview', 'Print']);
const deduction = new Set([
  'exhibits',
  'notice',
  'roster',
  'record',
  'complaint',
  'gloss',
  'edit',
  'credit_field',
  'before_field',
  'after_field',
  'recipient_field',
  'preview',
  'retry',
]);
const catalog = loadClues(catalogJson);
const json = compileInk(source, 'vol2/ch07.ink');
const runs = ['jin', 'uta'].map((lead) => {
  const text = source.replace('VAR lead = ""', `VAR lead = "${lead}"`);
  return { lead, walk: walkChapter({ json: compileInk(text, 'vol2/ch07.ink'), source: text }) };
});
const fresh = () => {
  const story = new Story(json);
  story.allowExternalFunctionFallbacks = true;
  story.BindExternalFunction('present', () => false);
  story.BindExternalFunction('grant_clue', () => undefined);
  return story;
};
const drain = (story: Story) => {
  const text: string[] = [];
  while (story.canContinue) text.push(story.Continue() ?? '');
  return text.join('');
};
const setDraft = (
  story: Story,
  credit: boolean,
  before: boolean,
  after: boolean,
  recipient: string,
) => {
  for (const [name, value] of Object.entries({ credit, before, after, recipient })) {
    story.variablesState.$(name, value);
  }
};

describe('Volume 2 Chapter 7', () => {
  it('walks both inherited leads to chapter_end, with every visible stitch reachable', () => {
    const declared = declaredNames(source);
    expect(declared.knots).toEqual(['v2_finale']);
    expect(source).not.toMatch(/~ lead =/);
    for (const { lead, walk } of runs) {
      expect(walk.stuck, lead).toEqual([]);
      expect(new Set(walk.ends.map((end) => end.stitch))).toEqual(new Set(['chapter_end']));
      expect(new Set(walk.ends.map((end) => end.vars.lead))).toEqual(new Set([lead]));
      expect(new Set(walk.ends.map((end) => end.vars.won))).toEqual(new Set(['true']));
      for (const stitch of declared.stitches.filter((name) => !meta.silent.includes(name))) {
        expect(walk.reachedStitches, `${lead}: ${stitch}`).toContain(stitch);
      }
    }
  });

  it('accepts exactly one whole draft per lead and resets every other draft together', () => {
    for (const lead of ['jin', 'uta']) {
      let wins = 0;
      let total = 0;
      for (const credit of [false, true])
        for (const before of [false, true])
          for (const after of [false, true])
            for (const recipient of ['', 'sen', 'uta', 'toki', 'fusa']) {
              const story = fresh();
              story.variablesState.$('lead', lead);
              setDraft(story, credit, before, after, recipient);
              story.ChoosePathString('v2_finale.check_print');
              const text = drain(story);
              total++;
              if (story.variablesState.$('won')) {
                wins++;
                expect([credit, before, after, recipient]).toEqual([true, true, false, 'sen']);
                expect(plain(text)).toContain('第二巻');
              } else {
                expect(plain(text)).toContain('最初の番組の山');
                expect(story.currentChoices.map((choice) => plain(choice.text))).toEqual([
                  '台からやり直す',
                ]);
                expect(
                  ['credit', 'before', 'after'].map((name) => story.variablesState.$(name)),
                ).toEqual([false, false, false]);
                expect(story.variablesState.$('recipient')).toBe('');
                expect(story.variablesState.$('submitted_clue')).toBe('');
              }
            }
      expect(total).toBe(40);
      expect(wins, lead).toBe(1);
    }
  });

  it('keeps English in every deduction and review on the exact H/G/C/R sheet', () => {
    for (const { walk } of runs) {
      for (const entry of [...walk.lines, ...walk.choiceTags]) {
        if ('text' in entry && !entry.text) continue;
        expect(tagValues(entry.tags, 'en')).toHaveLength(1);
        const en = tagValues(entry.tags, 'en')[0];
        if (deduction.has(entry.stitch)) expect(allowed.has(en), en).toBe(true);
        for (const decisive of meta.decisive) expect(en).not.toContain(decisive);
        if (en !== G) expect(en).not.toMatch(/[぀-ヿ㐀-鿿]/);
      }
      for (const entry of walk.lines.filter((line) => line.text)) {
        for (const tag of ['speaker', 'expr', 'bg'])
          expect(tagValues(entry.tags, tag)).toHaveLength(1);
        for (const segment of parseLine(entry.text)) {
          if (segment.kind === 'text') expect(segment.base).not.toMatch(/[｜《》〖〗]/);
        }
      }
    }
    expect(catalog.clues.get('保管の掲示')?.enLines).toEqual([H]);
  });

  it('makes the two masked custody drafts editable, printable and neutral after save/reload', () => {
    for (const after of [false, true]) {
      const story = fresh();
      story.ChoosePathString('v2_finale.edit');
      setDraft(story, true, true, after, 'sen');
      story.ChoosePathString('v2_finale.preview');
      drain(story);
      const saved = story.state.ToJson();
      const loaded = fresh();
      loaded.state.LoadJson(saved);
      expect(loaded.variablesState.$('after')).toBe(after);
      expect(loaded.variablesState.$('won')).toBe(false);
      expect(loaded.currentChoices.map((choice) => plain(choice.text))).toEqual([
        'この案を印刷する',
        '書く場所へ戻る',
        '紙を見直す',
      ]);
      expect(loaded.currentChoices.map((choice) => tagValues(choice.tags ?? [], 'en')[0])).toEqual([
        'Print',
        'Edit',
        'Inspect',
      ]);
      loaded.ChooseChoiceIndex(0);
      drain(loaded);
      expect(loaded.variablesState.$('won')).toBe(!after);
    }
    // The only precommitment endpoint is the original notice; there is no Japanese paraphrase.
    const protectedText = plain(source.split('= accepted')[0]);
    expect(protectedText.match(/引き渡すまで/g)).toHaveLength(1);
    expect(protectedText).not.toMatch(/そこで.*終わ|十七時.*責任.*ない/);
  });

  it('locally grants the shared handover without duplicating its global catalog entry', () => {
    expect(catalog.errors).toEqual([]);
    expect([...catalog.clues.keys()]).toEqual(['保管の掲示']);
    expect(plain(source)).toContain('LIST clues = 保管の掲示');
    for (const { walk } of runs)
      expect([...walk.grants].sort()).toEqual(['保管の掲示', '受渡記録']);
    for (const pinned of [
      '引き渡すまで、保管は制作側',
      '保管担当：ウタ',
      '開演日 十六時／K-06原画／受渡場所：アヤさんの客室／渡した人 セン／受け取った人 アヤ',
      '十七時。制作の台。空の額あり。点検用',
      '販売と返金：制作、セン',
    ])
      expect(plain(source)).toContain(pinned);
  });

  it('allows only the unordered custody link after printing and keeps it pure', () => {
    const story = fresh();
    const link = (a: string, b: string) => story.EvaluateFunction('check_link', [a, b]);
    expect(link('保管の掲示', '受渡記録')).toBe(false);
    expect(link('受渡記録', '保管の掲示')).toBe(false);
    setDraft(story, true, true, false, 'sen');
    story.ChoosePathString('v2_finale.check_print');
    drain(story);
    const state = story.state.ToJson();
    expect(link('保管の掲示', '受渡記録')).toBe(true);
    expect(link('受渡記録', '保管の掲示')).toBe(true);
    expect(link('保管の掲示', '注文書')).toBe(false);
    expect(story.variablesState.$('won')).toBe(true);
    const loaded = fresh();
    loaded.state.LoadJson(state);
    expect(loaded.EvaluateFunction('check_link', ['受渡記録', '保管の掲示'])).toBe(true);
  });

  it('keeps the refund, wages, permission, full credit and later-volume boundary on stage', () => {
    for (const { walk } of runs) {
      expect(walk.tagsSeen).toContain('note: shadow_last_bow');
      const text = walk.lines.map((line) => plain(line.text)).join('');
      for (const beat of [
        '七、八。八千円',
        'みんなに払った分は、返してもらいません',
        'アヤがうなずく。それを見てから',
        'これは、この物語の一座だけの決まり',
        'チセの台',
      ]) {
        expect(text).toContain(beat);
      }
      expect(plain(source)).toContain('# bg: cg_shadow_program');
      expect(text).not.toMatch(/豆の伝票|封じた封筒|宛名の写真/);
    }
  });
});
