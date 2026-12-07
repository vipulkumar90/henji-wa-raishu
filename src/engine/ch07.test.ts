import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol1/ch07.clues.json';
import source from '../../stories/vol1/ch07.ink?raw';
import meta from '../../stories/vol1/ch07.meta.json';
import { loadClues } from './clues';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

// The Ch7 copy sheet (bible v3 + writer brief): H hint, G gloss, C control labels, R retry.
const HINT = 'Read the note and both books.';
const GLOSS = '一字ずつ = one character at a time';
const CONTROLS = ['Inspect', 'Link', 'Invite', 'Pour'];
const RETRY = 'Both guests wait while you read again.';
const ALLOWED = new Set([HINT, GLOSS, RETRY, ...CONTROLS]);
const DEDUCTION_STITCHES = new Set([
  'exhibits',
  'leaf',
  'naho_book',
  'sumi_book',
  'note',
  'link',
  'offer',
  'proof',
  'revise',
  'check_offer',
  'retry',
]);
// English that names the answer must not appear before the offer is accepted.
const PRE_COMMIT_STITCHES = new Set(['arrive', 'chits', ...DEDUCTION_STITCHES]);
const LEAK = /\b(daughters?|copied|copy)\b/i;

const withLead = (lead: string) => source.replace('VAR lead = ""', `VAR lead = "${lead}"`);
const compile = (lead: string) => compileInk(withLead(lead), 'vol1/ch07.ink');
const catalog = loadClues(catalogJson);
const { stitches: declared } = declaredNames(source);
const walks = (['ito', 'sumi'] as const).map((lead) => {
  const json = compile(lead);
  return { lead, json, walk: walkChapter({ json, source: withLead(lead) }) };
});
const first = walks[0].walk;
const lines = first.lines.filter((line) => line.text);

describe('Chapter 7 Ink', () => {
  it('walks every branch for both leads: no dead ends, every stitch reachable', () => {
    for (const { lead, walk } of walks) {
      expect(walk.stuck, lead).toEqual([]);
      expect(new Set(walk.ends.map((end) => end.stitch)), lead).toEqual(new Set(['chapter_end']));
      expect(new Set(walk.ends.map((end) => end.vars.lead)), lead).toEqual(new Set([lead]));
      const expected = declared.filter((name) => !meta.silent.includes(name));
      expect(new Set(walk.reachedStitches), lead).toEqual(new Set(expected));
    }
    expect(source).toMatch(/^=== v1_finale ===$/m);
    expect(source).toMatch(/\{lead == "ito":/);
  });

  it('declares only its own clues and grants every one of them', () => {
    expect([...first.grants].sort()).toEqual([...catalog.clues.keys()].sort());
    expect(catalog.errors).toEqual([]);
  });

  it('has exactly one winning offer, and every wrong offer leads to the retry scene', () => {
    for (const { lead, walk } of walks) {
      const pours = walk.submissions.filter((sub) => sub.choice.includes('注ぐ'));
      // 2 links x 2 offers x every clue owned at that point.
      expect(pours.length, lead).toBeGreaterThanOrEqual(2 * 2 * 4);
      const wins = new Set(
        pours
          .filter((sub) => sub.after.served === 'true')
          .map((sub) => `${sub.before.w_link}|${sub.before.w_offer}|${sub.clue}`),
      );
      expect([...wins], lead).toEqual(['糸と澄より|奈保|娘たちが自分で書いた注文']);
      const losses = pours.filter((sub) => sub.after.served !== 'true');
      expect(losses.length, lead).toBeGreaterThan(wins.size);
      // Every loss resets the whole move together.
      for (const loss of losses) {
        expect([loss.after.w_link, loss.after.w_offer], lead).toEqual(['', '']);
      }
      for (const stitch of ['retry', 'accepted', 'service', 'thursday', 'harbour', 'epilogue']) {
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

  it('keeps who wrote the order out of English until the offer is accepted', () => {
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

  it('shows both books matching the leaf and states it', () => {
    const books = lines.filter((line) => ['naho_book', 'sumi_book'].includes(line.stitch));
    const text = books.map((line) => line.text).join('\n');
    expect(text).toContain('母へ　〖奈保より〗');
    expect(text).toContain('母へ　〖糸と澄より〗');
    expect(text.match(/「母にも一杯。」/g)?.length).toBe(2);
    expect(
      text.match(/ページの上での場所は、六枚目の紙と同じ。字の黒さも、同じインクに見える。/g)
        ?.length,
    ).toBe(2);
    const leaf = lines
      .filter((line) => line.stitch === 'leaf')
      .map((line) => line.text)
      .join('\n');
    expect(leaf).toContain('注文主　奈保');
    expect(leaf).toContain('「母にも一杯。」');
    const note = lines
      .filter((line) => line.stitch === 'note')
      .map((line) => line.text)
      .join('\n');
    expect(note).toContain('娘たちに頼まれて、〖娘たちが自分で書いた注文〗を一字ずつ写しました。');
  });

  it('keeps the last-service beats and the Vol.1 end', () => {
    const text = first.lines.map((line) => line.text).join('\n');
    expect(text).toContain('まだ熱いね。');
    expect(text).toContain('眼鏡のつるにはさむ');
    expect(source).toContain('# note: harbour');
    expect(source).toContain('# bg: cg_finale_cup');
    for (const { walk, lead } of walks) {
      const said = walk.lines.map((line) => line.text).join('');
      expect(said, lead).toContain(
        lead === 'ito' ? 'お席へどうぞ。' : '母さん、今日はここに座って。',
      );
    }
  });

  it('records findings with check_link only after the offer is accepted', () => {
    const fresh = (state?: string) => {
      const story = new Story(walks[0].json);
      story.allowExternalFunctionFallbacks = true;
      story.BindExternalFunction('present', () => true);
      if (state) story.state.LoadJson(state);
      return (a: string, b: string) => story.EvaluateFunction('check_link', [a, b]) as boolean;
    };
    const win = walks[0].walk.submissions.find((sub) => sub.after.served === 'true');
    expect(win).toBeTruthy();
    expect(fresh()('娘たちが自分で書いた注文', '糸と澄より')).toBe(false);
    const won = fresh(win!.state);
    for (const [a, b] of [
      ['娘たちが自分で書いた注文', '糸と澄より'],
      ['六枚目の注文票', '糸と澄より'],
    ]) {
      expect(won(a, b)).toBe(true);
      expect(won(b, a)).toBe(true);
    }
    expect(won('娘たちが自分で書いた注文', '奈保より')).toBe(false);
    expect(won('祖母の券', '奈保の券')).toBe(false);
  });
});
