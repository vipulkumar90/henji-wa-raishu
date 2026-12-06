// @vitest-environment jsdom
import { cleanup, render, screen, within } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import { afterEach, beforeEach, expect, it } from 'vitest';
import App from './App';
import { setLanguage } from './i18n';

beforeEach(async () => {
  localStorage.clear();
  await setLanguage('en');
});
afterEach(cleanup);

const slot = (number) => within(screen.getByRole('region', { name: `Slot ${number}` }));
const saveKey = 'kd-save-1';

async function startGame(user) {
  await user.click(slot(1).getByRole('button', { name: 'New Game' }));
}

it('starts an empty slot and continues at the saved beat after remounting', async () => {
  const user = userEvent.setup();
  const view = render(<App />);
  expect(slot(1).getByText('Empty')).toBeTruthy();
  await startGame(user);
  expect(screen.queryByRole('group')).toBeNull();
  expect(screen.getByText('A blue ticket lay on the floor of the café.')).toBeTruthy();
  await user.click(screen.getByRole('button', { name: 'もう一度見る' }));
  expect(screen.getByText('There is a spare key beneath the ledger.')).toBeTruthy();
  view.unmount();

  render(<App />);
  await user.click(slot(1).getByRole('button', { name: 'Continue' }));

  expect(screen.getByText('There is a spare key beneath the ledger.')).toBeTruthy();
});

it('preserves the saved beat until Replace Save is confirmed', async () => {
  const user = userEvent.setup();
  render(<App />);
  await startGame(user);
  await user.click(screen.getByRole('button', { name: 'もう一度見る' }));
  await user.click(screen.getByRole('button', { name: 'Back to Menu' }));
  const previous = localStorage.getItem(saveKey);
  const trigger = slot(1).getByRole('button', { name: 'New Game' });

  await user.click(trigger);
  const group = () =>
    within(screen.getByRole('group', { name: 'Replace the save in slot 1 with a new game?' }));
  expect(localStorage.getItem(saveKey)).toBe(previous);
  await user.click(group().getByRole('button', { name: 'Cancel' }));
  expect(document.activeElement).toBe(trigger);
  expect(localStorage.getItem(saveKey)).toBe(previous);

  await user.click(trigger);
  await user.click(group().getByRole('button', { name: 'Replace Save' }));
  expect(screen.getByText('A blue ticket lay on the floor of the café.')).toBeTruthy();
  expect(localStorage.getItem(saveKey)).not.toBe(previous);
});

it('preserves the save until deletion is confirmed and then focuses the menu heading', async () => {
  const user = userEvent.setup();
  render(<App />);
  await startGame(user);
  await user.click(screen.getByRole('button', { name: 'Back to Menu' }));
  const previous = localStorage.getItem(saveKey);

  await user.click(slot(1).getByRole('button', { name: 'Delete' }));
  const confirm = screen.getByRole('group', { name: 'Delete the save in slot 1?' });
  expect(localStorage.getItem(saveKey)).toBe(previous);
  await user.click(within(confirm).getByRole('button', { name: 'Delete' }));

  expect(localStorage.getItem(saveKey)).toBeNull();
  expect(slot(1).getByText('Empty')).toBeTruthy();
  expect(slot(1).queryByRole('button', { name: 'Continue' })).toBeNull();
  expect(document.activeElement).toBe(screen.getByRole('heading', { name: 'Kissaten Detective' }));
});

it.each(['New Game', 'Delete'])('Escape cancels %s and restores trigger focus', async (name) => {
  const user = userEvent.setup();
  render(<App />);
  await startGame(user);
  await user.click(screen.getByRole('button', { name: 'Back to Menu' }));
  const previous = localStorage.getItem(saveKey);
  const trigger = slot(1).getByRole('button', { name });

  await user.click(trigger);
  const confirm = screen.getByRole('group');
  expect(document.activeElement).toBe(within(confirm).getByText(/slot 1/));
  await user.tab();
  expect(confirm.contains(document.activeElement)).toBe(true);
  await user.keyboard('{Escape}');

  expect(screen.queryByRole('group')).toBeNull();
  expect(document.activeElement).toBe(trigger);
  expect(localStorage.getItem(saveKey)).toBe(previous);
});

it('focuses the visible error when Continue cannot load a checkpoint', async () => {
  const user = userEvent.setup();
  const view = render(<App />);
  await startGame(user);
  view.unmount();
  const save = JSON.parse(localStorage.getItem(saveKey));
  localStorage.setItem(saveKey, JSON.stringify({ ...save, inkState: '{' }));

  render(<App />);
  await user.click(slot(1).getByRole('button', { name: 'Continue' }));

  const alert = screen.getByRole('alert');
  expect(alert.textContent).toBe('This save could not be opened.');
  expect(document.activeElement).toBe(alert);
});

it('changes and persists language and difficulty through settings', async () => {
  const user = userEvent.setup();
  const view = render(<App />);
  await user.click(screen.getByRole('button', { name: 'Settings' }));
  await user.selectOptions(screen.getByRole('combobox', { name: 'Language' }), 'ja');
  expect(screen.getByRole('heading', { name: '設定' })).toBeTruthy();
  expect(document.documentElement.lang).toBe('ja');
  await user.selectOptions(screen.getByRole('combobox', { name: '難易度' }), 'immersion');
  view.unmount();

  render(<App />);
  await user.click(screen.getByRole('button', { name: '設定' }));
  expect(screen.getByRole('combobox', { name: '言語' }).value).toBe('ja');
  expect(screen.getByRole('combobox', { name: '難易度' }).value).toBe('immersion');
  expect(localStorage.getItem('kd-lang')).toBe('ja');
  expect(JSON.parse(localStorage.getItem('kd-settings'))).toEqual({ difficulty: 'immersion' });
});
