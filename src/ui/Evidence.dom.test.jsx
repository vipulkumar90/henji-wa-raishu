// @vitest-environment jsdom
import { cleanup, render, screen, within } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import { afterEach, beforeEach, expect, it, vi } from 'vitest';
import sampleClues from '../../stories/sample.clues.json';
import App from '../App';
import { loadClues } from '../engine/clues';
import { difficulties } from '../engine/difficulty';
import { setLanguage } from '../i18n';
import { Board } from './Board';

beforeEach(async () => {
  localStorage.clear();
  await setLanguage('en');
});
afterEach(cleanup);

const button = (name, scope = screen) => scope.getByRole('button', { name });
const slot = () => within(screen.getByRole('region', { name: 'Slot 1' }));

async function activate(user, target) {
  for (let step = 0; document.activeElement !== target && step < 30; step++) await user.tab();
  expect(document.activeElement).toBe(target);
  await user.keyboard('{Enter}');
}

async function collectTicketAndKey(user) {
  await activate(user, button('New Game', slot()));
  await screen.findByRole('button', { name: '青色切符' });
  await activate(user, button('青色切符'));
  await activate(user, button('もう一度見る'));
  await activate(user, button('Next'));
}

it('links from the keyboard, announces a wrong attempt, and persists successful links and removal', async () => {
  const user = userEvent.setup();
  const view = render(<App />);
  await collectTicketAndKey(user);
  await activate(user, button('受付を調べる'));
  await activate(user, button('受付簿'));
  await activate(user, button('Board'));
  expect(document.activeElement).toBe(screen.getByRole('heading', { name: 'Board' }));
  const board = () => within(screen.getByRole('region', { name: 'Board' }));
  const ticket = button('青色切符', board());
  const key = button('合鍵', board());
  const log = button('受付簿', board());
  const submit = button('Try this link', board());
  expect(submit.disabled).toBe(true);
  expect(board().getByText('No links yet.')).toBeTruthy();

  await activate(user, ticket);
  expect(ticket.getAttribute('aria-pressed')).toBe('true');
  expect(board().getByText('A café stamp and the serial number seven.')).toBeTruthy();
  await activate(user, key);
  expect(key.getAttribute('aria-pressed')).toBe('true');
  expect(board().queryByText('A café stamp and the serial number seven.')).toBeNull();
  await activate(user, submit);
  expect(board().getByRole('status').textContent).toBe('No link this time. You can try again.');
  expect(submit.disabled).toBe(false);
  expect(board().queryByRole('alert')).toBeNull();

  await activate(user, key);
  await activate(user, log);
  await activate(user, submit);
  expect(board().getByRole('status').textContent).toBe('Link added.');
  expect(document.activeElement).toBe(ticket);
  await user.keyboard('{Escape}');
  expect(document.activeElement).toBe(button('Board'));
  view.unmount();

  render(<App />);
  await activate(user, button('Continue', slot()));
  await activate(user, button('Board'));
  await activate(user, board().getByRole('button', { name: /remove link between/i }));
  expect(document.activeElement).toBe(board().getByRole('heading', { name: 'Links' }));
  expect(board().getByRole('status').textContent).toBe('Link removed.');
  expect(JSON.parse(localStorage.getItem('kd-save-1')).app.board).toEqual([]);
});

it('leaves clues with a shared tag unpaired until the player makes a link', async () => {
  const user = userEvent.setup();
  const related = sampleClues
    .filter(({ id }) => id !== '合鍵')
    .map((clue) => ({ ...clue, tags: ['serial-seven'] }));
  const tryLink = vi.fn();
  render(
    <Board
      state={{ owned: related.map(({ id }) => id), links: [] }}
      catalog={new Map(related.map((clue) => [clue.id, clue]))}
      difficulty="guided"
      tryLink={tryLink}
      removeLink={vi.fn()}
    />,
  );
  const region = screen.getByRole('region', { name: 'Board' });
  const board = within(region);
  const ticket = button('青色切符', board);
  const log = button('受付簿', board);
  const submit = button('Try this link', board);

  expect(board.getAllByRole('button')).toEqual([ticket, log, submit]);
  expect(board.getByText('No links yet.')).toBeTruthy();
  expect(region.innerHTML).not.toMatch(/suggest|recommend/i);
  expect(board.queryAllByRole('button', { pressed: true })).toEqual([]);
  expect(submit.disabled).toBe(true);
  await activate(user, ticket);
  expect(board.getAllByRole('button', { pressed: true })).toEqual([ticket]);
  expect(log.getAttribute('aria-pressed')).toBe('false');
  expect(submit.disabled).toBe(true);
  expect(board.getByText('No links yet.')).toBeTruthy();
  expect(board.queryByText(/suggest|recommend|pair/i)).toBeNull();
  expect(region.innerHTML).not.toMatch(/suggest|recommend/i);
  expect(tryLink).not.toHaveBeenCalled();
});

