import { Story } from 'inkjs';
import { Compiler } from 'inkjs/compiler/Compiler';
import { describe, expect, it } from 'vitest';
import source from '../../stories/sample.ink?raw';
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

  it('compiles cleanly and safely binds both externals without inventory callbacks', () => {
    const engine = loadStory(compile());
    const start = engine.next();
    expect(start.kind === 'beat' && start.choices[0]?.tags).toContain('en: Look again');
    engine.choose(0);
    expect(engine.next()).toMatchObject({
      tags: ['clue: 合鍵', 'en: There is a spare key beneath the ledger.'],
    });
    expect(engine.next()).toMatchObject({ choices: [{ index: 0 }] });
    engine.choose(0);
    expect(engine.next()).toMatchObject({ chapter: 'contradiction' });
    engine.choose(0);
    expect(engine.next()).toMatchObject({ tags: ['en: You have no ticket to show.'] });
    expect(engine.next()).toEqual({ kind: 'end' });
  });

  it('explores every choice and clue pickup, reaches every knot, and ends every branch', () => {
    const json = compile();
    const clueList = new Story(json).listDefinitions?.lists.find((list) => list.name === 'clues');
    expect(clueList, 'LIST clues must be declared').toBeDefined();
    const requiredKnots = [...source.matchAll(/^===\s+(\w+)\s+===$/gm)].map((match) => match[1]);
    const reachedKnots = new Set<string>();
    const visited = new Set<string>();
    const visiting = new Set<string>();
    const lines = new Set<string>();
    let endings = 0;

    function checkClue(id: string) {
      expect(clueList?.ContainsItemWithName(id), `Clue "${id}" must be in LIST clues`).toBe(true);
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

    function walk(state: string, inventory: string[], depth: number) {
      expect(depth, 'depth cap exceeded before END').toBeLessThan(30);
      const key = JSON.stringify([state, [...inventory].sort()]);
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
            engine.loadState(checkpoint);
            engine.choose(choice.index);
            walk(engine.saveState(), [...new Set([...collected, ...choice.grants])], depth + 1);
          }
        }
      }

      visiting.delete(key);
      visited.add(key);
    }

    walk(loadStory(json).saveState(), [], 0);
    expect(endings).toBeGreaterThanOrEqual(3);
    expect(reachedKnots).toEqual(new Set(requiredKnots));
    expect([...lines]).toEqual(
      expect.arrayContaining([
        'There is a spare key beneath the ledger.',
        'The owner saw the ticket and nodded.',
        'You have no ticket to show.',
      ]),
    );
  });
});
