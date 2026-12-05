import { expect, it, vi } from 'vitest';
import { createSafeStorage } from './storage';

it('keeps writes and deletions in memory when the storage getter throws', () => {
  const storage = createSafeStorage(() => {
    throw new Error('Storage blocked');
  });
  expect(storage.getItem('slot')).toBeNull();
  storage.setItem('slot', 'checkpoint');
  expect(storage.getItem('slot')).toBe('checkpoint');
  storage.removeItem('slot');
  expect(storage.getItem('slot')).toBeNull();
  expect(storage.temporary).toBe(true);
});

it('keeps a failed write readable and prevents overwriting a value that could not be read', () => {
  const backend = {
    getItem: vi
      .fn()
      .mockReturnValueOnce('previous')
      .mockImplementation(() => {
        throw new Error('Read blocked');
      }),
    setItem: vi.fn(() => {
      throw new Error('Quota exceeded');
    }),
    removeItem: vi.fn(),
  };
  const storage = createSafeStorage(() => backend);
  expect(storage.getItem('known')).toBe('previous');
  storage.setItem('known', 'updated');
  expect(storage.getItem('known')).toBe('updated');
  expect(storage.getItem('unreadable')).toBeNull();
  storage.setItem('unreadable', 'memory only');
  expect(storage.getItem('unreadable')).toBe('memory only');
  expect(backend.setItem).toHaveBeenCalledExactlyOnceWith('known', 'updated');
});
