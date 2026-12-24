# Day 42 — Union-Find (Disjoint Set Union)

## What it does

Implements the Union-Find data structure, which tracks a collection of
disjoint sets and answers "are these two elements in the same set?" almost
instantly. The demo treats 8 computers as elements and each `union()` call
as adding a cable between two of them, then runs connectivity checks and
counts how many separate networks remain.

## Concepts

- `parent[]` array — each element points towards the root of its set
- `find(x)` with **path compression** — while walking up to the root, every
  node on the path is re-pointed directly at the root, so later lookups are
  nearly O(1)
- `union(a, b)` by **rank** — the shorter tree is attached under the taller
  one, keeping the trees shallow
- Returning `false` from `union()` when both elements already share a root
  (the same check Kruskal's algorithm uses to skip cycle-forming edges)
- Input validation with `IllegalArgumentException` /
  `IndexOutOfBoundsException`

## How to run

```bash
javac UnionFind.java
java UnionFind
```

## Sample run

```text
Adding cables between 8 computers:
  union(0, 1) -> sets merged
  union(1, 2) -> sets merged
  union(3, 4) -> sets merged
  union(5, 6) -> sets merged
  union(2, 3) -> sets merged
  union(0, 2) -> already connected, skipped

Connectivity checks:
  connected(0, 4) = true
  connected(0, 5) = false
  connected(5, 6) = true
  connected(6, 7) = false

Separate networks left: 3
Roots: [0, 0, 0, 0, 0, 5, 5, 7]
```

Computers 0–4 end up on one network, 5–6 on another, and 7 stays alone —
3 separate networks in total.
