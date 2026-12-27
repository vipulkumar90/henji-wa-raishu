// @vitest-environment jsdom
import { act, cleanup, fireEvent, render, screen, within } from '@testing-library/react';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import case1Json from '../generated/case1/case1.json';
import case2Json from '../generated/case2/case2.json';
import wordsJson from '../generated/words.json';
import { loadStory, tagValues } from '../engine/story';
import type { Beat } from '../engine/story';
import { portraitFor } from '../ui/art';
import { caseTexts } from '../../stories/texts.mjs';
import '../i18n';
import { audio } from './audio';
import Root from '../Root';
import Case from './Case';
import { cases, docs, orders, words } from './content';
import type { CaseId } from './content';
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

type Answers = Record<string, string>;
type Key = {
  json: typeof case1Json;
  served: Answers;
  wrongServe: Answers;
  shown: Answers;
  wrongShown: Answers;
};
const keys: Record<CaseId, Key> = {
  case1: {
    json: case1Json,
    served: {
      ito: 'blend,nosugar,side',
      kayo: 'white-full,navy-empty',
      ritsu: 'me-iced,naho-later',
      naho: 'ito,kayo,naho',
      riku: 'blend,nosugar,in',
    },
    wrongServe: {
      ito: 'iced,sugar,in',
      kayo: 'white-empty,navy-full',
      ritsu: 'me-blend,naho-now',
      naho: 'naho,kayo,ito',
      riku: 'iced,sugar,none',
    },
    shown: { 1: 'furikae2', 2: 'furikae3', 3: 'kiroku2', 4: 'shusseki2' },
    wrongShown: { 1: 'todoke1', 2: 'todoke1', 3: 'todoke1', 4: 'todoke1' },
  },
  case2: {
    json: case2Json as unknown as typeof case1Json,
    served: {
      toki: 'blend,sugar-less,milk-more',
      sen: 'sen-water,crew-blend',
      aya: 'seat-back,toast-now,drink-later',
      jin: 'iced,receipt,to-jin',
      asa: 'jin,uta,fusa',
      uta: 'uta-iced,sen-blend',
    },
    wrongServe: {
      toki: 'blend,sugar-more,milk-more',
      sen: 'sen-blend,crew-blend',
      aya: 'seat-back,toast-later,drink-later',
      jin: 'iced,receipt,to-shop',
      asa: 'jin,fusa,uta',
      uta: 'uta-iced,sen-water',
    },
    shown: {
      1: 'shinko2',
      2: 'okite1+handover2',
      3: 'okite2+ayaslip2',
      4: 'ayaslip2+jinslip2',
      5: 'program3',
      6: 'handover1+jinslip1',
    },
    // The bait for each proof: it looks right but does not settle the question.
    wrongShown: {
      1: 'shinko1',
      2: 'okite1+program4',
      3: 'gaku2+okite2',
      4: 'desk1+desk2',
      5: 'program2',
      6: 'ayaslip1+jinslip1',
    },
  },
};
const files = Object.keys(import.meta.glob('/public/**/*.{webp,m4a,mp3}'));
const exists = (path: string) => files.includes(`/public/${path}`);
const tag = (beat: { tags: string[] }, name: string) => tagValues(beat.tags, name)[0];

/** Plays to the end. With `wrong`, each tray and each proof fails once first; `pick` chooses replies. */
function walk(
  { json, served, wrongServe, shown, wrongShown }: Key,
  wrong: boolean,
  pick: (beat: Beat) => number,
) {
  const story = loadStory(json);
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
      ['evidence', 'shown', shown, wrongShown],
    ] as const) {
      const id = tag(choice, name)?.split(' ')[0];
      if (!id) continue;
      const fail = wrong && !failed.has(name + id);
      failed.add(name + id);
      story.setVariable(variable, fail ? bad[id] : good[id]);
    }
    story.choose(choice.tags.length && beat.choices.length === 1 ? choice.index : pick(beat));
  }
  throw new Error('The case never ended');
}

