# Linear Search (C)

Searches an array element by element for a target value and reports **every** index where it occurs, not just the first match. Works on unsorted data, unlike binary search.

## Concepts

- Single-pass array scan — O(n) time, O(1) extra space
- Counting all matches instead of stopping at the first one
- `strtol` with `errno` and end-pointer checks for safe integer parsing
- Two input modes: command-line arguments or interactive `scanf`

## How to run

```bash
gcc -Wall -Wextra -std=c11 -o linear_search linear_search.c
./linear_search <target> <value1> <value2> ...
./linear_search        # interactive input
```

## Sample run

```text
$ ./linear_search 7 3 7 1 7 9 7 2
Array: [3, 7, 1, 7, 9, 7, 2]
Searching for 7:
  found at index 1
  found at index 3
  found at index 5
7 occurs 3 time(s) in the array.

$ ./linear_search 5 3 7 1 9
Array: [3, 7, 1, 9]
Searching for 5:
  5 is not present in the array.
```
