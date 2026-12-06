import { Story } from 'inkjs';
import { Compiler } from 'inkjs/compiler/Compiler';
import { describe, expect, it } from 'vitest';
import source from '../../stories/sample.ink?raw';
import sampleClues from '../../stories/sample.clues.json';
import sample from '../generated/sample.json';
import { loadStory, tagValues } from './story';
import type { InkLine } from './story';

function compile(ink = source) {
  const compiler = new Compiler(ink);
  const story = compiler.Compile();
  expect(compiler.errors).toEqual([]);
  expect(compiler.warnings).toEqual([]);
  return story.ToJson()!;
}

describe('sample Ink', () => {
  it('keeps the checked-in JSON in sync with a fresh compile', () => {
    expect(sample).toEqual(JSON.parse(compile()));
  });

  it('returns false for missing checks and inventory callbacks and safely ignores grants', () => {
    const engine = loadStory(
      compile(`
EXTERNAL check_link(a, b)
EXTERNAL present(id)
EXTERNAL grant_clue(id)
~ grant_clue("a")
~ temp linked = check_link("a", "b")
~ temp shown = present("a")
{linked || shown: unexpected|fallback}
-> END
`),
    );
    expect(engine.tryLinkViaStory('a', 'b')).toBe(false);
    expect(engine.next()).toMatchObject({ text: 'fallback' });
  });

  it('evaluates the sample link in Ink in either order without advancing the story', () => {
    const engine = loadStory(compile());
    const original = engine.next();
    const checkpoint = engine.saveState();
    expect(engine.tryLinkViaStory('青色切符', '受付簿')).toBe(true);
    expect(engine.tryLinkViaStory('受付簿', '青色切符')).toBe(true);
    expect(engine.tryLinkViaStory('合鍵', '青色切符')).toBe(false);
    expect(engine.saveState()).toBe(checkpoint);
    expect(original).toMatchObject({ chapter: 'arrival' });
  });

  it('uses the Ink fallback and refreshes the link evaluator with current flags', () => {
    const engine = loadStory(
      compile(`
EXTERNAL check_link(a, b)
VAR available = false
~ available = true
~ temp linked = check_link("a", "b")
{linked: linked|missing}
-> END
=== function check_link(a, b) ===
~ return available && a == "a" && b == "b"
`),
    );
    expect(engine.tryLinkViaStory('a', 'b')).toBe(false);
    expect(engine.next()).toMatchObject({ text: 'linked' });
    expect(engine.tryLinkViaStory('a', 'b')).toBe(true);
  });

  it('rejects a stale present choice without changing story state', () => {
    const engine = loadStory(compile(), { present: (id) => id === '青色切符' });
    engine.next();
    engine.choose(1);
    const beat = engine.next();
    if (beat.kind !== 'beat') throw new Error('Expected the contradiction beat');
    const choice = beat.choices.find((entry) => tagValues(entry.tags, 'present').includes('s1'));
    expect(choice).toBeDefined();
    const checkpoint = engine.saveState();
    expect(engine.presentViaStory('青色切符', 99)).toBe(false);
    expect(engine.saveState()).toBe(checkpoint);
    expect(engine.presentViaStory('青色切符', choice!.index)).toBe(true);
    expect(engine.next()).toMatchObject({ tags: ['en: The owner saw the ticket and nodded.'] });
    expect(engine.presentViaStory('青色切符', choice!.index)).toBe(false);
  });

  it('leaves a present choice available when submitted_clue is undeclared', () => {
    const engine = loadStory(compile('A prompt.\n* [Present]\n    -> END'));
    engine.next();
    const checkpoint = engine.saveState();
    expect(engine.presentViaStory('ticket', 0)).toBe(false);
    expect(engine.saveState()).toBe(checkpoint);
    engine.choose(0);
    expect(engine.next()).toEqual({ kind: 'end' });
  });

  it('explores every choice and clue pickup, reaches every knot, and ends every branch', () => {
    const json = compile();
    const clueList = new Story(json).listDefinitions?.lists.find((list) => list.name === 'clues');
    expect(clueList, 'LIST clues must be declared').toBeDefined();
    const requiredKnots = [...source.matchAll(/^===\s+(\w+)\s+===$/gm)].map((match) => match[1]);
    const catalog = new Set(sampleClues.map((clue) => clue.id));
    const reachedKnots = new Set<string>();
    const visited = new Set<string>();
    const visiting = new Set<string>();
    const lines = new Set<string>();
    let endings = 0;

    function checkClue(id: string) {
      expect(clueList?.ContainsItemWithName(id), `Clue "${id}" must be in LIST clues`).toBe(true);
      expect(catalog.has(id), `Clue "${id}" must be in the catalog`).toBe(true);
    }

    function checkLine(line: InkLine, requireEnglish = true) {
      const translations = tagValues(line.tags, 'en');
      if (requireEnglish) {
        expect(translations.length, `Missing # en: on "${line.text}"`).toBeGreaterThan(0);
      }
      const grants = tagValues(line.tags, 'clue');
      const pickups = line.segments.flatMap((segment) =>
        segment.kind === 'clue' ? [segment.base] : [],
      );
      [...grants, ...pickups].forEach(checkClue);
      return { translations, grants, pickups };
    }

    function collectVariants(inventory: string[], pickups: string[]) {
      return pickups.reduce<string[][]>(
        (sets, id) => sets.flatMap((set) => (set.includes(id) ? [set] : [set, [...set, id]])),
        [inventory],
      );
    }

    function walk(state: string, inventory: string[], depth: number, tried: string[] = []) {
      expect(depth, 'depth cap exceeded before END').toBeLessThan(30);
      const key = JSON.stringify([state, [...inventory].sort(), [...tried].sort()]);
      expect(visiting.has(key), 'reachable cycle without END').toBe(false);
      if (visited.has(key)) return;
      visiting.add(key);

      const clues = new Set(inventory);
      const engine = loadStory(json, {
        present: (id) => {
          checkClue(id);
          return clues.has(id);
        },
        grantClue: (id) => {
          checkClue(id);
          clues.add(id);
        },
      });
      engine.loadState(state);
      const beat = engine.next();
      if (beat.kind === 'end') {
        endings++;
      } else {
        if (beat.chapter) reachedKnots.add(beat.chapter);
        // Ink can yield a choice-only beat with no dialogue.
        const { pickups, translations, grants } = checkLine(beat, Boolean(beat.text));
        for (const entry of translations) lines.add(entry);
        for (const id of grants) clues.add(id);
        const choices = beat.choices.map((choice) => ({ ...choice, ...checkLine(choice) }));
        const inventories = collectVariants(
          [...clues],
          [...pickups, ...choices.flatMap((c) => c.pickups)],
        );
        const checkpoint = engine.saveState();
        for (const collected of inventories) {
          if (!beat.choices.length) walk(checkpoint, collected, depth + 1);
          for (const choice of choices) {
            const afterChoice = [...new Set([...collected, ...choice.grants])];
            const submission = tagValues(choice.tags, 'present').includes(beat.contradiction ?? '');
            if (submission) {
              // One attempt per owned clue keeps the intentionally repeatable retry finite.
              for (const id of collected.filter((entry) => !tried.includes(entry))) {
                engine.loadState(checkpoint);
                expect(engine.presentViaStory(id, choice.index)).toBe(true);
                walk(engine.saveState(), afterChoice, depth + 1, [...tried, id]);
              }
            } else {
              engine.loadState(checkpoint);
              engine.choose(choice.index);
              walk(engine.saveState(), afterChoice, depth + 1);
            }
          }
        }
      }

      visiting.delete(key);
      visited.add(key);
    }

    walk(loadStory(json).saveState(), [], 0);
    expect(endings).toBeGreaterThanOrEqual(3);
    // The resolver knot produces output only on success and routes a retry through its own knot.
    expect(reachedKnots).toEqual(new Set(requiredKnots));
    expect([...lines]).toEqual(
      expect.arrayContaining([
        'There is a spare key beneath the ledger.',
        'The owner saw the ticket and nodded.',
        'The owner tilts their head.',
      ]),
    );
  });
});
