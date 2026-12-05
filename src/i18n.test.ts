import { afterEach, expect, it, vi } from 'vitest';
import { browserStorage } from './engine/storage';
import i18n, { languageKey, setLanguage } from './i18n';

afterEach(() => vi.unstubAllGlobals());

it('switches the interface language and remembers it for the session when storage rejects writes', async () => {
  const setItem = vi.fn(() => {
    throw new Error('Quota exceeded');
  });
  vi.stubGlobal('window', { localStorage: { setItem } });
  await setLanguage('ja');
  expect(setItem).toHaveBeenCalledExactlyOnceWith(languageKey, 'ja');
  expect(i18n.resolvedLanguage).toBe('ja');
  expect(i18n.t('settings')).toBe('設定');
  expect(browserStorage.getItem(languageKey)).toBe('ja');
});
