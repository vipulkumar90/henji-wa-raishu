import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol1/ch03.clues.json';
import source from '../../stories/vol1/ch03.ink?raw';
import meta from '../../stories/vol1/ch03.meta.json';
import { loadClues } from './clues';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

// The Ch3 copy sheet (bible v3): H hint, G gloss, C control labels, R retry.
const HINT = 'Read the entries before sending the runner.';
const GLOSS = '先に = first';
const CONTROLS = ['Inspect', 'Queue job', 'Send'];
const RETRY = 'The runner can take a fresh instruction.';
const ALLOWED = new Set([HINT, GLOSS, RETRY, ...CONTROLS]);
const DEDUCTION_STITCHES = new Set([
  'exhibits',
  'hook',
  'margin',
  'panel',
  'state',
  'pick_example',
  'destination',
  'proof',
  'revise',
  'check_queue',
  'retry',
  'pocket',
  'stub',
  'origin',
  'seal',
  'request',
  'proof_two',
  'check_deferral',
  'retry_two',
]);
// English that names the answer must not appear before the first queue is committed.
const PRE_COMMIT_STITCHES = new Set(['arrive', 'room', ...DEDUCTION_STITCHES]);
const LEAK = /\b(put(ting)? (it |them )?away|cupboard|repair\w*|fix\w*|mend\w*|shel(f|ves))\b/i;

const withLead = (lead: string) => source.replace('VAR lead = ""', `VAR lead = "${lead}"`);
const compile = (lead: string) => compileInk(withLead(lead), 'vol1/ch03.ink');
const catalog = loadClues(catalogJson);
const { stitches: declared } = declaredNames(source);
const walks = (['ito', 'sumi'] as const).map((lead) => {
  const json = compile(lead);
  return { lead, json, walk: walkChapter({ json, source: withLead(lead) }) };
});
const first = walks[0].walk;
const lines = first.lines.filter((line) => line.text);

describe('Chapter 3 Ink', () => {
  it('walks every branch for both leads: no dead ends, every stitch reachable', () => {
    for (const { lead, walk } of walks) {
      expect(walk.stuck, lead).toEqual([]);
      expect(new Set(walk.ends.map((end) => end.stitch)), lead).toEqual(new Set(['chapter_end']));
      expect(new Set(walk.ends.map((end) => end.vars.lead)), lead).toEqual(new Set([lead]));
      const expected = declared.filter((name) => !meta.silent.includes(name));
      expect(new Set(walk.reachedStitches), lead).toEqual(new Set(expected));
    }
    expect(source).toMatch(/^=== v1_hakata ===$/m);
    expect(source).toMatch(/\{lead == "ito":/);
  });

  it('declares only its own clues and grants every one of them', () => {
    expect([...first.grants].sort()).toEqual([...catalog.clues.keys()].sort());
    expect(catalog.errors).toEqual([]);
  });

  it('has exactly one winning move in each of the two deductions', () => {
    for (const { lead, walk } of walks) {
      const queue = walk.submissions.filter((sub) => sub.choice.includes('ベル'));
      const defer = walk.submissions.filter((sub) => sub.choice.includes('机の真ん中'));
      // 2 job sides x 2 precedents x 2 destinations x the clues owned at that point.
      expect(queue.length, lead).toBeGreaterThanOrEqual(2 * 2 * 2 * 2);
      const wins = new Set(
        queue
          .filter((sub) => sub.after.queued === 'true')
          .map(
            (sub) =>
              `${sub.before.jobstate}|${sub.before.precedent}|${sub.before.dest}|${sub.clue}`,
          ),
      );
      expect([...wins], lead).toEqual(['これから|食器棚になおす|食器棚へ|なおして']);
      const losses = queue.filter((sub) => sub.after.queued !== 'true');
      expect(losses.length, lead).toBeGreaterThan(wins.size);
      expect(defer.length, lead).toBeGreaterThan(0);
      const deferWins = new Set(
        defer.filter((sub) => sub.after.deferral_found === 'true').map((sub) => sub.clue),
      );
      expect([...deferWins], lead).toEqual(['振替の控え']);
      expect(
        defer.filter((sub) => sub.clue !== '振替の控え' && sub.after.deferral_found === 'true'),
      ).toEqual([]);
      for (const stitch of ['retry', 'retry_two', 'served', 'found']) {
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

  it('limits English inside the deductions to the copy sheet', () => {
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

  it('keeps the answer out of English until the queue is committed', () => {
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

  it('records findings with check_link only after each move succeeds', () => {
    const fresh = (state?: string) => {
      const story = new Story(walks[0].json);
      story.allowExternalFunctionFallbacks = true;
      story.BindExternalFunction('present', () => true);
      if (state) story.state.LoadJson(state);
      return (a: string, b: string) => story.EvaluateFunction('check_link', [a, b]) as boolean;
    };
    const queueWin = walks[0].walk.submissions.find((sub) => sub.after.queued === 'true');
    const deferWin = walks[0].walk.submissions.find((sub) => sub.after.deferral_found === 'true');
    expect(queueWin && deferWin).toBeTruthy();
    const before = fresh();
    expect(before('なおして', '佳代の荷造り札')).toBe(false);
    expect(before('振替の控え', '原票の日付')).toBe(false);
    const q = fresh(queueWin!.state);
    expect(q('なおして', '佳代の荷造り札')).toBe(true);
    expect(q('佳代の荷造り札', 'なおして')).toBe(true);
    expect(q('修理に出しました', '佳代の荷造り札')).toBe(false);
    const d = fresh(deferWin!.state);
    for (const [a, b] of [
      ['振替の控え', '原票の日付'],
      ['六号の見出し', '振替の控え'],
    ]) {
      expect(d(a, b)).toBe(true);
      expect(d(b, a)).toBe(true);
    }
    expect(d('木曜の希望票', '振替の控え')).toBe(false);
    expect(d('原票の日付', '六号の見出し')).toBe(false);
  });

  it('keeps the fixed plants: Ritsu on the desk, no author, no rota under the stub, Yae unnamed', () => {
    const desk = new Set(['pocket', 'stub', 'origin', 'seal', 'request', 'proof_two', 'found']);
    const deskText = lines.filter((line) => desk.has(line.stitch)).map((line) => line.text);
    const joined = deskText.join('\n');
    expect(joined).toContain('今回から次回へ振替。原票はそのまま。');
    expect(joined).toContain('律');
    expect(joined).not.toMatch(/当番表|陸|四つ/);
    const invite = catalogJson.find((clue) => clue.id === '八重の招待状')!.lines.join('');
    expect(invite).not.toMatch(/店内|楽屋口|正面の受付|行かへん|飲む/);
    const everything = [source, JSON.stringify(catalogJson)].join('\n');
    for (const forbidden of ['母にも', '母へ', '糸と澄より', '娘たちが自分で書いた']) {
      expect(everything, forbidden).not.toContain(forbidden);
    }
    expect(source).toContain('今日は雨。干したばかりの布巾をまた取り込んだよ。');
    expect(source).toContain('「洗ったら、食器棚になおす。」');
  });
});
