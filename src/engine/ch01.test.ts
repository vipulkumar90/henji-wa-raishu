import { Story } from 'inkjs';
import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import catalogJson from '../../stories/vol1/ch01.clues.json';
import source from '../../stories/vol1/ch01.ink?raw';
import generated from '../generated/vol1/ch01.json';
import { loadClues } from './clues';
import { parseLine } from './markup';
import { tagValues } from './story';

const SPEAKERS = new Set(['ito', 'sumi', 'naho', 'riku', 'mame', 'narrator']);
const EXPRESSIONS = new Set(['neutral', 'smile', 'surprised', 'serious', 'embarrassed', 'angry']);
const BACKGROUNDS = new Set(['cafe_day', 'cafe_night', 'wakato_dusk']);

/**
 * Japanese forms whose meaning decides a deduction or a later reveal. No `# en:` line may contain
 * them: English assistance never prints the decisive form, and the only Japanese allowed in English
 * text is the single word gloss below.
 * - あげた / もらった: direction of the cup (奈保→糸 or 糸→奈保).
 * - 奈保→糸 / 糸→奈保: the stamp arrows.
 * - 店に渡す / 受取人 / 注文主: who the bean docket and the order name (Ch7 and Vol.3 plants).
 * - に / から: particles that mark who a cup is for or comes from; any kana is rejected below.
 * - 一枚 / 二袋 / 一杯: counters that later chapters make decisive.
 */
const DECISIVE_FORMS = [
  'あげた',
  'もらった',
  '奈保→糸',
  '糸→奈保',
  '店に渡す',
  '受取人',
  '注文主',
  'に',
  'から',
  '一枚',
  '二袋',
  '一杯',
];

// The Ch1 copy sheet (bible v3): H hint, G gloss, C control labels, R retry.
const HINT = 'Read both accounts before turning the stamp.';
const GLOSS = '伝票 = ticket';
const CONTROLS = ['Inspect', 'Turn stamp', 'Stamp'];
const RETRY = 'Set the stamp again when you’re ready.';
const DEDUCTION_STITCHES = new Set([
  'exhibits',
  'ito_account',
  'riku_account',
  'ticket',
  'verbs',
  'arrows',
  'proof',
  'revise',
  'check_stamp',
  'retry',
]);
const ALLOWED_DEDUCTION_ENGLISH = new Set([HINT, GLOSS, RETRY, ...CONTROLS]);
// English wording about who gave or received the cup, banned before the stamp is accepted.
const DIRECTION_WORDS = /\b(gave|given|giving|receiv\w*|accept\w*|handed|borrow\w*)\b/i;
const PRE_STAMP_STITCHES = new Set(['counter', ...DEDUCTION_STITCHES]);

const ARGUMENTS = ['あげた', 'もらった'];
const DIRECTIONS = ['奈保→糸', '糸→奈保'];
const VARIABLES = [
  'lead',
  'saw_ito',
  'saw_riku',
  'saw_ticket',
  'argument',
  'direction',
  'stamped',
  'submitted_clue',
];

type Observed = { path: string; stitch: string; text: string; tags: string[] };
type Node = { state: string; owned: string[] };

function stitchOf(path: string) {
  const part = path.split('.')[1] ?? '';
  return /^\d+$/.test(part) || part === '' ? '(start)' : part;
}

const json = compileInk(source, 'vol1/ch01.ink');
const catalog = loadClues(catalogJson);
const declaredStitches = [...source.matchAll(/^=\s+([^\s=]+)\s*$/gm)].map((match) => match[1]);

