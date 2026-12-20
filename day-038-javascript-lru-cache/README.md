# LRU Cache (JavaScript)

A Least Recently Used cache with fixed capacity. When a new entry would exceed the capacity, the entry that has not been touched for the longest time is evicted. Built on a `Map`, whose iteration order is insertion order: deleting and re-setting a key moves it to the most-recently-used end, so the first key is always the one to evict. Both `get` and `put` are O(1).

## Concepts

- `Map` insertion-order iteration as an ordered key list
- Delete-and-re-set to mark a key as most recently used
- Private class fields (`#capacity`, `#map`) and a `size` getter
- `get` returns `-1` for a missing key; `put` returns the evicted key, or `null`
- Optional capacity from `process.argv`, with validation

## How to run

```bash
node lruCache.js        # demo with capacity 3
node lruCache.js 5      # demo with capacity 5
```

## Sample run

```text
$ node lruCache.js
LRU cache, capacity 3
put a=1  -> keys (LRU to MRU): a
put b=2  -> keys (LRU to MRU): a, b
put c=3  -> keys (LRU to MRU): a, b, c
get a -> 1
keys after get a: b, c, a
put d=4 -> evicted: b
get b -> -1 (already evicted)
final keys (LRU to MRU): c, a, d
size: 3
```
