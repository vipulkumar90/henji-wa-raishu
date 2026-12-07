import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol1/ch06.clues.json';
import source from '../../stories/vol1/ch06.ink?raw';
import meta from '../../stories/vol1/ch06.meta.json';
import { loadClues } from './clues';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

// The Ch6 copy sheet (bible v3): H hint, G gloss, C control labels, R retry.
const HINT = 'Read each part aloud before assigning it.';
const GLOSS = '一杯 = one cup';
const CONTROLS = [
  'Inspect',
  'Rehearse',
  'Place tray',
  'Present',
  // Payoff choices after the editor is named are not part of the deduction.
];
const RETRY = 'Put the tray down and try the whole exchange again.';
const ALLOWED = new Set([HINT, GLOSS, RETRY, ...CONTROLS]);
const DEDUCTION_STITCHES = new Set([
  'exhibits',
  'tr1',
  'tr2',
  'card',
  'roster',
  'rehearse',
  'rehearse2',
  'rehearse3',
  'go',
  'revise_a',
  'check_rehearse',
  'retry_a',
  'blind',
  'match',
  'tray',
  'rule',
  'proof',
  'revise_b',
  'check_editor',
  'retry_b',
]);
// English that names the answer must not appear before the move is committed.
const LEAK =
  /\b(humble|humbl\w*|respectful\w*|honorific\w*|bearer|witness\w*|carrier|commit\w*|confirm\w*|undertook|undertak\w*)\b/i;

const withLead = (lead: string) => source.replace('VAR lead = ""', `VAR lead = "${lead}"`);
const compile = (lead: string) => compileInk(withLead(lead), 'vol1/ch06.ink');
const catalog = loadClues(catalogJson);
const { stitches: declared } = declaredNames(source);
const walks = (['ito', 'sumi'] as const).map((lead) => {
  const json = compile(lead);
  return { lead, json, walk: walkChapter({ json, source: withLead(lead) }) };
});
const first = walks[0].walk;
const lines = first.lines.filter((line) => line.text);

const runPath = (json: string, setup: Record<string, string | boolean>, path: string) => {
  const story = new Story(json);
  story.allowExternalFunctionFallbacks = true;
  story.BindExternalFunction('present', () => true);
  story.ChoosePathString('v1_tokyo.exhibits');
  for (const [name, value] of Object.entries(setup)) story.variablesState.$(name, value);
  story.ChoosePathString(path);
  const seen: string[] = [];
  while (story.canContinue) seen.push(story.Continue() ?? '');
  return { story, seen, choices: story.currentChoices.map((choice) => choice.text) };
};