it('reports unknown saved clues and skips their cards and links when continuing', async () => {
  const user = userEvent.setup();
  const view = render(<App />);
  await collectTicketAndKey(user);
  view.unmount();
  const key = 'kd-save-1';
  const save = JSON.parse(localStorage.getItem(key));
  const checkpoint = JSON.parse(save.inkState);
  checkpoint.clues.push('unknown-checkpoint-clue');
  save.inkState = JSON.stringify(checkpoint);
  save.app.clues.push('unknown-inventory-clue');
  save.app.board.push(['青色切符', 'unknown-inventory-clue']);
  localStorage.setItem(key, JSON.stringify(save));

  render(<App />);
  await activate(user, button('Continue', slot()));
  const notice = screen.getByRole('status');
  expect(notice.textContent).toContain('Missing clue: unknown-checkpoint-clue');
  expect(notice.textContent).toContain('Missing clue: unknown-inventory-clue');
  await activate(user, button('Board'));
  const board = within(screen.getByRole('region', { name: 'Board' }));
  expect(board.getAllByRole('button', { pressed: false }).map((card) => card.textContent)).toEqual([
    '青色切符',
    '合鍵',
  ]);
  expect(board.getByText('No links yet.')).toBeTruthy();
  const restored = JSON.parse(localStorage.getItem(key));
  expect(JSON.parse(restored.inkState).clues).not.toContain('unknown-checkpoint-clue');
  expect(restored.app.clues).toEqual(['青色切符', '合鍵']);
});

it('presents owned evidence by keyboard and announces repeatable wrong and right Ink outcomes', async () => {
  const user = userEvent.setup();
  const view = render(<App />);
  await collectTicketAndKey(user);
  await activate(user, button('奥へ進む'));
  const panel = () => within(screen.getByRole('region', { name: 'Present evidence' }));
  const submission = () => button('Present', panel());
  const live = () => document.querySelector('[aria-live="polite"]');
  expect(panel().queryByRole('button', { name: '受付簿' })).toBeNull();
  expect(submission().disabled).toBe(true);
  await activate(user, button('合鍵', panel()));
  await activate(user, submission());
  expect(live().textContent).toContain('店主は首をかしげた。');
  expect(screen.getByText('The owner tilts their head.')).toBeTruthy();
  expect(document.activeElement).toBe(button('青色切符', panel()));
  expect(submission().disabled).toBe(true);
  expect(panel().queryAllByRole('button', { pressed: true })).toEqual([]);
  await activate(user, button('合鍵', panel()));
  await activate(user, submission());
  expect(live().textContent).toContain('店主は首をかしげた。');
  view.unmount();

  render(<App />);
  await activate(user, button('Continue', slot()));
  expect(screen.getByText('The owner tilts their head.')).toBeTruthy();
  await activate(user, button('青色切符', panel()));
  await activate(user, submission());
  expect(live().textContent).toContain('店主は切符を見て、うなずいた。');
  expect(screen.queryByRole('region', { name: 'Present evidence' })).toBeNull();
  expect(document.activeElement).toBe(button('Next'));
  await activate(user, button('Next'));
  expect(screen.getByRole('heading', { name: 'End' })).toBeTruthy();
  expect(button('Board')).toBeTruthy();
});

it.each(difficulties)('keeps clue spans Japanese in %s mode', async (difficulty) => {
  const user = userEvent.setup();
  const { clues } = loadClues(sampleClues);
  const { container } = render(
    <Board
      state={{ owned: ['青色切符'], links: [] }}
      catalog={clues}
      difficulty={difficulty}
      tryLink={vi.fn()}
      removeLink={vi.fn()}
    />,
  );
  await activate(user, button('青色切符'));
  const clueSpan = container.querySelector('.clue-span');
  expect(clueSpan.textContent).toBe('青色切符');
  expect(clueSpan.closest('[lang="ja"]')).toBeTruthy();
  if (difficulty !== 'guided') {
    expect(screen.queryByText('Blue ticket')).toBeNull();
    await activate(user, button(/show .*english/i));
  }
  expect(screen.getByText('Blue ticket').closest('[lang="en"]')).toBeTruthy();
  expect(clueSpan.textContent).toBe('青色切符');
});
