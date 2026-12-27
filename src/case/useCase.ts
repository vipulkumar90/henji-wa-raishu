import { useRef, useState } from 'react';
import story1 from '../generated/case1/case1.json';
import story2 from '../generated/case2/case2.json';
import { loadStory, tagValues } from '../engine/story';
import type { Beat } from '../engine/story';
import { browserStorage } from '../engine/storage';
import { audio } from './audio';
import { docs } from './content';
import type { CaseId } from './content';

const stories = { case1: story1, case2: story2 };
const saveKey = (id: CaseId) => `kd-${id}`;
export type Entry = { text: string; by?: string; en?: string; msg?: string; me?: boolean };
export type Scene = {
  bg: string;
  title: string;
  actor: string;
  expression: string;
  music: string;
  amb: string;
};
export type Play = {
  beat: Beat;
  entry: Entry;
  order?: string;
  /** Last request heard, kept on screen while the tray is open. */
  scene: Scene;
  log: Entry[];
  docs: string[];
  proofs: string[];
  ended: boolean;
};
type Save = { version: 1; ink: string; play: Play };

const tag = (tags: string[], name: string) => tagValues(tags, name)[0];

function toEntry(text: string, tags: string[]): Entry {
  const [thread, me] = tag(tags, 'msg')?.split(' ') ?? [];
  const by = tag(tags, 'by')?.split(' ')[0];
  return {
    text,
    by: by === 'narrator' ? undefined : by,
    en: tag(tags, 'en'),
    ...(thread && { msg: thread, me: me === 'me' }),
  };
}

function step(beat: Beat, last: Play | null): Play {
  const scene: Scene = {
    ...(last?.scene ?? { bg: '', title: '', actor: '', expression: '', music: '', amb: '' }),
  };
  for (const name of ['bg', 'title', 'music', 'amb'] as const)
    scene[name] = tag(beat.tags, name) ?? scene[name];
  const by = tag(beat.tags, 'by') ?? '';
  // Sumi is the player, so her lines never replace the person she is talking to.
  const onStage = tag(beat.tags, 'on') ?? (by.startsWith('sumi') ? undefined : by);
  if (onStage)
    [scene.actor, scene.expression] = onStage === 'narrator' ? ['', ''] : onStage.split(' ');
  const entry = toEntry(beat.text, beat.tags);
  const doc = tag(beat.tags, 'doc');
  return {
    beat,
    entry,
    order: tag(beat.tags, 'order'),
    scene,
    log: beat.text ? [...(last?.log ?? []), entry] : (last?.log ?? []),
    docs: doc && !last?.docs.includes(doc) ? [...(last?.docs ?? []), doc] : (last?.docs ?? []),
    proofs: last?.proofs ?? [],
    ended: false,
  };
}

export function readSave(id: CaseId): Save | null {
  try {
    const save = JSON.parse(browserStorage.getItem(saveKey(id)) ?? 'null') as Save | null;
    const play = save?.play;
    const lists = [play?.log, play?.docs, play?.proofs, play?.beat?.tags, play?.beat?.choices];
    return save?.version === 1 &&
      typeof save.ink === 'string' &&
      play?.scene &&
      play.entry &&
      lists.every(Array.isArray)
      ? save
      : null;
  } catch {
    return null;
  }
}

export function useCase(id: CaseId) {
  const [play, setPlay] = useState<Play | null>(null);
  const [saved, setSaved] = useState(() => readSave(id));
  const story = useRef<ReturnType<typeof loadStory> | null>(null);

  function show(next: Play) {
    const save: Save = { version: 1, ink: story.current!.saveState(), play: next };
    browserStorage.setItem(saveKey(id), JSON.stringify(save));
    setSaved(save);
    setPlay(next);
    audio.hush();
    audio.scene(next.scene);
  }

  function advance(from: Play | null, attempt = false) {
    const next = story.current!.next();
    if (next.kind === 'end') {
      if (from) show({ ...from, ended: true });
      return;
    }
    const result = step(next, from);
    const effect = tag(next.tags, 'sfx');
    if (effect) audio.sfx(effect);
    else if (attempt) audio.sfx('wrong');
    show(result);
  }

  return {
    play,
    saved,
    start() {
      story.current = loadStory(stories[id]);
      advance(null);
    },
    resume() {
      if (!saved) return false;
      try {
        story.current = loadStory(stories[id]);
        story.current.loadState(saved.ink);
      } catch {
        story.current = null;
        return false;
      }
      setPlay(saved.play);
      audio.scene(saved.play.scene);
      return true;
    },
    next() {
      if (play && !play.ended && !play.beat.choices.length) advance(play);
    },
    choose(index: number) {
      const choice = play?.beat.choices.find((item) => item.index === index);
      if (!play || !choice) return;
      const entry = toEntry(choice.text, choice.tags);
      story.current!.choose(index);
      advance(entry.msg ? { ...play, log: [...play.log, entry] } : play);
    },
    /** Sends the prepared tray, or the chosen document lines joined by `+`, into the story. */
    submit(variable: 'served' | 'shown', value: string) {
      if (!play) return;
      story.current!.setVariable(variable, value);
      story.current!.choose(play.beat.choices[0].index);
      const before = play.proofs;
      // The story confirms a proof with the thread sound; the last one also names the culprit.
      const next = story.current!.next();
      if (next.kind === 'end') return;
      const effect = tag(next.tags, 'sfx');
      audio.sfx(effect ?? 'wrong');
      const proofs =
        variable === 'shown' && effect === 'thread'
          ? [...new Set([...before, ...value.split('+')])]
          : before;
      show(step(next, { ...play, proofs }));
    },
    leave() {
      audio.stop();
      setPlay(null);
    },
  };
}

export const docOf = (id: string) =>
  Object.values(docs).find((doc) => doc.lines.some(([line]) => line === id));
export const docLine = (id: string) => docOf(id)?.lines.find(([line]) => line === id)?.[1] ?? '';
