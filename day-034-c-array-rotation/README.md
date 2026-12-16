# Array Rotation

Rotates an array to the left by K positions — every element moves K
places towards the start, and the first K elements wrap around to the end.

## Concepts

- Reversal algorithm: reverse the first K elements, reverse the rest,
  then reverse the whole array — O(n) time, O(1) extra space
- Two-pointer in-place reversal with swapping
- Normalising K with `k %= n`, so K larger than the array size (or
  negative, meaning rotate right) still works
- `argc`/`argv` command-line mode with `strtol` validation, plus an
  interactive `scanf` fallback

## How to run

```bash
gcc -Wall -Wextra -std=c11 -o array_rotation array_rotation.c
./array_rotation 2 1 2 3 4 5   # K first, then the elements
./array_rotation               # interactive input
```

## Sample run

```text
$ ./array_rotation 2 1 2 3 4 5
Original array: 1 2 3 4 5
Rotated left by 2: 3 4 5 1 2

$ ./array_rotation 7 10 20 30 40
Original array: 10 20 30 40
Rotated left by 7: 40 10 20 30
```

Rotating `[10 20 30 40]` left by 7 is the same as rotating by
`7 % 4 = 3`, which gives `[40 10 20 30]`.
