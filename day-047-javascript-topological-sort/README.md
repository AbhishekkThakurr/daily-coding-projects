# Topological Sort (JavaScript)

Orders tasks so that every prerequisite comes before the task that needs it,
using Kahn's algorithm on a directed graph. The demo orders college courses
by their prerequisites, then shows that a cyclic graph has no valid order.

## Concepts

- Directed graph with an adjacency list stored in a `Map`
- Indegree of each node (how many prerequisites it still waits on)
- Kahn's algorithm: repeatedly take a node with indegree 0, then reduce its
  neighbours' indegrees
- Cycle detection: if some nodes never reach indegree 0, they lie on a cycle
- Runs in O(V + E) time

## How to run

```bash
node topological-sort.js
```

## Sample run

```text
Course order (prerequisites first):
  Programming Basics -> Data Structures -> Databases -> Algorithms -> Operating Systems -> Compiler Design
Cyclic example:
  No valid order: the graph contains a cycle.
```
