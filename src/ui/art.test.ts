import { expect, it } from 'vitest';
import { backgroundIds, portraitFiles, portraitFor } from './art';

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

const inks = import.meta.glob<string>('../../stories/vol*/ch*.ink', {
  query: '?raw',
  import: 'default',
  eager: true,
});

it('ships every background and every # bg tag in every chapter names one', () => {
  const files = Object.keys(import.meta.glob('../../public/art/bg/*.webp')).map((path) =>
    path.replace(/^.*\//, '').replace(/\.webp$/, ''),
  );
  expect([...backgroundIds].sort()).toEqual(files.sort());
  for (const ink of Object.values(inks))
    for (const [, id] of ink.matchAll(/# bg: *(\w+)/g)) expect(backgroundIds).toContain(id);
});
