import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol1/ch02.clues.json';
import source from '../../stories/vol1/ch02.ink?raw';
import meta from '../../stories/vol1/ch02.meta.json';
import { loadClues } from './clues';
import { parseLine } from './markup';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

// The Ch2 copy sheet (bible v3): H hint, G gloss, C control labels, R retry.
const HINT = 'Check each bundle before you move it.';
const GLOSS = '二袋 = two bags';
const CONTROLS = ['Inspect', 'Lift', 'Set down', 'Ring bell'];
const RETRY = 'Both bundles are back on the counter.';
const DEDUCTION_STITCHES = new Set([
  'exhibits',
  'carbon_a',
  'carbon_i',
  'copy',
  'sheet',
  'lift_a',
  'set_a',
  'lift_i',
  'set_i',
  'review',
  'revise',
  'check_ring',
  'retry',
]);
const ALLOWED_DEDUCTION_ENGLISH = new Set([HINT, GLOSS, RETRY, ...CONTROLS]);
// English that would say what either bundle is, banned before the bell is accepted.
const MEANING_WORDS =
  /\b(bought|buy\w*|purchas\w*|safekeep\w*|deposit\w*|custody|entrust\w*|held for|kept for|look(ed|ing)? after)\b/i;
const PRE_BELL_STITCHES = new Set(['(start)', 'counter', 'till_fail', ...DEDUCTION_STITCHES]);

const WIN = 'お預かりしました|巡業へ返す|買いました|店に残す';
const withLead = (lead: string) => source.replace('VAR lead = ""', `VAR lead = "${lead}"`);
const json = compileInk(source, 'vol1/ch02.ink');
const catalog = loadClues(catalogJson);
const { stitches: declaredStitches } = declaredNames(source);
const walk = walkChapter({ json, source });
const leadWalks = ['ito', 'sumi'].map((lead) => {
  const text = withLead(lead);
  return walkChapter({ json: compileInk(text, 'vol1/ch02.ink'), source: text });
});
const contentLines = walk.lines.filter((line) => line.text);
const moveOf = (vars: Record<string, string>) =>
  [vars.clip_a, vars.cloth_a, vars.clip_i, vars.cloth_i].join('|');