describe.each(Object.keys(cases) as CaseId[])('%s story', (id) => {
  const key = keys[id];
  const runs = [
    walk(key, false, (beat) => beat.choices[0].index),
    walk(key, true, (beat) => beat.choices.at(-1)!.index),
    walk(key, true, (beat) => beat.choices[Math.floor(beat.choices.length / 2)].index),
  ];

  it('reaches the end with right and wrong answers', () => {
    for (const run of runs) expect(tag(run.at(-1)!, 'review')).toBeUndefined();
    expect(runs[1].length).toBeGreaterThan(runs[0].length);
  });

  it('has a word map for every text and rebuilds each text exactly', () => {
    const lines = wordsJson.lines as unknown as Record<string, [string[][], string?][]>;
    const spokenTexts = runs.flat().flatMap((b) => [b.text, ...b.choices.map((c) => c.text)]);
    for (const text of [...caseTexts([id]), ...spokenTexts].filter(Boolean)) {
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
    for (const [id, answer] of Object.entries(key.served)) {
      const order = orders[id];
      const options = order.kind === 'mix' ? order.groups.flatMap((g) => g.options) : order.options;
      for (const part of answer.split(',')) expect(options.map((o) => o.id)).toContain(part);
    }
  });
});

describe('case 2 proofs', () => {
  /** Shows two lines at the first question that asks for `proof`; true when the story moves on. */
  function proves(proof: string, value: string) {
    const { json, served, shown } = keys.case2;
    const story = loadStory(json);
    for (let count = 0; count < 1500; count += 1) {
      const beat = story.next();
      if (beat.kind === 'end') break;
      const choice = beat.choices[0];
      if (!choice) continue;
      const order = tag(choice, 'serve');
      const asked = tag(choice, 'evidence')?.split(' ')[0];
      if (order) story.setVariable('served', served[order]);
      if (asked) story.setVariable('shown', asked === proof ? value : shown[asked]);
      story.choose(choice.index);
      if (asked !== proof) continue;
      const answer = story.next();
      return answer.kind === 'beat' && tag(answer, 'sfx') === 'thread';
    }
    throw new Error(`Proof ${proof} was never asked`);
  }

  it('accepts each pair in either order and rejects the bait', () => {
    const { shown, wrongShown } = keys.case2;
    for (const [proof, value] of Object.entries(shown)) {
      expect(proves(proof, value), value).toBe(true);
      expect(proves(proof, value.split('+').reverse().join('+')), value).toBe(true);
      expect(proves(proof, wrongShown[proof]), wrongShown[proof]).toBe(false);
    }
  });

  it('accepts other pairs that prove the same thing', () => {
    expect(proves('2', 'okite1+handover1')).toBe(true);
    expect(proves('3', 'okite2+handover2')).toBe(true);
    expect(proves('4', 'ayaslip3+jinslip2')).toBe(true);
  });

  it('has line ids that never contain each other, because the story matches them as text', () => {
    const ids = Object.values(docs).flatMap((doc) => doc.lines.map(([line]) => line));
    expect(new Set(ids).size).toBe(ids.length);
    for (const one of ids)
      expect(
        ids.filter((other) => other.includes(one)),
        one,
      ).toEqual([one]);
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

const Case1 = () => <Case id="case1" choose={() => {}} openClassic={() => {}} />;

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
    render(<Case1 />);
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
    render(<Case1 />);
    press('Open the café');
    expect(document.querySelector('.en')).toBeTruthy();
    press('English');
    expect(document.querySelector('.en')).toBeNull();
  });

  it('serves the first order and continues from the same place after a reload', () => {
    const { unmount } = render(<Case1 />);
    press('Open the café');
    nextUntil(() => screen.queryByRole('region', { name: 'Prepare the order' }) !== null);
    const beat = saved().beat;
    act(() => unmount());
    render(<Case1 />);
    press('Continue');
    expect(saved().beat).toEqual(beat);
    const tray = within(screen.getByRole('region', { name: 'Prepare the order' }));
    for (const label of ['ブレンド', '入れない', '別に出す'])
      fireEvent.click(tray.getByRole('button', { name: label }));
    fireEvent.click(tray.getByRole('button', { name: 'Serve' }));
    expect(vi.mocked(audio.sfx)).not.toHaveBeenCalledWith('wrong');
    expect(saved().beat.text).not.toBe(beat.text);
  });

  it('switches cases on the title without mixing their saves', () => {
    render(<Root />);
    fireEvent.click(screen.getByRole('button', { name: '影だけ、売約済み' }));
    press('Open the café');
    expect(localStorage.getItem('kd-case2')).toBeTruthy();
    expect(localStorage.getItem('kd-case1')).toBeNull();
  });

  it('asks for two lines when a proof needs a pair', () => {
    const { json, served, shown } = keys.case2;
    const story = loadStory(json);
    let beat = story.next();
    while (beat.kind === 'beat' && !beat.choices[0]?.tags.includes('evidence: 2 pair')) {
      const choice = beat.choices[0];
      if (choice) {
        const order = tag(choice, 'serve');
        const proof = tag(choice, 'evidence')?.split(' ')[0];
        if (order) story.setVariable('served', served[order]);
        if (proof) story.setVariable('shown', shown[proof]);
        story.choose(choice.index);
      }
      beat = story.next();
    }
    const scene = { bg: 'cafe_day', title: '', actor: '', expression: '', music: '', amb: '' };
    const play = { beat, entry: { text: '' }, scene, log: [], proofs: [], ended: false };
    localStorage.setItem(
      'kd-case2',
      JSON.stringify({
        version: 1,
        ink: story.saveState(),
        play: { ...play, docs: ['okite', 'handover'] },
      }),
    );
    render(<Case id="case2" choose={() => {}} openClassic={() => {}} />);
    press('Continue');
    const show = screen.getByRole<HTMLButtonElement>('button', { name: 'Show both' });
    const pin = (name: RegExp) => screen.getByRole('button', { name });
    fireEvent.click(pin(/引き渡しの記録, line 2/));
    expect(show.disabled).toBe(true);
    fireEvent.click(pin(/一座の決まり, line 1/));
    expect(show.disabled).toBe(false);
    fireEvent.click(show);
    expect(JSON.parse(localStorage.getItem('kd-case2')!).play.proofs).toEqual([
      'handover2',
      'okite1',
    ]);
  });

  it('refuses a save with missing parts instead of crashing', () => {
    render(<Case1 />);
    press('Open the café');
    cleanup();
    const save = JSON.parse(localStorage.getItem('kd-case1')!);
    delete save.play.log;
    localStorage.setItem('kd-case1', JSON.stringify(save));
    render(<Case1 />);
    expect(screen.queryByRole('button', { name: 'Continue' })).toBeNull();
  });

  it('puts Cancel last when restarting, where a double tap lands', () => {
    render(<Case1 />);
    press('Open the café');
    press('Next');
    press('Leave');
    const before = localStorage.getItem('kd-case1');
    press('Start again');
    const buttons = within(screen.getByRole('group', { name: /^Start again/ })).getAllByRole(
      'button',
    );
    fireEvent.click(buttons.at(-1)!);
    expect(localStorage.getItem('kd-case1')).toBe(before);
  });

  it('skips no line on a double tap, and focuses the replies when they appear', () => {
    render(<Case1 />);
    press('Open the café');
    const text = saved().beat.text;
    fireEvent.click(screen.getByRole('button', { name: 'Next' }), { detail: 2 });
    expect(saved().beat.text).toBe(text);
    while (!document.querySelector('.choices')) press('Next');
    expect(document.activeElement).toBe(document.querySelector('.choices'));
  });

  it('ignores a damaged save', () => {
    render(<Case1 />);
    press('Open the café');
    cleanup();
    const save = JSON.parse(localStorage.getItem('kd-case1')!);
    localStorage.setItem('kd-case1', JSON.stringify({ ...save, ink: 'x' }));
    render(<Case1 />);
    press('Continue');
    expect(screen.getByRole('alert')).toBeTruthy();
  });
});
