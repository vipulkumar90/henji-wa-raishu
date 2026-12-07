import { expect, it } from 'vitest';
import { portraitFiles, portraitFor } from './art';

it('lists exactly the portraits shipped in public/art/chars', () => {
  const files = Object.keys(import.meta.glob('../../public/art/chars/*.webp')).map((path) =>
    path.replace(/^.*\//, '').replace(/\.webp$/, ''),
  );
  expect([...portraitFiles].sort()).toEqual(files.sort());
});

it('falls back from a missing expression to neutral, and to nothing for unknown speakers', () => {
  expect(portraitFor('naho', 'angry')).toBe('naho_neutral');
  expect(portraitFor('riku', 'surprised')).toBe('riku_surprised');
  expect(portraitFor('narrator', 'neutral')).toBeNull();
  expect(portraitFor(undefined, undefined)).toBeNull();
});
