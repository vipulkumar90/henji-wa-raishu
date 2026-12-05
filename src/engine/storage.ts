export type Storage = Pick<globalThis.Storage, 'getItem' | 'setItem' | 'removeItem'>;

export function createSafeStorage(getStorage: () => Storage | undefined) {
  const memory = new Map<string, string>();
  const temporaryKeys = new Set<string>();

  function update(key: string, write: (storage: Storage) => void) {
    if (temporaryKeys.has(key)) return;
    try {
      const storage = getStorage();
      if (storage) {
        write(storage);
        return;
      }
    } catch {
      // Keep the latest value in memory if the browser rejects the write.
    }
    temporaryKeys.add(key);
  }

  return {
    get temporary() {
      return temporaryKeys.size > 0;
    },
    getItem(key: string) {
      if (!temporaryKeys.has(key)) {
        try {
          const storage = getStorage();
          if (storage) {
            const value = storage.getItem(key);
            if (value === null) memory.delete(key);
            else memory.set(key, value);
            return value;
          }
        } catch {
          // Avoid writing over a stored value that we could not read.
          temporaryKeys.add(key);
        }
      }
      return memory.get(key) ?? null;
    },
    setItem(key: string, value: string) {
      memory.set(key, value);
      update(key, (storage) => storage.setItem(key, value));
    },
    removeItem(key: string) {
      memory.delete(key);
      update(key, (storage) => storage.removeItem(key));
    },
  };
}

export type SafeStorage = ReturnType<typeof createSafeStorage>;
export const browserStorage = createSafeStorage(() => globalThis.window?.localStorage);
