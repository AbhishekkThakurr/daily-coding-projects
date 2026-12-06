# Queue Implementation (Day 24 — Java)

A First-In-First-Out (FIFO) queue built on a circular array. The element inserted first is removed first — like people standing in a line. A circular array reuses the slots freed at the front, so no elements ever need to shift.

## Concepts

- FIFO order: `enqueue` adds at the rear, `dequeue` removes from the front
- Circular array: `front` and `rear` indices advance with `(index + 1) % capacity`, wrapping around to reuse freed slots
- A `size` counter distinguishes full from empty (in a circular array, `front == rear` can mean either)
- `peek` reads the front element without removing it
- Overflow/underflow handled by return values (`false` / `null`) instead of crashing

## How to run

```bash
javac QueueImplementation.java
java QueueImplementation            # built-in demo
java QueueImplementation 7 8 9      # enqueue your own values
```

## Sample run

```
=== Queue Implementation (capacity 5) ===
Enqueued: 10
Enqueued: 20
Enqueued: 30
Enqueued: 40
Queue: [10, 20, 30, 40]  <- front is first
Peek (front): 10
Dequeued: 10
Dequeued: 20
Queue: [30, 40]  <- front is first
Enqueued: 50
Enqueued: 60
Queue: [30, 40, 50, 60]  <- front is first
Enqueued 70 (queue now full): true
Queue: [30, 40, 50, 60, 70]  <- front is first
Enqueue 80 into a full queue: false
Draining the queue:
  Dequeued: 30
  Dequeued: 40
  Dequeued: 50
  Dequeued: 60
  Dequeued: 70
Queue: [ ] (empty)
Dequeue from empty queue: null
```

Notice how 50 and 60 reuse the slots that 10 and 20 freed — that wrap-around is the whole point of the circular array.
