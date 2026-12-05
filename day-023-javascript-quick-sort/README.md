# Quick Sort (JavaScript)

Sorts a list of integers in ascending order using quick sort:
pick a pivot element, partition the array so every element smaller
than the pivot sits on its left and every larger element on its
right, then apply quick sort again to each side. After every
partition step the pivot is already in its final sorted position,
so no merging is needed afterwards (unlike merge sort).

This version uses the Lomuto partition scheme with the last element
as the pivot and sorts the array in place. On average it runs in
O(n log n) time, though it slows to O(n²) on already-sorted input
when the last element is always chosen as the pivot.

You can give the numbers as command-line arguments, or run it with
no arguments and type the numbers when asked.

## Concepts

- Divide and conquer: partition, recurse on each side
- Lomuto partition: one scan, tracking the last smaller element (`i`)
- Recursion with a base case (`low < high`)
- In-place swapping with a temporary variable
- `process.argv` parsing, `readline` for typed input as a fallback

## How to run

```bash
node quick_sort.js 10 7 8 9 1 5
node quick_sort.js            # type the numbers when asked
```

## Sample run

```text
$ node quick_sort.js 10 7 8 9 1 5
Original array: [10, 7, 8, 9, 1, 5]
Sorted array:   [1, 5, 7, 8, 9, 10]
```
