# Array Chunker (JavaScript)

Splits an array into smaller groups ("chunks") of a fixed size — a handy
utility for pagination, batching API calls, or laying items out in rows.

## Concepts

- `Array.prototype.slice` — take a window of elements without changing the original array
- `for` loop with a step (`i += size`) — jump from one chunk to the next
- Input validation — `Array.isArray`, `Number.isInteger`, and clear errors
- `process.argv` — read the chunk size and items from the command line
- `Number()` conversion — keep numeric items as numbers in the output

## How to run

```bash
node arrayChunker.js                 # demo list, chunk size 3
node arrayChunker.js 2 1 2 3 4 5      # chunk size 2, items 1 to 5
node arrayChunker.js 4 a b c d e f g  # chunk size 4, word items
```

## Sample run

```text
$ node arrayChunker.js
Original (7 items): [apple, banana, cherry, date, elderberry, fig, grape]
Chunk size: 3
Chunks (3):
  [1] [apple, banana, cherry]
  [2] [date, elderberry, fig]
  [3] [grape]

$ node arrayChunker.js 2 1 2 3 4 5
Original (5 items): [1, 2, 3, 4, 5]
Chunk size: 2
Chunks (3):
  [1] [1, 2]
  [2] [3, 4]
  [3] [5]
```

Note how the last chunk is smaller when the items do not divide evenly —
`slice` simply stops at the end of the array. A chunk size of 0 or a
non-number prints an error instead of crashing:

```text
$ node arrayChunker.js 0 a b
Error: Chunk size must be a positive whole number.
```
