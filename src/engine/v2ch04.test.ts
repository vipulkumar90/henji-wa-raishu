import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol2/ch04.clues.json';
import source from '../../stories/vol2/ch04.ink?raw';
import meta from '../../stories/vol2/ch04.meta.json';
import { loadClues } from './clues';
import { parseLine } from './markup';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

const H = 'Use the reply about the handover.';
const G = '稽古 = rehearsal';
const R = 'The room is ready for another run.';
const allowed = new Set([H, G, R, 'Inspect', 'Walk', 'Knock', 'Call']);
const deduction = new Set([
  'exhibits',
  'reply',
  'rooms',
  'gloss',
  'walk',
  'knock',
  'draft',
  'check_call',
  'retry',
]);
const reply = '受け渡しの件、こちらからお部屋に伺います。';
const record =
  '開演日 十六時／K-06原画／受渡場所：アヤさんの客室／渡した人 セン／受け取った人 アヤ';
const catalog = loadClues(catalogJson);
const catalogs = import.meta.glob<{ id: string }[]>('../../stories/vol*/ch*.clues.json', {
  import: 'default',
  eager: true,
});
const runs = ['jin', 'uta'].map((lead) => {
  const text = source.replace('VAR lead = ""', `VAR lead = "${lead}"`);
  const json = compileInk(text, 'vol2/ch04.ink');
  return { lead, text, json, walk: walkChapter({ json, source: text }) };
});
const settle = (story: Story) => {
  const lines: string[] = [];
  while (story.canContinue) lines.push(story.Continue() ?? '');
  return lines.join('');
};
const create = (json: string) => {
  const story = new Story(json);
  story.allowExternalFunctionFallbacks = true;
  story.BindExternalFunction('present', () => false);
  return story;
};
const choose = (story: Story, label: string) => {
  const choice = story.currentChoices.find((entry) => entry.text === label);
  expect(choice, label).toBeDefined();
  story.ChooseChoiceIndex(choice!.index);
  return settle(story);
};

