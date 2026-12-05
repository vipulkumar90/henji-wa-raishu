import { expect, it } from 'vitest';
import { getJapaneseVoice } from './tts';

function voice(lang: string): SpeechSynthesisVoice {
  return { lang, default: false, localService: true, name: lang, voiceURI: lang };
}

it('waits for the browser to populate Japanese voices', async () => {
  const japanese = voice('ja-JP');
  const voices = [voice('en-US')];
  const synthesis = Object.assign(new EventTarget(), { getVoices: () => voices });
  const pending = getJapaneseVoice(synthesis, 100);
  voices.push(japanese);
  synthesis.dispatchEvent(new Event('voiceschanged'));
  await expect(pending).resolves.toBe(japanese);
});

it('returns null when no ja-JP voice becomes available', async () => {
  const synthesis = Object.assign(new EventTarget(), { getVoices: () => [voice('ja')] });
  await expect(getJapaneseVoice(synthesis, 0)).resolves.toBeNull();
});
