# Spiral Matrix Traversal (C)

Prints a matrix in spiral order: across the top row, down the right
column, back along the bottom row, up the left column, then repeats on
the smaller inner matrix until every element has been printed once.

## Concepts

- 2D arrays and nested loops
- Four boundary variables (`top`, `bottom`, `left`, `right`) that shrink
  after each side is printed
- A printed counter so non-square matrices (and 1x1, 1xN, Nx1 shapes)
  never print an element twice
- Command-line arguments with `argc`/`argv` and input validation

## How to run

```bash
gcc -Wall -Wextra -std=c11 -o spiral_matrix spiral_matrix.c
./spiral_matrix                        # built-in 3x4 demo matrix
./spiral_matrix 2 3 1 2 3 4 5 6        # rows cols, then the values
```

## Sample run

```text
$ ./spiral_matrix
Matrix (3x4):
   1   2   3   4
   5   6   7   8
   9  10  11  12
Spiral order: 1 2 3 4 8 12 11 10 9 5 6 7
```