function walkEverything() {
  const story = new Story(json);
  story.allowExternalFunctionFallbacks = true;
  story.onError = (message) => {
    throw new Error(message);
  };
  let owned = new Set<string>();
  story.BindExternalFunction('present', (id: unknown) => typeof id === 'string' && owned.has(id));

  const lines = new Map<string, Observed>();
  const choiceTags: { stitch: string; text: string; tags: string[] }[] = [];
  const nodes = new Map<string, Node>();
  const edges = new Map<string, string[]>();
  const ends = new Map<string, { lead: string; stitch: string }>();
  const submissions = new Map<string, Set<boolean>>();
  const reachedStitches = new Set<string>();
  const grants = new Set<string>();
  const tagsSeen = new Set<string>();
  let acceptedState = '';
  let lastPath = '';

  // Run to the next choice point or the end. Ink state also carries visit counters, so nodes are
  // keyed on what can influence the story: the pending choices, its variables and the inventory.
  function settle() {
    while (story.canContinue) {
      const text = (story.Continue() ?? '').trim();
      const tags = story.currentTags ?? [];
      const path = story.state.previousPointer.path?.toString() ?? lastPath;
      const stitch = stitchOf(path);
      lastPath = path;
      reachedStitches.add(stitch);
      if (text || tags.length) lines.set(`${path}|${text}`, { path, stitch, text, tags });
      for (const tag of tags) tagsSeen.add(tag);
      for (const id of tagValues(tags, 'clue')) {
        owned.add(id);
        grants.add(id);
      }
    }
    if (!story.currentChoices.length) {
      const lead = String(story.variablesState.$('lead'));
      const key = `END|${lead}|${stitchOf(lastPath)}`;
      ends.set(key, { lead, stitch: stitchOf(lastPath) });
      return key;
    }
    const vars = VARIABLES.map((name) => String(story.variablesState.$(name)));
    const targets = story.currentChoices.map((choice) => choice.targetPath?.toString());
    const key = JSON.stringify([targets, vars, [...owned].sort()]);
    if (!nodes.has(key)) {
      for (const choice of story.currentChoices) {
        choiceTags.push({
          stitch: stitchOf(lastPath),
          text: choice.text,
          tags: choice.tags ?? [],
        });
      }
      nodes.set(key, { state: story.state.ToJson(), owned: [...owned] });
    }
    return key;
  }

  const startKey = settle();
  const queue = [startKey];
  const queued = new Set(queue);
  while (queue.length) {
    const key = queue.shift()!;
    const node = nodes.get(key);
    if (!node) continue;
    story.state.LoadJson(node.state);
    const choices = story.currentChoices.map((choice) => ({
      index: choice.index,
      tags: choice.tags ?? [],
    }));
    const before = [
      String(story.variablesState.$('argument')),
      String(story.variablesState.$('direction')),
    ];
    for (const choice of choices) {
      const presentTags = tagValues(choice.tags, 'present');
      const submitted = presentTags.length ? [...node.owned] : [null];
      for (const id of submitted) {
        story.state.LoadJson(node.state);
        owned = new Set(node.owned);
        if (id !== null) story.variablesState.$('submitted_clue', id);
        story.ChooseChoiceIndex(choice.index);
        const child = settle();
        if (id !== null) {
          const outcome = story.variablesState.$('stamped') === true;
          const attempt = `${before[0]}|${before[1]}|${id}`;
          submissions.set(attempt, (submissions.get(attempt) ?? new Set()).add(outcome));
          if (outcome && !acceptedState) acceptedState = story.state.ToJson();
        }
        edges.set(key, [...(edges.get(key) ?? []), child]);
        if (!queued.has(child)) {
          queued.add(child);
          queue.push(child);
        }
      }
    }
  }

  // Reverse reachability from every ending proves there is no dead end or trap loop.
  const canEnd = new Set(ends.keys());
  for (let changed = true; changed;) {
    changed = false;
    for (const [from, tos] of edges) {
      if (!canEnd.has(from) && tos.some((to) => canEnd.has(to))) {
        canEnd.add(from);
        changed = true;
      }
    }
  }
  const stuck = [...queued].filter((key) => !canEnd.has(key));

  return {
    lines: [...lines.values()],
    choiceTags,
    ends: [...ends.values()],
    stuck,
    submissions,
    reachedStitches,
    grants,
    tagsSeen,
    acceptedState,
    nodeCount: queued.size,
  };
}

const walk = walkEverything();
const contentLines = walk.lines.filter((line) => line.text);