describe('Volume 2 Chapter 4: Osaka handover', () => {
  it('reaches every spoken stitch and only successful chapter_end for both leads', () => {
    const declared = declaredNames(source);
    expect(declared.knots).toEqual(['v2_osaka']);
    expect(source).toContain('-> v2_osaka');
    for (const { lead, walk } of runs) {
      expect(walk.stuck, lead).toEqual([]);
      expect(walk.ends.length).toBeGreaterThan(0);
      expect(new Set(walk.ends.map((end) => end.stitch))).toEqual(new Set(['chapter_end']));
      expect(new Set(walk.ends.map((end) => end.vars.lead))).toEqual(new Set([lead]));
      expect(
        new Set(walk.ends.map((end) => `${end.vars.walker}|${end.vars.door}|${end.vars.won}`)),
      ).toEqual(new Set(['セン|一〇二|true']));
      for (const stitch of declared.stitches.filter((name) => !meta.silent.includes(name))) {
        expect(walk.reachedStitches.has(stitch), `${lead}: ${stitch}`).toBe(true);
      }
    }
  });

  it('allows exactly one complete walk, rejects all other and incomplete drafts, and resets both fields', () => {
    for (const { lead, json } of runs) {
      let wins = 0;
      for (const walker of ['', 'セン', 'アヤ']) {
        for (const door of ['', '一〇一', '一〇二']) {
          const story = create(json);
          story.ChoosePathString('v2_osaka.exhibits');
          story.variablesState.$('walker', walker);
          story.variablesState.$('door', door);
          story.variablesState.$('submitted_clue', 'unrelated');
          story.ChoosePathString('v2_osaka.check_call');
          const output = settle(story);
          const won = story.variablesState.$('won') === true;
          expect(won, `${lead}:${walker}:${door}`).toBe(walker === 'セン' && door === '一〇二');
          if (won) {
            wins += 1;
            expect(output).toContain(record);
            choose(story, 'くつをはいて外へ出る');
            expect(story.currentChoices).toHaveLength(0);
          } else {
            expect(output).toContain('ウタが');
            expect(output).toContain('次の人に待ってもらいます');
            expect(output).not.toContain(record);
            for (const name of ['walker', 'door', 'submitted_clue']) {
              expect(story.variablesState.$(name)).toBe('');
            }
            expect(story.currentChoices.map((choice) => choice.text)).toEqual(['台からやり直す']);
          }
        }
      }
      expect(wins).toBe(1);
    }
  });

  it('supports local replay, persistent edits, saved drafts and a successful submission on both leads', () => {
    for (const { json } of runs) {
      const story = create(json);
      let output = settle(story);
      expect(output).not.toContain(record);
      output += choose(story, '電話の紙を開く');
      expect(output).toContain(reply);
      choose(story, '台へ戻る');
      choose(story, '部屋と鍵の表を見る');
      choose(story, '台へ戻る');
      choose(story, '歩く人を決める');
      choose(story, 'アヤの役が歩く');
      choose(story, '一〇一をノックする');
      const saved = story.state.ToJson();
      const loaded = create(json);
      loaded.state.LoadJson(saved);
      choose(loaded, '紙を開き直す');
      choose(loaded, '電話の紙を開く');
      expect(loaded.variablesState.$('walker')).toBe('アヤ');
      expect(loaded.variablesState.$('door')).toBe('一〇一');
      choose(loaded, '台へ戻る');
      choose(loaded, '歩く人を決める');
      choose(loaded, 'センの役が歩く');
      choose(loaded, '一〇二をノックする');
      expect(choose(loaded, 'この場面を呼ぶ')).toContain(record);
      expect(loaded.variablesState.$('won')).toBe(true);
    }
  });

  it('keeps every board pair false before commitment and grants only the intended unordered pair afterward', () => {
    const ids = [...catalog.clues.keys(), 'unrelated'];
    for (const { json } of runs) {
      const story = create(json);
      for (const a of ids)
        for (const b of ids) {
          expect(story.EvaluateFunction('check_link', [a, b])).toBe(false);
        }
      story.ChoosePathString('v2_osaka.exhibits');
      story.variablesState.$('walker', 'セン');
      story.variablesState.$('door', '一〇二');
      story.ChoosePathString('v2_osaka.check_call');
      settle(story);
      for (const a of ids)
        for (const b of ids) {
          const expected =
            (a === '受け渡しの返事' && b === '受渡記録') ||
            (a === '受渡記録' && b === '受け渡しの返事');
          expect(story.EvaluateFunction('check_link', [a, b])).toBe(expected);
        }
      expect(story.variablesState.$('walker')).toBe('セン');
    }
  });

  it('owns the two exact globally unique clues and grants the signed record only on reveal', () => {
    expect(catalog.errors).toEqual([]);
    const ids = [...catalog.clues.keys()].sort();
    expect(ids).toEqual(['受け渡しの返事', '受渡記録'].sort());
    expect(/^LIST clues = (.+)$/m.exec(source)![1].split(', ').sort()).toEqual(ids);
    for (const [path, entries] of Object.entries(catalogs)) {
      if (path.endsWith('/vol2/ch04.clues.json')) continue;
      for (const entry of entries) expect(ids, path).not.toContain(entry.id);
    }
    for (const { walk } of runs) {
      expect([...walk.grants].sort()).toEqual(ids);
      expect(
        walk.lines
          .filter((line) => tagValues(line.tags, 'clue').includes('受渡記録'))
          .every((line) => line.stitch === 'accepted'),
      ).toBe(true);
      expect(walk.tagsSeen.has('yokai: shadow_minoh_sketch')).toBe(true);
    }
  });

  it('uses exact pinned strings and protects the entire live deduction with H/G/C/R only', () => {
    for (const literal of [reply, record, '一〇一', '一〇二']) expect(source).toContain(literal);
    for (const { walk } of runs) {
      for (const entry of [...walk.lines, ...walk.choiceTags]) {
        if (deduction.has(entry.stitch) && entry.text) {
          expect(allowed.has(tagValues(entry.tags, 'en')[0]), entry.text).toBe(true);
        }
      }
      const before = walk.lines.filter(
        (line) => !['accepted', 'times', 'index', 'sketch', 'chapter_end'].includes(line.stitch),
      );
      for (const entry of before) {
        expect(tagValues(entry.tags, 'en').join(' ')).not.toMatch(
          /\b(deliver\w*|brings? .*aya|sen walks to|aya walks to|carr(?:y|ied|ies) .*master)\b/i,
        );
        expect(entry.text).not.toContain(record);
      }
    }
    expect(catalogJson[0].enLines).toEqual([H]);
  });

  it('keeps both reciprocal masked drafts playable with equal controls and no revealed record', () => {
    const masked = source
      .replaceAll('こちらからお部屋に伺います', '……')
      .replaceAll('｜伺《うかが》います', '……');
    const json = compileInk(masked, 'vol2/ch04-masked.ink');
    const controls: string[][] = [];
    for (const [walker, door] of [
      ['セン', '一〇二'],
      ['アヤ', '一〇一'],
    ]) {
      const story = create(json);
      story.ChoosePathString('v2_osaka.draft');
      story.variablesState.$('walker', walker);
      story.variablesState.$('door', door);
      const output = settle(story);
      expect(output).not.toContain(record);
      expect(story.variablesState.$('won')).toBe(false);
      controls.push(story.currentChoices.map((choice) => choice.text));
    }
    expect(controls[0]).toEqual(controls[1]);
    expect(controls[0]).toContain('この場面を呼ぶ');
  });

  it('provides well formed markup and one complete set of line and choice metadata', () => {
    expect(
      source.split('\n').filter((line) => line.includes('# speaker:')).length,
    ).toBeGreaterThanOrEqual(120);
    for (const { walk } of runs) {
      for (const line of walk.lines.filter((entry) => entry.text)) {
        for (const key of ['speaker', 'expr', 'bg', 'en'])
          expect(tagValues(line.tags, key)).toHaveLength(1);
        for (const part of parseLine(line.text)) {
          if (part.kind === 'text') expect(part.base).not.toMatch(/[｜《》〖〗]/);
          if (part.kind === 'ruby') expect(part.reading).toMatch(/^[ぁ-ゖァ-ヺー]+$/);
        }
      }
      for (const entry of [...walk.lines, ...walk.choiceTags]) {
        for (const english of tagValues(entry.tags, 'en')) {
          for (const form of meta.decisive) expect(english).not.toContain(form);
        }
      }
      for (const choice of walk.choiceTags) expect(tagValues(choice.tags, 'en')).toHaveLength(1);
    }
  });
});
