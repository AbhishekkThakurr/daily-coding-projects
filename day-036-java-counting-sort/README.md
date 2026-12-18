# Counting Sort (Java)

Sorts non-negative integers without comparing pairs: it counts how many times each value appears, then writes the values back in increasing order.

## Concepts
- Frequency/count array sized `max + 1`
- Time complexity O(n + k), space O(k), where k is the maximum value
- Input validation for negative values
- Command-line arguments with a built-in demo array

## How to run
```bash
javac CountingSort.java
java CountingSort
java CountingSort 9 1 5 1 0 7
```

## Sample run
```text
$ java CountingSort
Input : [4, 2, 2, 8, 3, 3, 1]
Sorted: [1, 2, 2, 3, 3, 4, 8]

$ java CountingSort 9 1 5 1 0 7
Input : [9, 1, 5, 1, 0, 7]
Sorted: [0, 1, 1, 5, 7, 9]
```
