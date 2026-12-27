import { Howl, Howler } from 'howler';
import { findJapaneseVoice } from '../engine/tts';

// Browsers load voices late; asking once early makes the first Listen work.
globalThis.speechSynthesis?.getVoices();

globalThis.document?.addEventListener('visibilitychange', () => Howler.mute(document.hidden));

const music = ['day', 'night', 'truth', 'warm'];
const loops = ['rain', 'room'];
const loud: Record<string, number> = {
  cup: 1,
  paper: 0.9,
  door: 0.8,
  bell: 0.35,
  message: 0.3,
  tap: 0.35,
  wrong: 0.4,
};

const cache = new Map<string, Howl>();
function sound(id: string) {
  let howl = cache.get(id);
  if (!howl) {
    const looped = music.includes(id) || loops.includes(id);
    howl = new Howl({
      src: [`/audio/${id}.${music.includes(id) ? 'mp3' : 'm4a'}`],
      loop: looped,
    });
    cache.set(id, howl);
  }
  return howl;
}

let volume = { music: 0.5, sfx: 0.8 };
let ducked = 1;
const playing: Record<'music' | 'amb', string | null> = { music: null, amb: null };
const level = (channel: 'music' | 'amb') =>
  (channel === 'music' ? volume.music * 0.6 : volume.sfx * 0.45) * ducked;

function channel(name: 'music' | 'amb', id: string | null) {
  if (playing[name] === id) return;
  const old = playing[name] && sound(playing[name]);
  if (old) {
    old.fade(old.volume(), 0, 900);
    // Decoded music is large, so free it once it is silent.
    cache.delete(playing[name]!);
    setTimeout(() => old.unload(), 1000);
  }
  playing[name] = id;
  if (!id) return;
  const next = sound(id);
  next.play();
  next.fade(0, level(name), 1200);
}

export const audio = {
  setVolume(next: typeof volume) {
    volume = next;
    for (const name of ['music', 'amb'] as const) {
      const id = playing[name];
      if (id) sound(id).volume(level(name));
    }
  },
  scene(next: { music?: string; amb?: string }) {
    const pick = (id?: string) => (id && id !== 'none' ? id : null);
    channel('music', pick(next.music));
    channel('amb', pick(next.amb));
  },
  sfx(id: string) {
    const howl = sound(id);
    howl.volume((loud[id] ?? 0.6) * volume.sfx);
    howl.play();
  },
  /** Ends a sentence that is still being read when the story moves on. */
  hush() {
    globalThis.speechSynthesis?.cancel();
    ducked = 1;
    this.setVolume(volume);
  },
  stop() {
    this.scene({});
    this.hush();
  },
  /** Returns false when the browser has no Japanese voice. */
  speak(text: string, rate = 1) {
    const synthesis = globalThis.speechSynthesis;
    const voice = synthesis && findJapaneseVoice(synthesis);
    if (!voice) return false;
    synthesis.cancel();
    const line = new SpeechSynthesisUtterance(text);
    line.voice = voice;
    line.lang = 'ja-JP';
    line.rate = rate;
    const duck = (value: number) => {
      ducked = value;
      this.setVolume(volume);
    };
    line.onstart = () => duck(0.35);
    line.onend = line.onerror = () => duck(1);
    synthesis.speak(line);
    return true;
  },
};
