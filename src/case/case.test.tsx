// @vitest-environment jsdom
import { act, cleanup, fireEvent, render, screen, within } from '@testing-library/react';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import caseJson from '../generated/case1/case1.json';
import wordsJson from '../generated/case1/words.json';
import { loadStory, tagValues } from '../engine/story';
import type { Beat } from '../engine/story';
import { portraitFor } from '../ui/art';
import { caseTexts } from '../../stories/case1/texts.mjs';
import '../i18n';
import { audio } from './audio';
import Case from './Case';
import { docs, orders, words } from './content';
import { answered, choicesFor, dueWords, looked } from './memory';

vi.mock('./audio', () => ({
  audio: {
    setVolume: vi.fn(),
    scene: vi.fn(),
    sfx: vi.fn(),
    stop: vi.fn(),
    hush: vi.fn(),
    speak: vi.fn(() => true),
  },
}));

const served: Record<string, string> = {
  ito: 'blend,nosugar,side',
  kayo: 'white-full,navy-empty',
  ritsu: 'me-iced,naho-later',
  naho: 'ito,kayo,naho',
  riku: 'blend,nosugar,in',
};
const shown: Record<string, string> = {
  1: 'furikae2',
  2: 'furikae3',
  3: 'kiroku2',
  4: 'shusseki2',
};
const wrongServe: Record<string, string> = {
  ito: 'iced,sugar,in',
  kayo: 'white-empty,navy-full',
  ritsu: 'me-blend,naho-now',
  naho: 'naho,kayo,ito',
  riku: 'iced,sugar,none',
};
const files = Object.keys(import.meta.glob('/public/**/*.{webp,m4a,mp3}'));
const exists = (path: string) => files.includes(`/public/${path}`);
const tag = (beat: { tags: string[] }, name: string) => tagValues(beat.tags, name)[0];

/** Plays to the end. With `wrong`, each tray and each proof fails once first; `pick` chooses replies. */
function walk(wrong: boolean, pick: (beat: Beat) => number) {
  const story = loadStory(caseJson);
  const seen: Beat[] = [];
  const failed = new Set<string>();
  for (let count = 0; count < 1500; count += 1) {
    const beat = story.next();
    if (beat.kind === 'end') return seen;
    seen.push(beat);
    if (!beat.choices.length) continue;
    const choice = beat.choices[0];
    for (const [name, variable, good, bad] of [
      ['serve', 'served', served, wrongServe],
      ['evidence', 'shown', shown, null],
    ] as const) {
      const id = tag(choice, name);
      if (!id) continue;
      const fail = wrong && !failed.has(name + id);
      failed.add(name + id);
      story.setVariable(variable, fail ? (bad?.[id] ?? 'todoke1') : good[id]);
    }
    story.choose(choice.tags.length && beat.choices.length === 1 ? choice.index : pick(beat));
  }
  throw new Error('The case never ended');
}

describe('case 1 story', () => {
  const runs = [
    walk(false, (beat) => beat.choices[0].index),
    walk(true, (beat) => beat.choices.at(-1)!.index),
    walk(true, (beat) => beat.choices[Math.floor(beat.choices.length / 2)].index),
  ];

  it('reaches the end with right and wrong answers', () => {
    for (const run of runs) expect(tag(run.at(-1)!, 'review')).toBeUndefined();
    expect(runs[1].length).toBeGreaterThan(runs[0].length);
  });

  it('has a word map for every text and rebuilds each text exactly', () => {
    const lines = wordsJson.lines as unknown as Record<string, [string[][], string?][]>;
    const spokenTexts = runs.flat().flatMap((b) => [b.text, ...b.choices.map((c) => c.text)]);
    for (const text of [...caseTexts(), ...spokenTexts].filter(Boolean)) {
      expect(lines[text], text).toBeDefined();
      expect(lines[text].map(([parts]) => parts.map(([base]) => base).join('')).join('')).toBe(
        text,
      );
    }
  });

  it('uses only art, sounds, orders and documents that exist', () => {
    for (const beat of runs.flat()) {
      const bg = tag(beat, 'bg');
      if (bg) expect(exists(`art/bg/${bg}.webp`), bg).toBe(true);
      for (const name of ['by', 'on']) {
        const [who, look] = tag(beat, name)?.split(' ') ?? [];
        if (who && !['narrator', 'sumi'].includes(who))
          expect(portraitFor(who, look), `${who} ${look}`).toBeTruthy();
      }
      for (const [name, type] of [
        ['sfx', 'm4a'],
        ['amb', 'm4a'],
        ['music', 'mp3'],
      ])
        for (const id of tagValues(beat.tags, name))
          if (id !== 'none') expect(exists(`audio/${id}.${type}`), id).toBe(true);
      const doc = tag(beat, 'doc');
      if (doc) expect(docs[doc]).toBeDefined();
      for (const choice of beat.choices) {
        const order = tag(choice, 'serve');
        if (order) expect(orders[order]).toBeDefined();
      }
    }
  });

  it('can prepare each right order from the tray', () => {
    for (const [id, answer] of Object.entries(served)) {
      const order = orders[id];
      const options = order.kind === 'mix' ? order.groups.flatMap((g) => g.options) : order.options;
      for (const part of answer.split(',')) expect(options.map((o) => o.id)).toContain(part);
    }
  });
});

