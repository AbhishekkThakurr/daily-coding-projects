# Second Largest Element (C)

Finds the largest and second largest **distinct** values in a list of
integers given on the command line, in a single pass — no sorting
needed. Sorting the whole list just to read off the top two values
costs O(n log n); tracking the top two while scanning once costs O(n).

Duplicates of the largest value do not count as second largest: in
`12 45 7 45 23 9` the answer is 23, not the second 45.

## Concepts

- Single-pass scan keeping two running values: `largest` and `second`
- When a new largest appears, the old largest becomes the second
- `found_largest` / `found_second` flags instead of a sentinel value,
  so even `INT_MIN` works as a real input
- `strtol` with an end-pointer check to reject non-numeric arguments
- `argc`/`argv` command-line input

## How to run

```bash
gcc second_largest.c -o second_largest
./second_largest 12 45 7 45 23 9
```

## Sample run

```
$ ./second_largest 12 45 7 45 23 9
Numbers: 12 45 7 45 23 9
Largest: 45
Second largest: 23
```

When every number is equal there is no distinct second largest:

```
$ ./second_largest -5 -5 -5
Numbers: -5 -5 -5
Largest: -5
Second largest: none (all numbers are equal)
```
