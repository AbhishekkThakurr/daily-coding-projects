# Day 50 — Interval Merger (JavaScript)

Merges overlapping `[start, end]` intervals into the smallest set of
non-overlapping intervals covering the same range — the classic
calendar / booking-slot cleanup problem.

## Concepts

- Sorting by start (then end) so overlaps always sit next to each other
- Single-pass sweep keeping only the last merged interval
- `Math.max` to stretch an interval, spread + `slice` to avoid mutating input
- Parsing and validating `start-end` input from `process.argv`

## How to run

```bash
node interval_merger.js "1-3,2-6,8-10,15-18"
node interval_merger.js            # built-in demo
```

## Sample run

```text
$ node interval_merger.js
Input : [1, 3], [2, 6], [8, 10], [15, 18], [17, 20], [25, 25]
Merged: [1, 6], [8, 10], [15, 20], [25, 25]

$ node interval_merger.js "5-7,1-3,2-4,10-12"
Input : [5, 7], [1, 3], [2, 4], [10, 12]
Merged: [1, 4], [5, 7], [10, 12]
```