describe('Chapter 2 Ink', () => {
  it('walks every branch: no dead ends, every stitch reachable, both leads reach chapter_end', () => {
    expect(walk.nodeCount).toBeGreaterThan(10);
    for (const run of [walk, ...leadWalks]) {
      expect(run.stuck).toEqual([]);
      expect(new Set(run.ends.map((end) => end.stitch))).toEqual(new Set(['chapter_end']));
    }
    expect(declaredStitches).toEqual(expect.arrayContaining(meta.silent));
    const reached = new Set(leadWalks.flatMap((run) => [...run.reachedStitches]));
    expect(reached).toEqual(
      new Set(['(start)', ...declaredStitches.filter((name) => !meta.silent.includes(name))]),
    );
    expect(new Set(leadWalks.flatMap((run) => run.ends.map((end) => end.vars.lead)))).toEqual(
      new Set(['ito', 'sumi']),
    );
    expect(source).toMatch(/^=== v1_kokura ===$/m);
    expect(source).toMatch(/^-> v1_kokura$/m);
  });

  it('gives every line and choice an English translation and presentation metadata', () => {
    expect(contentLines.length).toBeGreaterThan(80);
    for (const line of contentLines) {
      const where = `"${line.text}"`;
      expect(tagValues(line.tags, 'en').length, `# en: on ${where}`).toBe(1);
      expect(tagValues(line.tags, 'speaker').length, `# speaker: on ${where}`).toBe(1);
      expect(tagValues(line.tags, 'expr').length, `# expr: on ${where}`).toBe(1);
      expect(tagValues(line.tags, 'bg').length, `# bg: on ${where}`).toBe(1);
    }
    for (const choice of walk.choiceTags) {
      expect(tagValues(choice.tags, 'en').length, `# en: on choice "${choice.text}"`).toBe(1);
    }
  });

  it('keeps furigana and clue markup well formed', () => {
    for (const line of contentLines) {
      for (const segment of parseLine(line.text)) {
        if (segment.kind === 'text') expect(segment.base, line.text).not.toMatch(/[｜《》〖〗]/);
        if (segment.kind === 'ruby')
          expect(segment.reading, line.text).toMatch(/^[ぁ-ゖァ-ヺー]+$/);
      }
    }
  });

  it('declares only its own clues, none from Chapter 1, and every one is obtainable', () => {
    const ch1 = [
      'あげた',
      'もらった',
      '積荷伝票',
      '豆の控え',
      '豆の渡し先',
      '訂正用紙の見本',
      '六号の見出し',
    ];
    const ids = [...catalog.clues.keys()];
    expect(ids.length).toBe(8);
    for (const id of ch1) expect(ids).not.toContain(id);
    expect([...walk.grants].sort()).toEqual([...ids].sort());
    for (const clue of catalog.clues.values()) {
      for (const text of clue.lines) {
        expect(
          parseLine(text).every((s) => s.kind !== 'text' || !/[｜《》〖〗]/.test(s.base)),
          text,
        ).toBe(true);
      }
    }
  });

  it('has one contradiction per bundle and exactly one winning move', () => {
    const contradictions = contentLines
      .filter((line) => tagValues(line.tags, 'contradiction').length)
      .map((line) => tagValues(line.tags, 'contradiction')[0])
      .sort();
    expect(contradictions).toEqual(['lot_a', 'lot_i']);
    const presentTags = new Set(walk.choiceTags.flatMap((c) => tagValues(c.tags, 'present')));
    expect(presentTags).toEqual(new Set(['lot_a', 'lot_i']));
    // The bell is the only check, so the settled moves in the endings are exactly the winners.
    const winners = new Set(walk.ends.map((end) => moveOf(end.vars)));
    expect([...winners]).toEqual([WIN]);
    expect(walk.reachedStitches.has('accepted')).toBe(true);
    expect(walk.reachedStitches.has('retry')).toBe(true);
    expect(walk.reachedStitches.has('till_fail')).toBe(true);
  });

  it('sends every one of the other moves to the retry scene, and only the winner to the till', () => {
    const owned = [...catalog.clues.keys(), ''];
    const cloths = ['巡業へ返す', '店に残す'];
    let wins = 0;
    let total = 0;
    for (const clipA of owned)
      for (const clothA of cloths)
        for (const clipI of owned)
          for (const clothI of cloths) {
            const story = new Story(json);
            story.allowExternalFunctionFallbacks = true;
            story.BindExternalFunction('present', (id: unknown) => typeof id === 'string' && !!id);
            story.ChoosePathString('v1_kokura.exhibits');
            story.variablesState.$('clip_a', clipA);
            story.variablesState.$('cloth_a', clothA);
            story.variablesState.$('clip_i', clipI);
            story.variablesState.$('cloth_i', clothI);
            story.ChoosePathString('v1_kokura.check_ring');
            const seen: string[] = [];
            while (story.canContinue) seen.push(story.Continue() ?? '');
            const first = story.currentChoices.map((choice) => choice.text);
            const won = story.variablesState.$('rung') === true;
            total += 1;
            if (won) {
              wins += 1;
              expect([clipA, clothA, clipI, clothI].join('|')).toBe(WIN);
              expect(first).toEqual([]);
            } else {
              expect(first, `retry for ${clipA}|${clothA}|${clipI}|${clothI}`).toEqual([
                '台からやり直す',
              ]);
              expect(seen.join('')).toContain('が、また台の上に戻っている');
            }
          }
    expect(total).toBe(9 * 2 * 9 * 2);
    expect(wins).toBe(1);
  });

  it('records board links only after the bell', () => {
    const evaluate = (state: string | null) => {
      const story = new Story(json);
      story.allowExternalFunctionFallbacks = true;
      story.BindExternalFunction('present', () => true);
      if (state) story.state.LoadJson(state);
      return (a: string, b: string) => story.EvaluateFunction('check_link', [a, b]);
    };
    const accepted = walk.ends[0];
    expect(accepted).toBeDefined();
    // Reach the winning state through the story itself.
    const story = new Story(json);
    story.allowExternalFunctionFallbacks = true;
    story.BindExternalFunction('present', () => true);
    story.ChoosePathString('v1_kokura.exhibits');
    story.variablesState.$('clip_a', 'お預かりしました');
    story.variablesState.$('cloth_a', '巡業へ返す');
    story.variablesState.$('clip_i', '買いました');
    story.variablesState.$('cloth_i', '店に残す');
    story.ChoosePathString('v1_kokura.check_ring');
    while (story.canContinue) story.Continue();
    const after = evaluate(story.state.ToJson());
    expect(after('買いました', '売上帳')).toBe(true);
    expect(after('売上帳', '買いました')).toBe(true);
    expect(after('受付の綴じ袋', '木曜の当番願い')).toBe(true);
    expect(after('買いました', 'お預かりしました')).toBe(false);
    expect(evaluate(null)('買いました', '売上帳')).toBe(false);
  });

  it('grants the casebook card and the later-chapter props', () => {
    expect(walk.tagsSeen.has('yokai: kokura_bells')).toBe(true);
    for (const id of ['受付の綴じ袋', '木曜の当番願い', '佳代の荷造り札']) {
      expect(walk.grants.has(id)).toBe(true);
    }
    expect(contentLines.some((line) => line.text.includes('六号・朝番'))).toBe(true);
    expect(
      contentLines.some((line) =>
        line.text.includes('今朝は角のパンが一枚余ったよ。明日は厚く切ろうかな。'),
      ),
    ).toBe(true);
  });

  it('does not reveal the mother-also order before Chapter 7', () => {
    const everything = [source, JSON.stringify(catalogJson)].join('\n');
    for (const forbidden of ['母にも', '母へ', '糸と澄より', '娘たちが自分で書いた']) {
      expect(everything, forbidden).not.toContain(forbidden);
    }
  });

  it('keeps Riku off the rota and Thursday before Chapter 3', () => {
    const riku = contentLines.filter((line) => tagValues(line.tags, 'speaker')[0] === 'riku');
    for (const line of riku) expect(line.text, line.text).not.toMatch(/当番表|木曜|四人/);
  });

  it('never prints a decisive Japanese form in English text', () => {
    const english = [
      ...contentLines.flatMap((line) => tagValues(line.tags, 'en')),
      ...walk.choiceTags.flatMap((choice) => tagValues(choice.tags, 'en')),
    ];
    expect(english.length).toBeGreaterThan(80);
    for (const text of english) {
      const stripped = text === GLOSS ? '' : text;
      for (const form of meta.decisive) expect(stripped, text).not.toContain(form);
      expect(stripped, text).not.toMatch(/[぀-ヿ㐀-鿿→]/);
    }
  });

  it('limits English inside the deduction to the copy sheet and keeps both bundles unnamed', () => {
    const deduction = [
      ...contentLines.filter((line) => DEDUCTION_STITCHES.has(line.stitch)),
      ...walk.choiceTags.filter((choice) => DEDUCTION_STITCHES.has(choice.stitch)),
    ];
    expect(deduction.length).toBeGreaterThan(20);
    for (const entry of deduction) {
      const [en] = tagValues(entry.tags, 'en');
      expect(ALLOWED_DEDUCTION_ENGLISH.has(en), `English "${en}" is not on the copy sheet`).toBe(
        true,
      );
    }
    for (const line of contentLines.filter((entry) => PRE_BELL_STITCHES.has(entry.stitch))) {
      expect(tagValues(line.tags, 'en')[0], line.text).not.toMatch(MEANING_WORDS);
    }
  });
});
