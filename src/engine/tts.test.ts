import { expect, it } from 'vitest';
import { findJapaneseVoice } from './tts';

function voice(lang: string): SpeechSynthesisVoice {
  return { lang, default: false, localService: true, name: lang, voiceURI: lang };
}

it('uses a plain Japanese voice when a Japan-specific voice is unavailable', () => {
  const japanese = voice('ja');
  expect(findJapaneseVoice({ getVoices: () => [voice('en-US'), japanese] })).toBe(japanese);
});

it.each(['ja-JP', 'JA_jp'])('prefers a Japan-specific voice tagged %s', (lang) => {
  const japanese = voice(lang);
  expect(findJapaneseVoice({ getVoices: () => [voice('ja'), japanese] })).toBe(japanese);
});

it('returns null when no Japanese voice is available', () => {
  expect(findJapaneseVoice({ getVoices: () => [voice('en-US')] })).toBeNull();
});
