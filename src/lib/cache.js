const DEFAULT_TTL_MS = 60_000; // 60-second safety auto-expiry for fast-changing data
export const HEAVY_CACHE_TTL_MS = 24 * 60 * 60 * 1000; // 24-hour heavy RAM cache for FAQs, Valuation Dropdowns, and Business Contact Info

function getCacheStore() {
  if (!globalThis.__wtcbSharedCache) {
    globalThis.__wtcbSharedCache = {
      entries: new Map(),
      inflight: new Map(),
      stats: {
        hits: 0,
        misses: 0,
        invalidations: 0,
        lastClearedAt: null,
      },
    };
  }
  return globalThis.__wtcbSharedCache;
}

/**
 * Shared in-memory cache across Express routes and Next.js Server Components.
 * Deduplicates concurrent cache-miss queries so shared cPanel MySQL never stampedes.
 */
export async function getOrSetCache(
  tag,
  key,
  fetcherFn,
  ttlMs = DEFAULT_TTL_MS
) {
  const store = getCacheStore();
  const compositeKey = `${tag}:${key}`;
  const now = Date.now();

  const existing = store.entries.get(compositeKey);
  if (existing && existing.expiresAt > now) {
    store.stats.hits += 1;
    return existing.value;
  }

  if (existing) {
    store.entries.delete(compositeKey);
  }

  if (store.inflight.has(compositeKey)) {
    return store.inflight.get(compositeKey);
  }

  store.stats.misses += 1;

  const pendingPromise = (async () => {
    try {
      const freshValue = await fetcherFn();
      store.entries.set(compositeKey, {
        tag,
        value: freshValue,
        createdAt: Date.now(),
        expiresAt: Date.now() + ttlMs,
      });
      return freshValue;
    } finally {
      store.inflight.delete(compositeKey);
    }
  })();

  store.inflight.set(compositeKey, pendingPromise);
  return pendingPromise;
}

/**
 * Immediately clears all RAM entries belonging to a given tag (e.g. 'cars', 'blogs', 'reviews').
 */
export function invalidateCacheTag(tag) {
  const store = getCacheStore();
  let removedCount = 0;

  for (const [compositeKey, entry] of store.entries.entries()) {
    if (entry.tag === tag || compositeKey.startsWith(`${tag}:`)) {
      store.entries.delete(compositeKey);
      removedCount += 1;
    }
  }

  store.stats.invalidations += 1;
  return removedCount;
}

/**
 * Wipes the entire in-memory cache immediately (used by the /admin "Refresh Live Cache" action).
 */
export function clearAllCache() {
  const store = getCacheStore();
  const clearedEntries = store.entries.size;
  store.entries.clear();
  store.inflight.clear();
  store.stats.invalidations += 1;
  store.stats.lastClearedAt = new Date().toISOString();
  return {
    clearedEntries,
    clearedAt: store.stats.lastClearedAt,
  };
}

export function getCacheStats() {
  const store = getCacheStore();
  const now = Date.now();
  const activeTags = new Set();
  let activeEntries = 0;

  for (const [key, entry] of store.entries.entries()) {
    if (entry.expiresAt > now) {
      activeEntries += 1;
      activeTags.add(entry.tag);
    } else {
      store.entries.delete(key);
    }
  }

  return {
    activeEntries,
    tags: Array.from(activeTags),
    hits: store.stats.hits,
    misses: store.stats.misses,
    invalidations: store.stats.invalidations,
    lastClearedAt: store.stats.lastClearedAt,
    ttlSeconds: DEFAULT_TTL_MS / 1000,
  };
}

