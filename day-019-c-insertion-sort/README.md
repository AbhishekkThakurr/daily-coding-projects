# Insertion Sort (C)

Sorts a list of integers in ascending order using the insertion sort
algorithm. It builds the sorted part one element at a time: take the
next value (the "key"), slide every larger element one place to the
right, and drop the key into the gap that opens up — the same way most
people sort a hand of playing cards.

You can give the numbers as command-line arguments, or run it with no
arguments and type them when asked.

## Concepts

- Arrays and nested loops (outer loop = next key, inner `while` = shifting)
- The `key` variable and sliding elements right instead of swapping
- Why insertion sort is fast on nearly-sorted data (few shifts needed)
- `argc`/`argv` with `atoi` for command-line input, `scanf` with validation for typed input

## How to run

```bash
gcc insertion_sort.c -o insertion_sort
./insertion_sort 12 11 13 5 6
./insertion_sort            # then type the numbers
```

## Sample run

```
$ ./insertion_sort 12 11 13 5 6
Before sorting: 12 11 13 5 6
After sorting:  5 6 11 12 13
```

Negative numbers work too:

```
$ ./insertion_sort -5 0 -1 42 7
Before sorting: -5 0 -1 42 7
After sorting:  -5 -1 0 7 42
```