describe('Chapter 6 Ink', () => {
  it('walks every branch for both leads: no dead ends, every stitch reachable', () => {
    for (const { lead, walk } of walks) {
      expect(walk.stuck, lead).toEqual([]);
      expect(new Set(walk.ends.map((end) => end.stitch)), lead).toEqual(new Set(['chapter_end']));
      expect(new Set(walk.ends.map((end) => end.vars.lead)), lead).toEqual(new Set([lead]));
      const expected = declared.filter((name) => !meta.silent.includes(name));
      expect(new Set(walk.reachedStitches), lead).toEqual(new Set(expected));
    }
    expect(source).toMatch(/^=== v1_tokyo ===$/m);
    expect(source).toMatch(/\{lead == "ito":/);
  });

  it('declares only its own clues and grants every one of them', () => {
    expect([...first.grants].sort()).toEqual([...catalog.clues.keys()].sort());
    expect(catalog.errors).toEqual([]);
  });

  it('has exactly one rehearsal cast; every wrong cast leaves both readers holding the handles', () => {
    const roles = ['運ぶ人の言葉', '立会人の言葉'];
    const guest = ['お客様の動き', '運ぶ人の動き'];
    let wins = 0;
    for (const { json } of walks) {
      for (const c1 of roles)
        for (const c2 of roles)
          for (const cg of guest) {
            const { story, seen, choices } = runPath(
              json,
              { c1, c2, cg },
              'v1_tokyo.check_rehearse',
            );
            if (story.variablesState.$('rehearsed') === true) {
              wins += 1;
              expect([c1, c2, cg].join('|')).toBe('運ぶ人の言葉|立会人の言葉|お客様の動き');
              expect(seen.join('')).toContain('一歩、前へ');
            } else {
              expect(choices, `${c1}|${c2}|${cg}`).toEqual(['トレーを置いて、はじめから']);
              for (const name of ['c1', 'c2', 'cg']) expect(story.variablesState.$(name)).toBe('');
            }
          }
    }
    expect(wins).toBe(2);
  });

  it('has exactly one winning editor naming, and every other move retries', () => {
    for (const { lead, walk } of walks) {
      const present = walk.submissions.filter((sub) => sub.choice.includes('この紙を見せる'));
      // 2 trays x 2 rule readings x the clues owned at that point.
      expect(present.length, lead).toBeGreaterThanOrEqual(2 * 2 * 4);
      const wins = new Set(
        present
          .filter((sub) => sub.after.editor_named === 'true')
          .map((sub) => `${sub.before.tray_who}|${sub.before.rule_who}|${sub.clue}`),
      );
      expect([...wins], lead).toEqual(['陸|運ぶ人が書く|六号の突き合わせ']);
      const losses = present.filter((sub) => sub.after.editor_named !== 'true');
      expect(losses.length, lead).toBeGreaterThan(wins.size);
      for (const loss of losses) {
        expect([loss.after.tray_who, loss.after.rule_who], lead).toEqual(['', '']);
      }
      for (const stitch of ['retry_a', 'retry_b', 'blind', 'restore_forms', 'named', 'confess']) {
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
      expect(deduction.length).toBeGreaterThan(40);
      for (const entry of deduction) {
        const [en] = tagValues(entry.tags, 'en');
        expect(ALLOWED.has(en), `English "${en}" is not on the copy sheet`).toBe(true);
      }
    }
  });

  it('keeps the role words out of English before the cast is committed', () => {
    for (const line of lines.filter(
      (entry) => entry.stitch === 'arrive' || DEDUCTION_STITCHES.has(entry.stitch),
    )) {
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

  it('blind review: both turns read identically with the forms blanked, then are restored', () => {
    const blind = lines.filter((line) => line.stitch === 'blind').map((line) => line.text);
    const turns = blind.filter((text) => /^[①②]/.test(text));
    expect(turns).toEqual(['①　では、最後の一杯を＿＿ね。', '②　では、最後の一杯を＿＿ね。']);
    expect(turns[0].slice(1)).toBe(turns[1].slice(1));
    for (const text of blind) {
      expect(text).not.toMatch(/お届け|お受け取り/);
    }
    // The restored forms appear again afterwards and the blank is gone from the rest of the play.
    const restored = lines.filter((line) => line.stitch === 'restore_forms').map((l) => l.text);
    expect(restored.join('')).not.toContain('＿＿');
    // Sumi's transcript lines use neutral Sumi metadata with the shared voice.
    const spoken = lines.filter((line) => /^[①②]　/.test(line.text));
    expect(spoken.length).toBeGreaterThanOrEqual(4);
    for (const line of spoken) {
      expect(tagValues(line.tags, 'speaker')).toEqual(['sumi']);
      expect(tagValues(line.tags, 'expr')).toEqual(['neutral']);
    }
  });

  it('records findings with check_link only after the editor is named', () => {
    const fresh = (state?: string) => {
      const story = new Story(walks[0].json);
      story.allowExternalFunctionFallbacks = true;
      story.BindExternalFunction('present', () => true);
      if (state) story.state.LoadJson(state);
      return (a: string, b: string) => story.EvaluateFunction('check_link', [a, b]) as boolean;
    };
    const win = walks[0].walk.submissions.find((sub) => sub.after.editor_named === 'true');
    expect(win).toBeTruthy();
    const before = fresh();
    expect(before('振替の控え', '訂正用紙の見本')).toBe(false);
    const won = fresh(win!.state);
    for (const [a, b] of [
      ['六号の出席票', 'お届けします'],
      ['振替の控え', '訂正用紙の見本'],
      ['発送控え', '原票の日付'],
      ['六号の突き合わせ', '発送控え'],
    ]) {
      expect(won(a, b)).toBe(true);
      expect(won(b, a)).toBe(true);
    }
    expect(won('発送控え', '陸の当番表')).toBe(false);
  });

  it('keeps the payoff: restored correction, Riku lines, Naho note and both cards', () => {
    const joined = lines.map((line) => line.text).join('\n');
    expect(joined).toContain('木曜も、四人で食べたかったんです。');
    expect(joined).toContain(
      '雨の中、待たせちゃったね。帰りは僕が箱を持つよ。木曜、一緒に朝ごはん食べない？',
    );
    expect(joined).toContain('靴下はもう乾いたよ。帰ったら、トーストを半分こしよう。');
    expect(joined).toContain('を当てて、細い線を、一本だけ引く。');
    expect(source).toContain('# note: kitchen_street');
    expect(source).toContain('# yokai: okiteke_hori');
    expect(first.tagsSeen.has('note: kitchen_street')).toBe(true);
    expect(first.tagsSeen.has('yokai: okiteke_hori')).toBe(true);
    // Ritsu stays a suspect until the editor is named: the blind review lists both men.
    const blind = lines.filter((line) => line.stitch === 'blind').map((line) => line.text);
    expect(blind.join('')).toContain('律');
    expect(blind.join('')).toContain('陸');
  });
});
