import { renderToStaticMarkup } from 'react-dom/server';
import { expect, it, vi } from 'vitest';
import { loadStory } from '../engine/story';
import sample from '../generated/sample.json';
import '../i18n';
import { Reader } from './Reader';

it('renders a live Japanese line, a clue button, and a combined immersion reveal label', () => {
  const markup = renderToStaticMarkup(
    <Reader
      current={loadStory(sample).next()}
      difficulty="immersion"
      clues={new Set(['青色切符'])}
      addClue={vi.fn()}
      next={vi.fn()}
      back={vi.fn()}
    />,
  );

  expect(markup).toMatch(/<div aria-live="polite" aria-atomic="true"><p><span lang="ja">喫茶店/);
  expect(markup).toContain('<button class="clue-span" type="button" aria-pressed="true">青色切符');
  expect(markup).toContain('aria-expanded="false">Show reading aids and English</button>');
  expect(markup).toContain('<button type="button"><span lang="ja">もう一度見る');
  expect(markup).not.toContain('<ruby>');
  expect(markup).not.toContain('A blue ticket lay');
});
