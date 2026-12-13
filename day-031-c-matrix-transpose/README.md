# Matrix Transpose (C)

Reads a matrix (rows, columns, then the elements) and prints it along
with its transpose. The transpose flips rows into columns: the element
at position (i, j) moves to position (j, i), so a 2 x 3 matrix becomes
a 3 x 2 matrix.

## Concepts

- 2D arrays with a fixed maximum size (`int matrix[10][10]`)
- Nested loops for reading and printing row by row
- The transpose rule in one line: `transpose[j][i] = matrix[i][j]`
- `scanf` return-value checks to reject invalid sizes and non-integers
- Passing a 2D array to a helper function for printing

## How to run

```bash
gcc matrix_transpose.c -o matrix_transpose
./matrix_transpose
```

Then type the size and elements, e.g. `2 3` followed by
`1 2 3` and `4 5 6`.

## Sample run

```
$ printf "2 3\n1 2 3\n4 5 6\n" | ./matrix_transpose
Enter rows and columns: Enter 6 elements:

Original matrix (2 x 3):
   1   2   3
   4   5   6

Transpose (3 x 2):
   1   4
   2   5
   3   6
```

Sizes outside 1–10 are rejected:

```
$ printf "0 3\n" | ./matrix_transpose
Enter rows and columns: Invalid size. Rows and columns must be between 1 and 10.
```
