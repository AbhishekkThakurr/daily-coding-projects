# Priority Queue (Min-Heap) — JavaScript

A priority queue where the item with the **smallest priority number** comes out first (priority 1 = most urgent), demonstrated with a hospital triage example.

## Concepts

- Binary heap stored in a plain array: children of index `i` at `2i+1` / `2i+2`, parent at `floor((i-1)/2)`
- `enqueue` appends at the end, then **bubbles up** while more urgent than its parent
- `dequeue` removes the root, moves the last item to the top, then **sinks down** past the more urgent child
- Both operations are O(log n); `peek` is O(1)
- Classes, private methods (`#bubbleUp`, `#sinkDown`), destructuring swap, error handling for empty queue

## How to run

```bash
node priorityQueue.js
```

## Sample run

```text
Patients arriving:
  priority 4: Rahul (sprained ankle)
  priority 2: Priya (high fever)
  priority 1: Aman (chest pain)
  priority 5: Sneha (routine checkup)
  priority 3: Karan (fractured arm)

Waiting: 5, next up: Aman (chest pain)

Treatment order (most urgent first):
  1. [priority 1] Aman (chest pain)
  2. [priority 2] Priya (high fever)
  3. [priority 3] Karan (fractured arm)
  4. [priority 4] Rahul (sprained ankle)
  5. [priority 5] Sneha (routine checkup)

Empty queue handled: dequeue from empty priority queue
```
