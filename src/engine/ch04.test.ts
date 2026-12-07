import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol1/ch04.clues.json';
import source from '../../stories/vol1/ch04.ink?raw';
import meta from '../../stories/vol1/ch04.meta.json';
import { loadClues } from './clues';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

// The Ch4 copy sheet (bible v3): H hint, G gloss, C control labels, R retry.
const HINT = 'Read the whole reply before sending the round.';
const GLOSS = '受取場所 = handover point';
const CONTROLS = ['Inspect', 'Pack', 'Move', 'Call round'];
const RETRY = 'The dispatcher clears the round for another try.';
const ALLOWED = new Set([HINT, GLOSS, RETRY, ...CONTROLS]);
const DEDUCTION_STITCHES = new Set([
  'table',
  'reply',
  'assist',
  'points',
  'cafe',
  'pack',
  'clause_coffee',
  'move',
  'clause_journey',
  'call',
  'revise',
  'check_round',
  'retry',
]);
const PRE_COMMIT_STITCHES = new Set(['arrive', 'lobby', ...DEDUCTION_STITCHES]);
// English that names the answer must not appear before the round is rung.
const LEAK = /\b(drink\w*|refus\w*|declin\w*|accept\w*|turn(s|ed)? down|won't go|not going)\b/i;

const withLead = (lead: string) => source.replace('VAR lead = ""', `VAR lead = "${lead}"`);
const compile = (lead: string) => compileInk(withLead(lead), 'vol1/ch04.ink');
const catalog = loadClues(catalogJson);
const { stitches: declared } = declaredNames(source);
const walks = (['ito', 'sumi'] as const).map((lead) => {
  const json = compile(lead);
  return { lead, json, walk: walkChapter({ json, source: withLead(lead) }) };
});
const first = walks[0].walk;
const lines = first.lines.filter((line) => line.text);

/** Resumes a saved state at "call", rings the bell and reports what happened. */
function ring(json: string, state: string) {
  const story = new Story(json);
  story.allowExternalFunctionFallbacks = true;
  story.BindExternalFunction('present', (id: unknown) => catalog.clues.has(String(id)));
  story.state.LoadJson(state);
  const choice = story.currentChoices.find((entry) => entry.text.includes('ベルを鳴らす'));
  if (!choice) return null;
  story.ChooseChoiceIndex(choice.index);
  const ens: string[] = [];
  while (story.canContinue) {
    story.Continue();
    ens.push(...tagValues(story.currentTags ?? [], 'en'));
  }
  const variable = (name: string) => String(story.variablesState.$(name));
  return {
    ok: variable('round_ok') === 'true',
    ens,
    cleared: ['cargo', 'pin', 'coffee_clause', 'journey_clause'].every(
      (name) => variable(name) === '',
    ),
  };
}

describe('Chapter 4 Ink', () => {
  it('walks every branch for both leads: no dead ends, every stitch reachable', () => {
    for (const { lead, walk } of walks) {
      expect(walk.stuck, lead).toEqual([]);
      expect(new Set(walk.ends.map((end) => end.stitch)), lead).toEqual(new Set(['chapter_end']));
      expect(new Set(walk.ends.map((end) => end.vars.lead)), lead).toEqual(new Set([lead]));
      const expected = declared.filter((name) => !meta.silent.includes(name));
      expect(new Set(walk.reachedStitches), lead).toEqual(new Set(expected));
    }
    expect(source).toMatch(/^=== v1_osaka ===$/m);
    expect(source).toMatch(/\{lead == "ito":/);
  });

  it('declares only its own clues, grants each, and reuses 八重の招待状 without redeclaring it', () => {
    expect([...first.grants].sort()).toEqual([...catalog.clues.keys()].sort());
    expect(catalog.errors).toEqual([]);
    expect(catalog.clues.has('八重の招待状')).toBe(false);
    expect(source).not.toMatch(/# clue: 八重の招待状/);
    expect(/^LIST clues = (.+)$/m.exec(source)![1]).not.toContain('八重の招待状');
  });

  it('has one winning reading: cup, 飲む to the coffee, 行かへん to the journey, either pin', () => {
    for (const { lead, json, walk } of walks) {
      const journey = walk.submissions.filter((sub) => sub.choice.includes('道のりにそえる'));
      const coffee = walk.submissions.filter((sub) => sub.choice.includes('コーヒーにそえる'));
      // 2 cargoes x 5 clues, then 3 pins x 5 clues behind each.
      expect(coffee.length, lead).toBeGreaterThanOrEqual(2 * 5);
      expect(journey.length, lead).toBeGreaterThanOrEqual(2 * 5 * 3 * 5);
      const wins = new Set<string>();
      let losses = 0;
      for (const sub of journey) {
        const result = ring(json, sub.state);
        expect(result, `${lead} ${sub.choice}`).not.toBeNull();
        const { cargo, coffee_clause, pin } = sub.after;
        const key = `${cargo}|${coffee_clause}|${sub.clue}|${pin}`;
        if (result!.ok) {
          wins.add(key);
        } else {
          losses += 1;
          // Failure resets the whole move together and shows only the retry scene.
          expect(result!.cleared, key).toBe(true);
          expect(new Set(result!.ens), key).toEqual(new Set([RETRY]));
        }
      }
      expect([...wins].sort(), lead).toEqual([
        'カップ|飲む|行かへん|楽屋口',
        'カップ|飲む|行かへん|正面の受付',
      ]);
      expect(losses, lead).toBeGreaterThan(wins.size);
      for (const stitch of [
        'retry',
        'served_front',
        'served_door',
        'reason_front',
        'reason_door',
      ]) {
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

  it('keeps the answer out of English until the round is rung', () => {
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

  it('records findings with check_link only after the round succeeds', () => {
    const fresh = (state?: string) => {
      const story = new Story(walks[0].json);
      story.allowExternalFunctionFallbacks = true;
      story.BindExternalFunction('present', () => true);
      if (state) story.state.LoadJson(state);
      return (a: string, b: string) => story.EvaluateFunction('check_link', [a, b]) as boolean;
    };
    const win = walks[0].walk.submissions.find(
      (sub) =>
        sub.choice.includes('道のりにそえる') &&
        sub.clue === '行かへん' &&
        sub.after.pin === '楽屋口' &&
        sub.after.coffee_clause === '飲む' &&
        sub.after.cargo === 'カップ',
    );
    expect(win).toBeTruthy();
    expect(fresh()('飲む', '八重の招待状')).toBe(false);
    // Resume after the bell and read the link rule from the settled state.
    const story = new Story(walks[0].json);
    story.allowExternalFunctionFallbacks = true;
    story.BindExternalFunction('present', () => true);
    story.state.LoadJson(win!.state);
    story.ChooseChoiceIndex(
      story.currentChoices.find((c) => c.text.includes('ベルを鳴らす'))!.index,
    );
    while (story.canContinue) story.Continue();
    const link = (a: string, b: string) => story.EvaluateFunction('check_link', [a, b]) as boolean;
    for (const [a, b] of [
      ['飲む', '八重の招待状'],
      ['ランタンの店', '行かへん'],
    ]) {
      expect(link(a, b)).toBe(true);
      expect(link(b, a)).toBe(true);
    }
    expect(link('断ったって', '飲む')).toBe(false);
    expect(link('二つの受取場所', 'ランタンの店')).toBe(false);
  });

  it('keeps the fixed plants: equal points, no 店内 label, postcard, lid, diary, Ritsu live', () => {
    expect(source).not.toContain('店内');
    const pointLines = lines.filter((line) => line.stitch === 'points').map((line) => line.text);
    const front = pointLines.find((text) => text.includes('正面の受付。'))!;
    const door = pointLines.find((text) => text.startsWith('楽屋口。'))!;
    for (const text of [front, door]) expect(text).toMatch(/歩いて三分。係が一人。/);
    const cafe = lines
      .filter((line) => line.stitch === 'cafe')
      .map((line) => line.text)
      .join('');
    expect(cafe).toContain('劇場の中にある');
    expect(source).toContain('雨の中で迎えの車を待って、靴下までぬれたよ。今はもう乾いたよ。');
    expect(source).toContain('# note: dotonbori');
    expect(source).toContain('# clue: とわの道のり日記');
    expect(source).toContain('# speaker: ritsu');
    expect(source).toContain('今回　五件');
    expect(source).not.toMatch(/当番表|四つ/);
    for (const forbidden of ['母にも', '母へ', '糸と澄より', '娘たちが自分で書いた']) {
      expect(source, forbidden).not.toContain(forbidden);
    }
  });
});
