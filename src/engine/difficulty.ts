import type { Segment } from './markup';

export const difficulties = ['guided', 'reading', 'immersion'] as const;
export type Difficulty = (typeof difficulties)[number];

export function isDifficulty(value: unknown): value is Difficulty {
  return difficulties.some((difficulty) => difficulty === value);
}

export function visibleLine(
  segments: Segment[],
  _tags: readonly string[],
  difficulty: Difficulty,
): { segments: Segment[]; showRuby: boolean; english: 'always' | 'tap' } {
  return {
    segments,
    showRuby: difficulty !== 'immersion',
    english: difficulty === 'guided' ? 'always' : 'tap',
  };
}
