import type { Segment } from './markup';

export function findJapaneseVoice(synthesis: Pick<SpeechSynthesis, 'getVoices'>) {
  return (
    synthesis.getVoices().find((voice) => voice.lang.toLowerCase().replace('_', '-') === 'ja-jp') ??
    null
  );
}

export function speakableText(segments: readonly Segment[]) {
  return segments
    .map((segment) => (segment.kind === 'ruby' ? segment.reading : segment.base))
    .join('');
}

export async function getJapaneseVoice(
  synthesis:
    | Pick<SpeechSynthesis, 'getVoices' | 'addEventListener' | 'removeEventListener'>
    | undefined = globalThis.speechSynthesis,
  timeoutMs = 1500,
): Promise<SpeechSynthesisVoice | null> {
  if (!synthesis) return null;
  const findVoice = () => findJapaneseVoice(synthesis);
  const immediate = findVoice();
  if (immediate) return immediate;

  return new Promise((resolve) => {
    const finish = (voice: SpeechSynthesisVoice | null) => {
      clearTimeout(timeout);
      synthesis.removeEventListener('voiceschanged', onVoices);
      resolve(voice);
    };
    const onVoices = () => {
      const voice = findVoice();
      if (voice) finish(voice);
    };
    const timeout = setTimeout(() => finish(findVoice()), timeoutMs);
    synthesis.addEventListener('voiceschanged', onVoices);
  });
}
