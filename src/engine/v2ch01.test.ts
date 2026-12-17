import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol2/ch01.clues.json';
import source from '../../stories/vol2/ch01.ink?raw';
import meta from '../../stories/vol2/ch01.meta.json';
import { loadClues } from './clues';
import { parseLine } from './markup';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

const json = compileInk(source, 'vol2/ch01.ink');
const walk = walkChapter({ json, source });
const catalog = loadClues(catalogJson);
const lines = walk.lines.filter((line) => line.text);
const deduction = new Set(['exhibits', 'evidence', 'hat', 'bow', 'proof', 'retry']);
const allowed = new Set([
  'Read the cue before marking the photographs.',
  '拍手 = applause',
  'Inspect',
  'Freeze',
  'Mark',
  'Submit',
  'The lamp has warmed up again.',
]);
const live = '手で動かした場面';
const playback = '映像を流した場面';
const win = `${live}|${playback}|進行表`;
const move = (vars: Record<string, string>, clue: string) =>
  `${vars.hat_source}|${vars.bow_source}|${clue}`;

describe('Volume 2 Chapter 1', () => {
  it('walks every stitch, preserves the chosen lead and ends both routes without traps', () => {
    expect(walk.stuck).toEqual([]);
    expect(walk.nodeCount).toBeGreaterThan(20);
    expect(new Set(walk.ends.map((end) => end.stitch))).toEqual(new Set(['chapter_end']));
    expect(new Set(walk.ends.map((end) => end.vars.lead))).toEqual(new Set(['jin', 'uta']));
    expect(walk.ends.every((end) => end.vars.won === 'true')).toBe(true);
    const { stitches } = declaredNames(source);
    expect(new Set(walk.reachedStitches)).toEqual(
      new Set(stitches.filter((name) => !meta.silent.includes(name))),
    );
    expect(source).toMatch(/^=== v2_hibikino ===$/m);
    for (const line of ['僕が持ちます。ここ、僕の名前でしょう。', '私が持ちます。角を折らないで。'])
      expect(source).toContain(line);
  });

  it('accepts exactly live hat, recorded bow and the owned completed cue on either route', () => {
    for (const lead of ['jin', 'uta']) {
      const submissions = walk.submissions.filter((sub) => sub.before.lead === lead);
      const attempts = new Map<string, Set<boolean>>();
      for (const sub of submissions) {
        const key = move(sub.before, sub.clue);
        attempts.set(key, (attempts.get(key) ?? new Set()).add(sub.after.won === 'true'));
      }
      // Blank fields are also submittable: 3 x 3 drafts x 2 owned attachments.
      expect(attempts.size, lead).toBe(18);
      expect([...attempts].filter(([, result]) => result.has(true)).map(([key]) => key)).toEqual([
        win,
      ]);
      for (const result of attempts.values()) expect(result.size).toBe(1);
      for (const loss of submissions.filter((sub) => sub.after.won !== 'true')) {
        expect([loss.after.hat_source, loss.after.bow_source, loss.after.submitted_clue]).toEqual([
          '',
          '',
          '',
        ]);
      }
    }
  });

  it('requires ownership even with the right cue id and marks', () => {
    const story = new Story(json);
    story.BindExternalFunction('present', () => false);
    story.variablesState.$('hat_source', live);
    story.variablesState.$('bow_source', playback);
    story.variablesState.$('submitted_clue', '進行表');
    story.ChoosePathString('v2_hibikino.check_report');
    while (story.canContinue) story.Continue();
    expect(story.variablesState.$('won')).toBe(false);
    expect(story.variablesState.$('hat_source')).toBe('');
    expect(story.variablesState.$('bow_source')).toBe('');
    expect(story.variablesState.$('submitted_clue')).toBe('');
  });

  it('links the exhibits only after commitment, in either order', () => {
    const story = new Story(json);
    story.BindExternalFunction('present', () => true);
    const link = (a: string, b: string) => story.EvaluateFunction('check_link', [a, b]);
    expect(link('拍手の写真', '進行表')).toBe(false);
    expect(link('進行表', '拍手の写真')).toBe(false);
    const accepted = walk.submissions.find((sub) => sub.after.won === 'true');
    expect(accepted).toBeDefined();
    story.state.LoadJson(accepted!.state);
    expect(link('拍手の写真', '進行表')).toBe(true);
    expect(link('進行表', '拍手の写真')).toBe(true);
    expect(link('拍手の写真', '拍手の写真')).toBe(false);
    expect(link('進行表', '料金表')).toBe(false);
  });

  it('grants only the two specified exhibits with protected catalog wording', () => {
    expect(catalog.errors).toEqual([]);
    expect([...walk.grants].sort()).toEqual(['拍手の写真', '進行表'].sort());
    expect([...catalog.clues.keys()].sort()).toEqual([...walk.grants].sort());
    expect(source).toContain('LIST clues = 拍手の写真, 進行表');
    expect(JSON.stringify(catalogJson)).not.toMatch(
      /enLines|titleEn|映像を流した場面|手で動かした場面/,
    );
    expect(catalogJson[1].lines).toContain('帽子のあと、一礼だけ再生');
  });

  it('keeps all deduction English on the approved H/G/C/R sheet', () => {
    const entries = [...lines, ...walk.choiceTags].filter((entry) => deduction.has(entry.stitch));
    expect(entries.length).toBeGreaterThan(20);
    for (const entry of entries) {
      expect(allowed.has(tagValues(entry.tags, 'en')[0]), entry.text).toBe(true);
    }
    for (const entry of [...lines, ...walk.choiceTags]) {
      for (const english of tagValues(entry.tags, 'en')) {
        for (const decisive of meta.decisive) expect(english).not.toContain(decisive);
      }
    }
  });

  it('keeps two masked drafts possible, with no source-specific staging before commitment', () => {
    // With the scope word blank, either だけ or も fits; the same evidence supports both drafts.
    const cue = catalogJson[1].lines[0];
    expect(cue.replace('だけ', '□')).toBe('帽子のあと、一礼□再生');
    const survivors = [
      { hat: live, bow: playback, clue: '進行表' },
      { hat: playback, bow: playback, clue: '進行表' },
    ];
    expect(new Set(survivors.map((draft) => `${draft.hat}|${draft.bow}`)).size).toBe(2);
    for (const draft of survivors) {
      expect(
        walk.submissions.some(
          (sub) =>
            sub.before.hat_source === draft.hat &&
            sub.before.bow_source === draft.bow &&
            sub.clue === draft.clue,
        ),
      ).toBe(true);
    }
    const precommit = lines.filter(
      (entry) => !['accepted', 'booth', 'insert', 'chapter_end'].includes(entry.stitch),
    );
    for (const line of precommit) {
      expect(tagValues(line.tags, 'en')[0]).not.toMatch(
        /hat (?:was |as )?live|bow (?:was |as )?playback|only the bow|shutter|operator stands clear|lamp is cut/i,
      );
    }
    expect(
      lines.find((line) =>
        parseLine(line.text)
          .map((part) => part.base)
          .join('')
          .includes('投影の口は閉める'),
      )?.stitch,
    ).toBe('booth');
    expect(lines.find((line) => line.text.includes('その灯りを切る'))?.stitch).toBe('booth');
    expect(source).toContain('白黒の図');
  });

  it('has matched witness staging and exactly one presentation claim', () => {
    for (const testimony of [
      '帽子の場面もおじぎも、幕の裏で人が動かしたよ。',
      '帽子の場面もおじぎも、映像を流したのよ。',
    ]) {
      const found = lines.find((line) => line.text === testimony);
      expect(found).toBeDefined();
      expect(tagValues(found!.tags, 'expr')).toEqual(['neutral']);
      expect(found!.stitch).toBe('rehearsal');
    }
    const claims = lines.filter((line) => tagValues(line.tags, 'contradiction').length);
    expect(claims).toHaveLength(1);
    expect(tagValues(claims[0].tags, 'contradiction')).toEqual(['stage_claim']);
    expect(new Set(walk.choiceTags.flatMap((choice) => tagValues(choice.tags, 'present')))).toEqual(
      new Set(['stage_claim']),
    );
  });

  it('plants the protected terms, credit and complaint without premature quantities or worked returns', () => {
    for (const pinned of [
      '代金（税込） 八千円／予約金 二千円（代金の一部）',
      '取り置きのみ。ご入金は別途記録します。',
      '引き渡すまで、保管は制作側',
      '｜お預り《おあずかり》五百円／｜お釣《おつり》七十円',
      '皿は四枚。売店の商品は五点。手袋は六組。',
      '荷造り　ウタ',
      '二十時',
      '｜再生《さいせい》',
    ])
      expect(source).toContain(pinned);
    expect(source).not.toMatch(
      /一枚しかない|原画一枚|原画は一枚|お預り一万円|お釣二千円|予約金なら|残り六千/,
    );
    expect(walk.tagsSeen.has('note: paper_kappa')).toBe(true);
  });

  it('gives every line metadata and keeps ruby and clue spans valid', () => {
    expect(lines.length).toBeGreaterThan(110);
    for (const line of lines) {
      for (const tag of ['speaker', 'expr', 'bg', 'en'])
        expect(tagValues(line.tags, tag)).toHaveLength(1);
      for (const segment of parseLine(line.text)) {
        if (segment.kind === 'text') expect(segment.base).not.toMatch(/[｜《》〖〗]/);
        if (segment.kind === 'ruby') expect(segment.reading).toMatch(/^[ぁ-ゖァ-ヺー]+$/);
      }
    }
    for (const choice of walk.choiceTags) expect(tagValues(choice.tags, 'en')).toHaveLength(1);
  });
});
