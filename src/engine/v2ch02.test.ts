import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol2/ch02.clues.json';
import source from '../../stories/vol2/ch02.ink?raw';
import meta from '../../stories/vol2/ch02.meta.json';
import { loadClues } from './clues';
import { parseLine } from './markup';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

// The Ch2 copy sheet (bible v3): H hint, G gloss, C control labels, R retry.
const HINT = 'Read the load entry before closing the crate.';
const GLOSS = '箱 = box';
const CONTROLS = ['Inspect', 'Pack', 'Reopen', 'Close'];
const RETRY = 'There is room to lay everything out again.';
const DEDUCTION_STITCHES = new Set([
  'exhibits',
  'slip',
  'record',
  'rule',
  'backs',
  'pack',
  'reopen',
  'check_close',
  'crate_fail',
  'retry',
]);
const ALLOWED_DEDUCTION_ENGLISH = new Set([HINT, GLOSS, RETRY, ...CONTROLS]);
const PRE_CLOSE_STITCHES = new Set([
  '(start)',
  'travel',
  'counter',
  'toki_claim',
  'crate_fail',
  ...DEDUCTION_STITCHES,
]);
// English that would say what either class of load is, banned until the crate is accepted.
const MEANING_WORDS =
  /\b(sheets?|items?|pieces?|singles?|only one|one master|two masters|two originals|one frame|two frames)\b/i;
// The only lines before the close that may carry the counters 枚 and 点: café lesson, dispatch, shop rule.
const PINNED_COUNTER_LINES = [
  '皿は四枚。売店の商品は五点。手袋は六組。',
  '「荷物は三つ。一枚と二点。」',
  '薄い紙は紙の枚数で、完成品は商品の点数で記録する。',
];
const PINNED = [
  ...PINNED_COUNTER_LINES,
  '保管担当：ウタ',
  '記録の書き方は、棚の札と同じ。',
  '出荷の紙も、この書き方を使う。',
];

const withLead = (lead: string) => source.replace('VAR lead = ""', `VAR lead = "${lead}"`);
const json = compileInk(source, 'vol2/ch02.ink');
const catalog = loadClues(catalogJson);
const { stitches: declaredStitches } = declaredNames(source);
const walk = walkChapter({ json, source });
const leadWalks = ['jin', 'uta'].map((lead) => {
  const text = withLead(lead);
  return walkChapter({ json: compileInk(text, 'vol2/ch02.ink'), source: text });
});
const contentLines = walk.lines.filter((line) => line.text);
const plain = (text: string) =>
  parseLine(text)
    .map((segment) => segment.base)
    .join('');
const budgets = leadWalks.map((run) => {
  const lines = run.lines.filter((line) => line.text);
  const chars = lines
    .map((line) => plain(line.text))
    .join('')
    .replace(/[^぀-ヿ㐀-鿿]/g, '').length;
  return { lines: lines.length, chars };
});
const allCatalogs = import.meta.glob<unknown>('../../stories/vol*/ch*.clues.json', {
  import: 'default',
  eager: true,
});

function closeWith(sheets: number, frames: number) {
  const story = new Story(json);
  story.allowExternalFunctionFallbacks = true;
  story.ChoosePathString('v2_kokura.pack');
  story.variablesState.$('sheets', sheets);
  story.variablesState.$('frames', frames);
  story.ChoosePathString('v2_kokura.check_close');
  const seen: string[] = [];
  while (story.canContinue) seen.push(story.Continue() ?? '');
  return {
    story,
    seen: seen.join(''),
    choices: story.currentChoices.map((choice) => choice.text),
    won: story.variablesState.$('won') === true,
  };
}