describe('word memory', () => {
  const id = Object.keys(words).find((key) => words[key].word === '控え')!;
  it('brings a looked-up word back now and a known word back later', () => {
    let memory = looked({}, id, 1000);
    expect(dueWords(memory, 1000)).toEqual([id]);
    memory = answered(memory, id, true, 1000);
    expect(dueWords(memory, 1000 + 3_600_000)).toEqual([]);
    expect(dueWords(memory, 1000 + 86_400_000)).toEqual([id]);
    expect(answered(memory, id, false, 1000)[id].box).toBe(0);
  });
  it('offers four different meanings including the right one', () => {
    for (let seed = 0; seed < 40; seed += 1) {
      const choices = choicesFor(id, seed);
      expect(choices).toContain(id);
      expect(new Set(choices.map((key) => words[key].meaning)).size).toBe(4);
    }
  });
});

describe('case screen', () => {
  beforeEach(() => localStorage.clear());
  afterEach(cleanup);
  const saved = () => JSON.parse(localStorage.getItem('kd-case1')!).play;
  const press = (name: string | RegExp) => fireEvent.click(screen.getByRole('button', { name }));
  const nextUntil = (done: () => boolean) => {
    for (let count = 0; count < 60 && !done(); count += 1) {
      const reply = document.querySelector<HTMLButtonElement>('.choice');
      if (reply) fireEvent.click(reply);
      else press('Next');
    }
    expect(done()).toBe(true);
  };

  it('shows a word note without moving the story, and remembers the word', () => {
    render(<Case openClassic={() => {}} />);
    press('Open the café');
    const before = saved().beat.text;
    const word = document.querySelector<HTMLButtonElement>('.ja .word')!;
    fireEvent.click(word);
    expect(screen.getByRole('complementary', { name: 'Word meaning' })).toBeTruthy();
    expect(saved().beat.text).toBe(before);
    expect(Object.keys(JSON.parse(localStorage.getItem('kd-words')!)).length).toBeLessThanOrEqual(
      1,
    );
  });

  it('hides the English when it is turned off', () => {
    render(<Case openClassic={() => {}} />);
    press('Open the café');
    expect(document.querySelector('.en')).toBeTruthy();
    press('English');
    expect(document.querySelector('.en')).toBeNull();
  });

  it('serves the first order and continues from the same place after a reload', () => {
    const { unmount } = render(<Case openClassic={() => {}} />);
    press('Open the café');
    nextUntil(() => screen.queryByRole('region', { name: 'Prepare the order' }) !== null);
    const beat = saved().beat;
    act(() => unmount());
    render(<Case openClassic={() => {}} />);
    press('Continue');
    expect(saved().beat).toEqual(beat);
    const tray = within(screen.getByRole('region', { name: 'Prepare the order' }));
    for (const label of ['ブレンド', '入れない', '別に出す'])
      fireEvent.click(tray.getByRole('button', { name: label }));
    fireEvent.click(tray.getByRole('button', { name: 'Serve' }));
    expect(vi.mocked(audio.sfx)).not.toHaveBeenCalledWith('wrong');
    expect(saved().beat.text).not.toBe(beat.text);
  });

  it('ignores a damaged save', () => {
    localStorage.setItem('kd-case1', '{"version":1,"ink":"x","play":{"beat":{},"scene":{}}}');
    render(<Case openClassic={() => {}} />);
    press('Continue');
    expect(screen.getByRole('alert')).toBeTruthy();
  });
});
