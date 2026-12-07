import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol1/ch05.clues.json';
import source from '../../stories/vol1/ch05.ink?raw';
import meta from '../../stories/vol1/ch05.meta.json';
import { loadClues } from './clues';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

// The Ch5 copy sheet (bible v3): H hint, G gloss, C control labels, R retry.
const HINT = 'Compare the message with the earlier entries.';
const GLOSS = '朝 = morning';
const CONTROLS = ['Inspect', 'Trace', 'Unwrap'];
const RETRY = 'Both parcels are ready to trace again.';
const ALLOWED = new Set([HINT, GLOSS, RETRY, ...CONTROLS]);
const DEDUCTION_STITCHES = new Set([
  'exhibits',
  'msg',
  'diary',
  'sketch',
  'word',
  'leaf',
  'support',
  'proof',
  'revise',
  'check_trace',
  'retry',
  'kit',
  'strip',
  'kit_hub',
  'pencil',
  'pencil_note',
  'catalogue',
]);
// English that names the answer must not appear before the trace is committed.
const PRE_COMMIT_STITCHES = new Set(['arrive', ...DEDUCTION_STITCHES].filter((s) => s !== 'kit'));
const LEAK =
  /\b(bicycle\w*|bike\w*|cycl\w*|pedal\w*|tyre\w*|tire\w*|punctur\w*|flat|wheel\w*|handlebar\w*|ride|riding|ridden)\b/i;

const withLead = (lead: string) => source.replace('VAR lead = ""', `VAR lead = "${lead}"`);
const compile = (lead: string) => compileInk(withLead(lead), 'vol1/ch05.ink');
const catalog = loadClues(catalogJson);
const { stitches: declared } = declaredNames(source);
const walks = (['ito', 'sumi'] as const).map((lead) => {
  const json = compile(lead);
  return { lead, json, walk: walkChapter({ json, source: withLead(lead) }) };
});
const first = walks[0].walk;
const lines = first.lines.filter((line) => line.text);