describe('Chapter 1 Ink', () => {
  it('compiles without errors and matches the checked-in JSON', () => {
    expect(generated).toEqual(JSON.parse(json));
  });

  it('walks every branch: no dead ends, every stitch reachable, both routes reach chapter_end', () => {
    expect(walk.nodeCount).toBeGreaterThan(10);
    expect(walk.stuck).toEqual([]);
    // check_stamp and revise print nothing; check_stamp is exercised by every submission below.
    const silent = new Set(['check_stamp', 'revise']);
    expect(new Set(walk.reachedStitches)).toEqual(
      new Set(['(start)', ...declaredStitches.filter((name) => !silent.has(name))]),
    );
    expect(declaredStitches).toEqual(expect.arrayContaining([...silent]));
    expect(walk.ends.length).toBeGreaterThan(0);
    expect(new Set(walk.ends.map((end) => end.stitch))).toEqual(new Set(['chapter_end']));
    expect(new Set(walk.ends.map((end) => end.lead))).toEqual(new Set(['ito', 'sumi']));
    expect(source).toMatch(/^=== v1_hibikino ===$/m);
  });

  it('gives every line and choice an English translation and valid presentation metadata', () => {
    expect(contentLines.length).toBeGreaterThan(80);
    for (const line of contentLines) {
      const where = `"${line.text}"`;
      expect(tagValues(line.tags, 'en').length, `# en: on ${where}`).toBe(1);
      const speaker = tagValues(line.tags, 'speaker');
      expect(speaker.length, `# speaker: on ${where}`).toBe(1);
      expect(SPEAKERS.has(speaker[0]), `speaker ${speaker[0]} on ${where}`).toBe(true);
      expect(
        tagValues(line.tags, 'expr').every((id) => EXPRESSIONS.has(id)),
        where,
      ).toBe(true);
      expect(
        tagValues(line.tags, 'bg').every((id) => BACKGROUNDS.has(id)),
        where,
      ).toBe(true);
      expect(tagValues(line.tags, 'expr').length, `# expr: on ${where}`).toBe(1);
      expect(tagValues(line.tags, 'bg').length, `# bg: on ${where}`).toBe(1);
    }
    expect(walk.choiceTags.length).toBeGreaterThan(10);
    for (const choice of walk.choiceTags) {
      expect(tagValues(choice.tags, 'en').length, `# en: on choice "${choice.text}"`).toBe(1);
    }
  });

  it('keeps furigana and clue markup well formed', () => {
    for (const line of contentLines) {
      for (const segment of parseLine(line.text)) {
        if (segment.kind === 'text') {
          expect(segment.base, line.text).not.toMatch(/[｜《》〖〗]/);
        }
        if (segment.kind === 'ruby') {
          expect(segment.reading, line.text).toMatch(/^[ぁ-ゖァ-ヺー]+$/);
        }
      }
    }
  });

  it('declares every clue in LIST clues and the catalog, and every clue is obtainable', () => {
    expect(catalog.errors).toEqual([]);
    const listed = /^LIST clues = (.+)$/m
      .exec(source)?.[1]
      .split(',')
      .map((id) => id.trim());
    expect(listed).toBeDefined();
    const catalogIds = [...catalog.clues.keys()];
    expect([...(listed ?? [])].sort()).toEqual([...catalogIds].sort());
    const used = new Set<string>();
    for (const line of contentLines) {
      for (const id of tagValues(line.tags, 'clue')) used.add(id);
      for (const segment of parseLine(line.text)) {
        if (segment.kind === 'clue') used.add(segment.base);
      }
    }
    for (const id of used) expect(catalogIds, `clue ${id}`).toContain(id);
    expect([...walk.grants].sort()).toEqual([...catalogIds].sort());
    for (const clue of catalog.clues.values()) {
      for (const text of clue.lines) {
        expect(
          parseLine(text).every(
            (segment) => segment.kind !== 'text' || !/[｜《》〖〗]/.test(segment.base),
          ),
          text,
        ).toBe(true);
      }
    }
  });

  it('has exactly one contradiction and exactly one winning stamp, with both outcomes reachable', () => {
    const contradictions = contentLines.filter(
      (line) => tagValues(line.tags, 'contradiction').length,
    );
    expect(contradictions).toHaveLength(1);
    const id = tagValues(contradictions[0].tags, 'contradiction')[0];
    expect(contradictions[0].stitch).toBe('proof');
    const presentTags = walk.choiceTags.flatMap((choice) => tagValues(choice.tags, 'present'));
    expect(presentTags.length).toBeGreaterThan(0);
    expect(new Set(presentTags)).toEqual(new Set([id]));

    // 2 words x 2 arrows x 7 owned clues, each submitted to the stamp.
    expect(walk.submissions.size).toBe(ARGUMENTS.length * DIRECTIONS.length * catalog.clues.size);
    const wins = [...walk.submissions].filter(([, outcomes]) => outcomes.has(true));
    expect(wins.map(([attempt]) => attempt)).toEqual(['もらった|奈保→糸|積荷伝票']);
    for (const [, outcomes] of walk.submissions) expect(outcomes.size).toBe(1);
    // Success and failure both have their own scene.
    expect(walk.reachedStitches.has('accepted')).toBe(true);
    expect(walk.reachedStitches.has('retry')).toBe(true);
  });

  it('is not a two-against-one vote: the ticket speaks only to the contents, the verb decides direction', () => {
    const accounts = contentLines.filter((line) =>
      ['ito_account', 'riku_account', 'ticket'].includes(line.stitch),
    );
    const speakers = accounts.map((line) => tagValues(line.tags, 'speaker')[0]);
    // Sumi reads the ticket but gives no directional testimony.
    expect(speakers.sort()).toEqual(['ito', 'riku', 'sumi']);
    expect(accounts.find((line) => line.stitch === 'ticket')?.text).not.toMatch(/あげた|もらった/);
  });

  it('evaluates check_link in Ink only after the stamp, in either order', () => {
    const evaluator = new Story(json);
    evaluator.allowExternalFunctionFallbacks = true;
    evaluator.BindExternalFunction('present', () => true);
    const link = (a: string, b: string) => evaluator.EvaluateFunction('check_link', [a, b]);
    expect(walk.acceptedState).not.toBe('');
    evaluator.state.LoadJson(walk.acceptedState);
    expect(link('積荷伝票', 'もらった')).toBe(true);
    expect(link('もらった', '積荷伝票')).toBe(true);
    expect(link('積荷伝票', 'あげた')).toBe(false);
    expect(link('あげた', 'もらった')).toBe(false);
    const fresh = new Story(json);
    fresh.allowExternalFunctionFallbacks = true;
    fresh.BindExternalFunction('present', () => true);
    expect(fresh.EvaluateFunction('check_link', ['積荷伝票', 'もらった'])).toBe(false);
  });

  it('gives the custody carbon its own scene and grants its clue', () => {
    const scene = contentLines.filter((line) => ['carbon', 'blot'].includes(line.stitch));
    expect(scene.length).toBeGreaterThanOrEqual(6);
    expect(walk.grants.has('豆の控え')).toBe(true);
    expect(walk.grants.has('豆の渡し先')).toBe(true);
  });

  it('does not reveal the mother-also order before Chapter 7', () => {
    const everything = [
      source,
      JSON.stringify(catalogJson),
      ...contentLines.map((line) => line.text + line.tags.join('')),
    ].join('\n');
    for (const forbidden of ['母にも', '母へ', '糸と澄より', '娘たちが自分で書いた']) {
      expect(everything, forbidden).not.toContain(forbidden);
    }
  });

  it('never prints a decisive Japanese form in English text', () => {
    const english = [
      ...contentLines.flatMap((line) => tagValues(line.tags, 'en')),
      ...walk.choiceTags.flatMap((choice) => tagValues(choice.tags, 'en')),
    ];
    expect(english.length).toBeGreaterThan(80);
    for (const text of english) {
      const stripped = text === GLOSS ? '' : text;
      for (const form of DECISIVE_FORMS) expect(stripped, text).not.toContain(form);
      // No kana, kanji or arrows at all, apart from the single approved gloss.
      expect(stripped, text).not.toMatch(/[぀-ヿ㐀-鿿→]/);
    }
  });

  it('limits English inside the deduction to the copy sheet and keeps the cup direction unspoken', () => {
    const deduction = [
      ...contentLines.filter((line) => DEDUCTION_STITCHES.has(line.stitch)),
      ...walk.choiceTags.filter((choice) => DEDUCTION_STITCHES.has(choice.stitch)),
    ];
    expect(deduction.length).toBeGreaterThan(10);
    for (const entry of deduction) {
      const [en] = tagValues(entry.tags, 'en');
      expect(ALLOWED_DEDUCTION_ENGLISH.has(en), `English "${en}" is not on the copy sheet`).toBe(
        true,
      );
    }
    for (const line of contentLines.filter((entry) => PRE_STAMP_STITCHES.has(entry.stitch))) {
      expect(tagValues(line.tags, 'en')[0], line.text).not.toMatch(DIRECTION_WORDS);
    }
  });
});
