// LRU Cache — Day 38 (JavaScript)
// Least Recently Used cache built on a Map, whose iteration order is
// insertion order. Deleting and re-setting a key moves it to the
// "most recently used" end, so the first key is always the LRU one.
// get and put are both O(1).
//
// Usage: node lruCache.js [capacity]
//   Runs a small demo. Capacity defaults to 3.

class LRUCache {
  #capacity;
  #map = new Map();

  constructor(capacity) {
    if (!Number.isInteger(capacity) || capacity <= 0) {
      throw new Error("Capacity must be a positive integer");
    }
    this.#capacity = capacity;
  }

  get size() {
    return this.#map.size;
  }

  // Returns the value, or -1 when the key is absent (classic convention).
  get(key) {
    if (!this.#map.has(key)) return -1;
    const value = this.#map.get(key);
    this.#map.delete(key);
    this.#map.set(key, value); // now most recently used
    return value;
  }

  put(key, value) {
    if (this.#map.has(key)) this.#map.delete(key);
    this.#map.set(key, value);
    if (this.#map.size > this.#capacity) {
      const lruKey = this.#map.keys().next().value;
      this.#map.delete(lruKey);
      return lruKey; // tell the caller what was evicted
    }
    return null;
  }

  // Keys from least to most recently used.
  keys() {
    return [...this.#map.keys()];
  }
}

function main() {
  const capacity = process.argv[2] === undefined ? 3 : Number(process.argv[2]);
  const cache = new LRUCache(capacity);

  console.log(`LRU cache, capacity ${capacity}`);
  for (const [key, value] of [["a", 1], ["b", 2], ["c", 3]]) {
    cache.put(key, value);
    console.log(`put ${key}=${value}  -> keys (LRU to MRU): ${cache.keys().join(", ")}`);
  }

  console.log(`get a -> ${cache.get("a")}`);
  console.log(`keys after get a: ${cache.keys().join(", ")}`);

  const evicted = cache.put("d", 4);
  console.log(`put d=4 -> evicted: ${evicted}`);
  console.log(`get b -> ${cache.get("b")} (already evicted)`);
  console.log(`final keys (LRU to MRU): ${cache.keys().join(", ")}`);
  console.log(`size: ${cache.size}`);
}

main();
