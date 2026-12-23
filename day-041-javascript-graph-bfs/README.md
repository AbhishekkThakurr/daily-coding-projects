# Graph BFS Traversal (JavaScript)

Breadth-First Search on an undirected graph stored as an adjacency list. BFS explores level by level using a queue, so it also finds the shortest path (fewest edges) from the start vertex to every reachable vertex. An isolated vertex `I` is included in the demo graph to show the unreachable case.

## Concepts

- Adjacency list with a `Map` of arrays, private class field (`#adjacency`)
- Queue with a head-index pointer instead of `shift()` (which is O(n))
- `Set` for visited vertices, marked when enqueued so nothing is queued twice
- `distance` and `parent` maps; shortest path rebuilt by walking parents back
- Optional start/target vertices from `process.argv`, with validation

## How to run

```bash
node graphBfs.js        # BFS from A, shortest path A to H
node graphBfs.js A I    # unreachable target
node graphBfs.js C G    # different start and target
```

## Sample run

```text
$ node graphBfs.js
BFS from A
visit order: A -> B -> C -> D -> E -> F -> G -> H
distances:
  A: 0
  B: 1
  C: 1
  D: 2
  E: 2
  F: 2
  G: 3
  H: 3
shortest path A to H: A -> B -> E -> H (3 edges)
```
