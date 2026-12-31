# Heap Sort (C)

Sorts integers in ascending order using a max-heap built inside the array itself — no extra array needed.

## What it does

1. **Build the max-heap** — starting from the last parent node (`n/2 - 1`) down to the root, `heapify` pushes each element down until every parent is greater than or equal to its children. The largest element ends up at index 0.
2. **Extract the maximum** — swap the root with the last element of the heap (its final sorted position), shrink the heap by one, and `heapify` the new root down. Repeat until one element remains.

## Concepts

- Binary heap stored in an array: children of index `i` are at `2i + 1` and `2i + 2`
- Recursive `heapify` (sift-down) to restore the heap property
- In-place sorting — O(n log n) time, O(1) extra space (plus recursion stack)
- `strtol` validation for command-line integers, `malloc`/`free` for the input array

## How to run

```bash
gcc -Wall -Wextra -std=c11 -o heap_sort heap_sort.c
./heap_sort                 # built-in demo array
./heap_sort 42 -3 17 17 0 99
```

## Sample run

```text
$ ./heap_sort
Before: 12 5 8 3 19 1 7 5
After:  1 3 5 5 7 8 12 19

$ ./heap_sort 42 -3 17 17 0 99
Before: 42 -3 17 17 0 99
After:  -3 0 17 17 42 99
```
