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

function memoryBackend() {
  const values = new Map<string, string>();
  return {
    getItem: vi.fn((key: string) => values.get(key) ?? null),
    setItem: vi.fn((key: string, value: string) => values.set(key, value)),
    removeItem: vi.fn((key: string) => values.delete(key)),
  };
}

it('retries a read after access recovers', () => {
  const backend = memoryBackend();
  backend.setItem('slot', 'checkpoint');
  backend.getItem.mockImplementationOnce(() => {
    throw new Error('Read blocked');
  });
  const storage = createSafeStorage(() => backend);
  expect(storage.getItem('slot')).toBeNull();
  expect(storage.temporary).toBe(true);
  expect(storage.getItem('slot')).toBe('checkpoint');
  expect(storage.temporary).toBe(false);
});

it('retries a failed write and clears temporary mode on success', () => {
  const backend = memoryBackend();
  backend.setItem.mockImplementationOnce(() => {
    throw new Error('Quota exceeded');
  });
  const storage = createSafeStorage(() => backend);
  storage.setItem('slot', 'temporary');
  expect(storage.getItem('slot')).toBe('temporary');
  expect(storage.temporary).toBe(true);
  storage.setItem('slot', 'durable');
  expect(storage.temporary).toBe(false);
  expect(createSafeStorage(() => backend).getItem('slot')).toBe('durable');
});

it('removes the durable save even when the latest write was temporary', () => {
  const backend = memoryBackend();
  const storage = createSafeStorage(() => backend);
  storage.setItem('slot', 'previous');
  backend.setItem.mockImplementationOnce(() => {
    throw new Error('Quota exceeded');
  });
  storage.setItem('slot', 'temporary');

  storage.removeItem('slot');

  expect(backend.getItem('slot')).toBeNull();
  expect(storage.getItem('slot')).toBeNull();
  expect(storage.temporary).toBe(false);
});

it('persists a deletion when removeItem fails and permits replacing the tombstone', () => {
  const backend = memoryBackend();
  const storage = createSafeStorage(() => backend);
  storage.setItem('slot', 'checkpoint');
  backend.removeItem.mockImplementation(() => {
    throw new Error('Removal blocked');
  });

  storage.removeItem('slot');

  const reloaded = createSafeStorage(() => backend);
  expect(storage.getItem('slot')).toBeNull();
  expect(reloaded.getItem('slot')).toBeNull();
  expect(storage.temporary).toBe(false);
  reloaded.setItem('slot', 'new checkpoint');
  expect(createSafeStorage(() => backend).getItem('slot')).toBe('new checkpoint');
});

it('keeps a deletion across a reload while local storage is read-only', () => {
  const backend = memoryBackend();
  const session = memoryBackend();
  let readOnly = false;
  const local = {
    getItem: backend.getItem,
    setItem(key: string, value: string) {
      if (readOnly) throw new Error('Write blocked');
      backend.setItem(key, value);
    },
    removeItem(key: string) {
      if (readOnly) throw new Error('Removal blocked');
      backend.removeItem(key);
    },
  };
  const open = () =>
    createSafeStorage(
      () => local,
      () => session,
    );
  const storage = open();
  storage.setItem('slot', 'checkpoint');
  readOnly = true;

  storage.removeItem('slot');
  expect(storage.getItem('slot')).toBeNull();
  expect(backend.getItem('slot')).toBe('checkpoint');
  expect(open().getItem('slot')).toBeNull();

  readOnly = false;
  expect(storage.getItem('slot')).toBeNull();
  expect(backend.getItem('slot')).toBeNull();
  expect(storage.temporary).toBe(false);
  expect(open().getItem('slot')).toBeNull();
});