describe('Chapter 5 Ink', () => {
  it('walks every branch for both leads: no dead ends, every stitch reachable', () => {
    for (const { lead, walk } of walks) {
      expect(walk.stuck, lead).toEqual([]);
      expect(new Set(walk.ends.map((end) => end.stitch)), lead).toEqual(new Set(['chapter_end']));
      expect(new Set(walk.ends.map((end) => end.vars.lead)), lead).toEqual(new Set([lead]));
      const expected = declared.filter((name) => !meta.silent.includes(name));
      expect(new Set(walk.reachedStitches), lead).toEqual(new Set(expected));
    }
    expect(source).toMatch(/^=== v1_nagoya ===$/m);
    expect(source).toMatch(/\{lead == "ito":/);
  });

  it('declares only its own clues and grants every one of them', () => {
    expect([...first.grants].sort()).toEqual([...catalog.clues.keys()].sort());
    expect(catalog.errors).toEqual([]);
  });

  it('has exactly one winning trace, and every wrong trace leads to the retry scene', () => {
    for (const { lead, walk } of walks) {
      const trace = walk.submissions.filter((sub) => sub.choice.includes('布をはずす'));
      // 2 words x 2 leaves x 2 supports x the clues owned at that point.
      expect(trace.length, lead).toBeGreaterThanOrEqual(2 * 2 * 2 * 2);
      const wins = new Set(
        trace
          .filter((sub) => sub.after.traced === 'true')
          .map(
            (sub) =>
              `${sub.before.w_word}|${sub.before.w_leaf}|${sub.before.w_support}|${sub.clue}`,
          ),
      );
      expect([...wins], lead).toEqual(['けった|一枚目|ハンドルの前|けったのかご']);
      const losses = trace.filter((sub) => sub.after.traced !== 'true');
      expect(losses.length, lead).toBeGreaterThan(wins.size);
      // Every loss resets the whole move together.
      for (const loss of losses) {
        expect([loss.after.w_word, loss.after.w_leaf, loss.after.w_support], lead).toEqual([
          '',
          '',
          '',
        ]);
      }
      for (const stitch of ['retry', 'served', 'strip', 'catalogue', 'pencil_note']) {
        expect(walk.reachedStitches.has(stitch), `${lead} ${stitch}`).toBe(true);
      }
    }
  });

  it('gives every line and choice presentation metadata and an English translation', () => {
    expect(lines.length).toBeGreaterThan(90);
    for (const line of lines) {
      for (const tag of ['en', 'speaker', 'expr', 'bg']) {
        expect(tagValues(line.tags, tag).length, `# ${tag}: on "${line.text}"`).toBe(1);
      }
    }
    for (const choice of first.choiceTags) {
      expect(tagValues(choice.tags, 'en').length, `# en: on "${choice.text}"`).toBe(1);
    }
  });

  it('limits English inside the deduction to the copy sheet', () => {
    for (const { walk } of walks) {
      const deduction = [
        ...walk.lines.filter((line) => line.text && DEDUCTION_STITCHES.has(line.stitch)),
        ...walk.choiceTags.filter((choice) => DEDUCTION_STITCHES.has(choice.stitch)),
      ];
      expect(deduction.length).toBeGreaterThan(20);
      for (const entry of deduction) {
        const [en] = tagValues(entry.tags, 'en');
        expect(ALLOWED.has(en), `English "${en}" is not on the copy sheet`).toBe(true);
      }
    }
  });

  it('keeps the vehicle out of English until the trace is committed', () => {
    for (const line of lines.filter((entry) => PRE_COMMIT_STITCHES.has(entry.stitch))) {
      expect(tagValues(line.tags, 'en')[0], line.text).not.toMatch(LEAK);
    }
  });

  it('never prints a decisive Japanese form in English text', () => {
    const english = [...first.lines, ...first.choiceTags].flatMap((entry) =>
      tagValues(entry.tags, 'en'),
    );
    for (const text of english) {
      const stripped = text === GLOSS ? '' : text;
      for (const form of meta.decisive) expect(stripped, text).not.toContain(form);
      expect(stripped, text).not.toMatch(/[぀-ヿ㐀-鿿→]/);
    }
  });

  it('records findings with check_link only after the trace or the strip', () => {
    const fresh = (state?: string) => {
      const story = new Story(walks[0].json);
      story.allowExternalFunctionFallbacks = true;
      story.BindExternalFunction('present', () => true);
      if (state) story.state.LoadJson(state);
      return (a: string, b: string) => story.EvaluateFunction('check_link', [a, b]) as boolean;
    };
    const win = walks[0].walk.submissions.find((sub) => sub.after.traced === 'true');
    expect(win).toBeTruthy();
    const before = fresh();
    expect(before('けったのかご', 'とわの日記の二枚')).toBe(false);
    expect(before('六号の出席票', '六号の見出し')).toBe(false);
    const won = fresh(win!.state);
    for (const [a, b] of [
      ['けったのかご', 'とわの日記の二枚'],
      ['かごの絵図', 'けったのかご'],
      ['横の入口', 'かごの絵図'],
    ]) {
      expect(won(a, b)).toBe(true);
      expect(won(b, a)).toBe(true);
    }
    expect(won('けったのかご', '六号の出席票')).toBe(false);
    // The strip opens straight after the win, so its link is available in the same state.
    expect(won('六号の出席票', '六号の見出し')).toBe(true);
    expect(won('六号の見出し', '六号の出席票')).toBe(true);
    expect(won('六号の出席票', '道具袋の目録')).toBe(false);
  });

  it('keeps the plants: strip names no roles, Ritsu stays live, books are unopened', () => {
    const tail = new Set(['strip', 'strip_talk', 'kit_hub', 'pencil', 'pencil_note']);
    const text = lines.filter((line) => tail.has(line.stitch)).map((line) => line.text);
    const joined = text.join('\n');
    expect(joined).toContain('六号・朝番／発言①　陸　発言②　律');
    expect(joined).toContain('仕事の名前ではありません');
    expect(joined).toContain('律さんには、木曜の当番願いがあります');
    // Neither speaker number is called the carrier by the story itself.
    expect(joined).not.toMatch(/陸が運|律が運|陸が届|律が届|お届け/);
    // Pencilling either man gives identical, empty feedback.
    const pencilled = lines.filter((line) => line.stitch === 'pencil_note');
    expect(new Set(pencilled.map((line) => line.text)).size).toBe(1);
    const everything = [source, JSON.stringify(catalogJson)].join('\n');
    for (const forbidden of ['母にも', '母へ', '糸と澄より', '娘たちが自分で書いた']) {
      expect(everything, forbidden).not.toContain(forbidden);
    }
    const books = catalogJson.find((clue) => clue.id === '道具袋の目録')!.lines.join('\n');
    expect(books).toContain('糸と澄の店／注文の見本');
    expect(books).toContain('奈保の店／注文の見本');
    expect(source).toContain('お店の時計が一分進むの。お湯が沸くのだけは早くならないね。');
    expect(source).toContain('# yokai: castle_shachi');
  });
});
