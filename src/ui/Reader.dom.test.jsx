// @vitest-environment jsdom
import { cleanup, render, screen, waitFor } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import { Profiler } from 'react';
import { afterEach, expect, it, vi } from 'vitest';
import { loadStory } from '../engine/story';
import sample from '../generated/sample.json';
import '../i18n';
import { Reader } from './Reader';

afterEach(cleanup);

it('adds the first beat to an already mounted live region and updates it on the next beat', async () => {
  const user = userEvent.setup();
  const story = loadStory(sample);
  const container = document.body.appendChild(document.createElement('div'));
  const liveRegion = () => container.querySelector('[aria-live="polite"]');
  const commits = [];
  const props = {
    difficulty: 'immersion',
    clues: new Set(['青色切符']),
    addClue: vi.fn(),
    next: vi.fn(),
    back: vi.fn(),
  };
  const view = (current) => (
    <Profiler id="reader" onRender={() => commits.push(liveRegion()?.textContent)}>
      <Reader current={current} {...props} />
    </Profiler>
  );

  const { rerender } = render(view(story.next()), { container });
  const region = liveRegion();
  expect(commits[0]).toBe('');
  await waitFor(() => expect(region.textContent).toContain('青色切符'));
  expect(document.activeElement).toBe(screen.getByRole('button', { name: 'もう一度見る' }));

  const clue = screen.getByRole('button', { name: '青色切符' });
  await user.click(clue);
  expect(props.addClue).toHaveBeenCalledWith('青色切符');
  expect(clue.getAttribute('aria-pressed')).toBe('true');
  expect(document.activeElement).toBe(clue);
  await user.click(screen.getByRole('button', { name: 'Show reading aids and English' }));
  expect(screen.getByText('A blue ticket lay on the floor of the café.')).toBeTruthy();

  story.choose(0);
  rerender(view(story.next()));
  expect(liveRegion()).toBe(region);
  expect(region.textContent).toContain('合鍵');
  expect(document.activeElement).toBe(screen.getByRole('button', { name: 'Next' }));
  expect(screen.queryByText('There is a spare key beneath the ledger.')).toBeNull();
});
