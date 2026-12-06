import type { Segment } from './markup';

export function findJapaneseVoice(synthesis: Pick<SpeechSynthesis, 'getVoices'>) {
  const voices = synthesis.getVoices();
  const language = (voice: SpeechSynthesisVoice) => voice.lang.toLowerCase().replace('_', '-');
  return (
    voices.find((voice) => language(voice) === 'ja-jp') ??
    voices.find((voice) => language(voice) === 'ja' || language(voice).startsWith('ja-')) ??
    null
  );
}

export function speakableText(segments: readonly Segment[]) {
  return segments
    .map((segment) => (segment.kind === 'ruby' ? segment.reading : segment.base))
    .join('');
}