describe('Volume 2 Chapter 2 Ink', () => {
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
      new Set(['jin', 'uta']),
    );
    expect(source).toMatch(/^=== v2_kokura ===$/m);
    expect(source).toMatch(/^-> v2_kokura$/m);
  });

  it('gives every line and choice an English translation and presentation metadata', () => {
    expect(contentLines.length).toBeGreaterThan(100);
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

  it(`stays within budget for both leads (${budgets.map((b) => `${b.lines} lines/${b.chars} chars`).join('; ')})`, () => {
    for (const budget of budgets) {
      expect(budget.chars).toBeGreaterThanOrEqual(3300);
      expect(budget.chars).toBeLessThanOrEqual(4500);
      expect(budget.lines).toBeGreaterThanOrEqual(120);
      expect(budget.lines).toBeLessThanOrEqual(135);
    }
  });

  it('declares exactly its two clues, unique across every volume, all obtainable', () => {
    const ids = [...catalog.clues.keys()];
    expect(ids.sort()).toEqual(['紙月出荷票', '荷造り記録']);
    expect([...walk.grants].sort()).toEqual(ids);
    const everyId = Object.values(allCatalogs).flatMap((raw) => [...loadClues(raw).clues.keys()]);
    for (const id of ids)
      expect(
        everyId.filter((other) => other === id),
        id,
      ).toHaveLength(1);
    for (const clue of catalog.clues.values()) {
      for (const text of clue.lines) {
        expect(
          parseLine(text).every((s) => s.kind !== 'text' || !/[｜《》〖〗]/.test(s.base)),
          text,
        ).toBe(true);
      }
    }
  });

  it('grants the dispatch slip at intake on both leads, before any exhibit is opened', () => {
    for (const run of leadWalks) expect(run.grants.has('紙月出荷票')).toBe(true);
    const intake = contentLines.filter((line) => line.stitch === 'counter');
    expect(intake.some((line) => tagValues(line.tags, 'clue').includes('紙月出荷票'))).toBe(true);
  });

  it('prints the pinned strings verbatim', () => {
    const all = [source, JSON.stringify(catalogJson)].join('\n');
    for (const text of PINNED) expect(all, text).toContain(text);
    expect(contentLines.some((line) => line.text === 'いま、額は0。原画は0。')).toBe(true);
  });

  it('keeps the counters 枚 and 点 to the three pinned lines until the crate is closed', () => {
    const before = [
      ...contentLines.filter((line) => PRE_CLOSE_STITCHES.has(line.stitch)),
      ...walk.choiceTags.filter((choice) => PRE_CLOSE_STITCHES.has(choice.stitch)),
    ];
    expect(before.length).toBeGreaterThan(60);
    for (const entry of before) {
      if (/[枚点]/.test(entry.text)) {
        expect(
          PINNED_COUNTER_LINES.some((pinned) => entry.text.includes(pinned)),
          entry.text,
        ).toBe(true);
      }
    }
    // The three pinned lines each appear in the walk.
    for (const pinned of PINNED_COUNTER_LINES) {
      expect(
        before.some((entry) => entry.text.includes(pinned)),
        pinned,
      ).toBe(true);
    }
    // The clue catalog (readable before the close) carries only the dispatch line.
    const catalogText = JSON.stringify(catalogJson).replace('荷物は三つ。一枚と二点。', '');
    expect(catalogText).not.toMatch(/[枚点]/);
  });

  it('lists the frame controls first and uses neutral English on every quantity', () => {
    const labels = walk.choiceTags
      .filter((choice) => choice.stitch === 'pack')
      .map((choice) => choice.text);
    const unique = [...new Set(labels)];
    const digits = unique.filter((text) => /^(原画|額)　[0-3]$/.test(text));
    expect(digits).toEqual([
      '額　0',
      '額　1',
      '額　2',
      '額　3',
      '原画　0',
      '原画　1',
      '原画　2',
      '原画　3',
    ]);
    // Every pack choice shows the same English label, whichever count it sets.
    for (const choice of walk.choiceTags.filter(
      (entry) => entry.stitch === 'pack' && /^(原画|額)/.test(entry.text),
    )) {
      expect(tagValues(choice.tags, 'en')).toEqual(['Pack']);
    }
  });

  it('has exactly one winning draft and sends the other fifteen to the retry beat', () => {
    let wins = 0;
    for (let sheets = 0; sheets <= 3; sheets += 1) {
      for (let frames = 0; frames <= 3; frames += 1) {
        const result = closeWith(sheets, frames);
        if (result.won) {
          wins += 1;
          expect([sheets, frames]).toEqual([1, 2]);
          expect(result.choices).toEqual([]);
        } else {
          expect(result.choices, `retry for ${sheets}/${frames}`).toEqual(['並べ直す']);
          expect(result.seen).toContain('また台の上に出ている');
          expect(result.story.variablesState.$('sheets')).toBe(0);
          expect(result.story.variablesState.$('frames')).toBe(0);
        }
      }
    }
    expect(wins).toBe(1);
    const winners = new Set(
      walk.ends.map((end) => `${end.vars.sheets}/${end.vars.frames}/${end.vars.won}`),
    );
    expect(winners).toEqual(new Set(['1/2/true']));
    expect(walk.reachedStitches.has('accepted')).toBe(true);
    expect(walk.reachedStitches.has('crate_fail')).toBe(true);
    expect(walk.reachedStitches.has('retry')).toBe(true);
  });

  it('records the board link only after the win, in either order', () => {
    const evaluate = (state: string | null) => {
      const story = new Story(json);
      story.allowExternalFunctionFallbacks = true;
      if (state) story.state.LoadJson(state);
      return (a: string, b: string) => story.EvaluateFunction('check_link', [a, b]);
    };
    const after = evaluate(closeWith(1, 2).story.state.ToJson());
    expect(after('紙月出荷票', '荷造り記録')).toBe(true);
    expect(after('荷造り記録', '紙月出荷票')).toBe(true);
    expect(after('紙月出荷票', '紙月出荷票')).toBe(false);
    const before = evaluate(null);
    expect(before('紙月出荷票', '荷造り記録')).toBe(false);
    expect(before('荷造り記録', '紙月出荷票')).toBe(false);
    const failed = evaluate(closeWith(2, 1).story.state.ToJson());
    expect(failed('紙月出荷票', '荷造り記録')).toBe(false);
  });

  it('grants the casebook card and plants the roster and Nagoya hook', () => {
    expect(walk.tagsSeen.has('yokai: shadow_fox_bell')).toBe(true);
    expect(contentLines.some((line) => line.text.includes('保管担当：ウタ'))).toBe(true);
    expect(contentLines.some((line) => plain(line.text).includes('名古屋に、署名した仕事'))).toBe(
      true,
    );
    expect(
      contentLines.some((line) => plain(line.text).includes('店の鍵も、わたしが持ってた')),
    ).toBe(true);
    expect(contentLines.some((line) => plain(line.text).includes('博多で、晩ごはん'))).toBe(true);
  });

  it('never prints a decisive Japanese form in English text', () => {
    const english = [
      ...contentLines.flatMap((line) => tagValues(line.tags, 'en')),
      ...walk.choiceTags.flatMap((choice) => tagValues(choice.tags, 'en')),
    ];
    expect(english.length).toBeGreaterThan(100);
    for (const text of english) {
      const stripped = text === GLOSS ? '' : text;
      for (const form of meta.decisive) expect(stripped, text).not.toContain(form);
      expect(stripped, text).not.toMatch(/[぀-ヿ㐀-鿿→]/);
    }
  });

  it('limits English inside the deduction to the copy sheet and keeps the loads unnamed', () => {
    const deduction = [
      ...leadWalks.flatMap((run) =>
        run.lines.filter((line) => line.text && DEDUCTION_STITCHES.has(line.stitch)),
      ),
      ...leadWalks.flatMap((run) =>
        run.choiceTags.filter((choice) => DEDUCTION_STITCHES.has(choice.stitch)),
      ),
    ];
    expect(deduction.length).toBeGreaterThan(30);
    for (const entry of deduction) {
      const [en] = tagValues(entry.tags, 'en');
      expect(ALLOWED_DEDUCTION_ENGLISH.has(en), `English "${en}" is not on the copy sheet`).toBe(
        true,
      );
    }
    for (const line of contentLines.filter((entry) => PRE_CLOSE_STITCHES.has(entry.stitch))) {
      expect(tagValues(line.tags, 'en')[0], line.text).not.toMatch(MEANING_WORDS);
    }
  });

  it('saves every draft without feedback and preserves identical controls after reload', () => {
    const drafts = new Set<string>();
    for (const lead of ['jin', 'uta']) {
      for (let sheets = 0; sheets <= 3; sheets += 1) {
        for (let frames = 0; frames <= 3; frames += 1) {
          const story = new Story(json);
          story.allowExternalFunctionFallbacks = true;
          story.variablesState.$('lead', lead);
          story.variablesState.$('sheets', sheets);
          story.variablesState.$('frames', frames);
          story.ChoosePathString('v2_kokura.pack');
          const text: string[] = [];
          while (story.canContinue) text.push(story.Continue() ?? '');
          expect(story.variablesState.$('won')).toBe(false);
          drafts.add(text.join('').replace(/いま、額は\d。原画は\d。/, 'DRAFT'));
          const saved = story.state.ToJson();
          const restored = new Story(json);
          restored.allowExternalFunctionFallbacks = true;
          restored.state.LoadJson(saved);
          expect(restored.variablesState.$('sheets')).toBe(sheets);
          expect(restored.variablesState.$('frames')).toBe(frames);
          expect(restored.variablesState.$('lead')).toBe(lead);
          expect(restored.currentChoices.map((choice) => choice.text)).toEqual(
            story.currentChoices.map((choice) => choice.text),
          );
        }
      }
    }
    expect(drafts.size).toBe(1);
  });

  it('gives both leads the same exhibits and leaves both masked loads possible', () => {
    const exhibitLines = (run: typeof walk) =>
      run.lines
        .filter((line) => ['slip', 'record', 'rule', 'backs'].includes(line.stitch))
        .map((line) => line.text)
        .filter((text) => /[「」：]/.test(text))
        .sort();
    expect(exhibitLines(leadWalks[0])).toEqual(exhibitLines(leadWalks[1]));
    // Blank the decisive counters while keeping the total and ordered quantities visible.
    const masked = source.replace(/枚|点/g, '＿');
    expect(masked).toContain('荷物は三つ。一＿と二＿。');
    const riku = leadWalks
      .flatMap((run) => run.lines)
      .filter((line) => tagValues(line.tags, 'speaker')[0] === 'riku');
    expect(riku.map((line) => plain(line.text)).join('')).not.toMatch(
      /かもしれ|原画は、一|額でした/,
    );
  });
});
