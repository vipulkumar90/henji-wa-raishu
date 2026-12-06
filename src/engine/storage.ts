export type Storage = Pick<globalThis.Storage, 'getItem' | 'setItem' | 'removeItem'>;

const storagePrefix = '\u0000kd-';
const tombstone = `${storagePrefix}deleted`;
const escapedValue = `${storagePrefix}value:`;

function decode(stored: string | null) {
  if (stored === tombstone) return null;
  return stored?.startsWith(escapedValue) ? stored.slice(escapedValue.length) : stored;
}

export function createSafeStorage(
  getStorage: () => Storage | undefined,
  getDeletionStorage?: () => Storage | undefined,
) {
  const memory = new Map<string, string>();
  const temporaryKeys = new Set<string>();
  const unreadableKeys = new Set<string>();

  function update(key: string, write: (storage: Storage) => void) {
    try {
      const storage = getStorage();
      if (storage) {
        write(storage);
        temporaryKeys.delete(key);
        unreadableKeys.delete(key);
        return true;
      }
    } catch {
      // Keep the latest value in memory if the browser rejects the write.
    }
    temporaryKeys.add(key);
    return false;
  }

  function sessionDeletion(key: string, deleted?: boolean) {
    try {
      const storage = getDeletionStorage?.();
      const marker = `${storagePrefix}pending-deletion:${key}`;
      if (deleted === undefined) return storage?.getItem(marker) === tombstone;
      if (deleted) storage?.setItem(marker, tombstone);
      else if (storage?.getItem(marker) === tombstone) storage.setItem(marker, '');
    } catch {
      // The in-memory fallback still applies if session storage is blocked too.
    }
    return false;
  }

  function removeItem(key: string) {
    memory.delete(key);
    const persisted = update(key, (storage) => {
      try {
        storage.removeItem(key);
      } catch {
        storage.setItem(key, tombstone);
      }
    });
    sessionDeletion(key, !persisted);
  }

  return {
    get temporary() {
      return temporaryKeys.size > 0 || unreadableKeys.size > 0;
    },
    getItem(key: string) {
      if ((!temporaryKeys.has(key) || !memory.has(key)) && sessionDeletion(key)) {
        removeItem(key);
        return null;
      }
      if (!temporaryKeys.has(key)) {
        try {
          const storage = getStorage();
          if (storage) {
            const value = decode(storage.getItem(key));
            unreadableKeys.delete(key);
            if (value === null) memory.delete(key);
            else memory.set(key, value);
            return value;
          }
        } catch {
          unreadableKeys.add(key);
        }
      }
      return memory.get(key) ?? null;
    },
    setItem(key: string, value: string) {
      memory.set(key, value);
      const persisted = update(key, (storage) => {
        // Recheck access before replacing a value we could not read.
        if (unreadableKeys.has(key)) storage.getItem(key);
        const stored = value.startsWith(storagePrefix) ? escapedValue + value : value;
        storage.setItem(key, stored);
      });
      if (persisted) sessionDeletion(key, false);
    },
    removeItem,
  };
}

export type SafeStorage = ReturnType<typeof createSafeStorage>;
export const browserStorage = createSafeStorage(
  () => globalThis.window?.localStorage,
  () => globalThis.window?.sessionStorage,
);
