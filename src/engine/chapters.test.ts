import { describe, expect, it } from 'vitest';
import { compileInk } from '../../stories/compile-ink.mjs';
import { backgroundIds, portraitFiles, portraitFor } from '../ui/art';
import { expressions, narrator, speakers } from '../ui/cast';
import { noteIds, yokaiIds } from '../ui/casebook';
import { chapterId } from './chapterId';
import { loadClues } from './clues';
import { tagValues } from './story';
import { declaredNames, walkChapter } from './walk';

const sources = import.meta.glob<string>('../../stories/vol*/ch*.ink', {
  query: '?raw',
  import: 'default',
  eager: true,
});
const catalogs = import.meta.glob<unknown>('../../stories/vol*/ch*.clues.json', {
  import: 'default',
  eager: true,
});
const metas = import.meta.glob<{ decisive?: string[]; silent?: string[] }>(
  '../../stories/vol*/ch*.meta.json',
  { import: 'default', eager: true },
);
const generated = import.meta.glob<unknown>('../generated/vol*/ch*.json', {
  import: 'default',
  eager: true,
});

const hasJapanese = (text: string) => /[぀-ヿ㐀-鿿]/.test(text);
const speakerIds = new Set([...Object.keys(speakers), narrator]);
const expressionIds = new Set<string>(expressions);
const backgrounds = new Set<string>(backgroundIds);
const yokai = new Set<string>(yokaiIds);
const notes = new Set<string>(noteIds);
const portraits = new Set<string>(portraitFiles);

const chapters = Object.entries(sources)
  .map(([path, source]) => ({ id: chapterId(path), path, source }))
  .sort((a, b) => a.id.localeCompare(b.id));

const find = <T>(table: Record<string, T>, path: string, suffix: string) =>
  table[path.replace(/\.ink$/, suffix)];

it('finds the chapter sources', () => {
  expect(chapters.length).toBeGreaterThan(0);
});

describe.each(chapters)('$id', ({ id, path, source }) => {
  const json = compileInk(source, path.replace(/^.*stories\//, ''));
  const catalog = loadClues(find(catalogs, path, '.clues.json'));
  const meta = find(metas, path, '.meta.json');
  const walk = walkChapter({ json, source });
  const contentLines = walk.lines.filter((line) => line.text);
  const everyTag = [...contentLines, ...walk.choiceTags].flatMap((entry) => entry.tags);
  const where = (text: string) => `"${text}"`;

  it('matches the generated JSON', () => {
    const file =
      generated[
        path
          .replace('stories/', 'src/generated/')
          .replace(/^(\.\.\/\.\.\/)src\/generated\//, '../generated/')
          .replace(/\.ink$/, '.json')
      ];
    expect(file, `${id} generated json (run npm run ink)`).toBeDefined();
    expect(JSON.stringify(file)).toBe(JSON.stringify(JSON.parse(json)));
  });

  it('has a valid clue catalog that matches LIST clues', () => {
    expect(catalog.errors).toEqual([]);
    const listed = /^LIST clues = (.+)$/m
      .exec(source)?.[1]
      .split(',')
      .map((name) => name.trim());
    expect(listed, 'LIST clues').toBeDefined();
    const catalogIds = [...catalog.clues.keys()];
    expect([...(listed ?? [])].sort()).toEqual([...catalogIds].sort());
    // A clue granted again in a later chapter (carried over) lives in an earlier chapter's catalog.
    const anyId = new Set(
      (Object.values(catalogs) as { id: string }[][]).flatMap((c) => c.map((x) => x.id)),
    );
    for (const clue of tagValues(everyTag, 'clue')) expect(anyId, `clue ${clue}`).toContain(clue);
  });

  it('uses only known speakers, expressions, backgrounds and casebook ids', () => {
    for (const line of contentLines) {
      for (const speaker of tagValues(line.tags, 'speaker')) {
        expect(speakerIds.has(speaker), `speaker ${speaker} on ${where(line.text)}`).toBe(true);
      }
    }
    for (const expr of tagValues(everyTag, 'expr'))
      expect(expressionIds, `expr ${expr}`).toContain(expr);
    for (const bg of tagValues(everyTag, 'bg')) expect(backgrounds, `bg ${bg}`).toContain(bg);
    for (const y of tagValues(everyTag, 'yokai')) expect(yokai, `yokai ${y}`).toContain(y);
    for (const n of tagValues(everyTag, 'note')) expect(notes, `note ${n}`).toContain(n);
  });

  it('resolves every portrait without throwing', () => {
    for (const line of contentLines) {
      const speaker = tagValues(line.tags, 'speaker').at(-1);
      const expr = tagValues(line.tags, 'expr').at(-1);
      const file = portraitFor(speaker, expr);
      expect(file === null || portraits.has(file), `${speaker}_${expr}`).toBe(true);
    }
  });

  it('gives every spoken Japanese line and choice an English translation', () => {
    const missing = [
      ...contentLines.filter(
        (line) =>
          hasJapanese(line.text) &&
          tagValues(line.tags, 'speaker').length > 0 &&
          tagValues(line.tags, 'en').length === 0,
      ),
      ...walk.choiceTags.filter(
        (choice) => hasJapanese(choice.text) && tagValues(choice.tags, 'en').length === 0,
      ),
    ].map((entry) => entry.text);
    expect(missing).toEqual([]);
  });

  it('walks every branch to chapter_end with no dead ends', () => {
    expect(walk.stuck).toEqual([]);
    expect(walk.ends.length).toBeGreaterThan(0);
    expect(new Set(walk.ends.map((end) => end.stitch))).toEqual(new Set(['chapter_end']));
    const { stitches, knots } = declaredNames(source);
    const silent = new Set(meta?.silent ?? []);
    for (const name of stitches.filter((stitch) => !silent.has(stitch))) {
      expect(walk.reachedStitches, `stitch ${name} reached`).toContain(name);
    }
    for (const name of knots) expect(walk.reachedKnots, `knot ${name} reached`).toContain(name);
  });

  it('keeps decisive forms out of English text', () => {
    if (!meta?.decisive) return;
    const english = [...contentLines, ...walk.choiceTags].flatMap((entry) =>
      tagValues(entry.tags, 'en'),
    );
    for (const text of english) {
      for (const form of meta.decisive) expect(text, `"${form}" in "${text}"`).not.toContain(form);
    }
  });
});
