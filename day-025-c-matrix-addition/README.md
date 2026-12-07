# Matrix Addition (C)

Adds two matrices of the same size, element by element: the entry at
row `i`, column `j` of the result is `A[i][j] + B[i][j]`. You type the
size first, then the numbers for matrix A, then the numbers for
matrix B, and the program prints the sum matrix.

Matrix addition only works when both matrices have the same number of
rows and columns — that is why the program asks for one size and uses
it for both. The three nested loops that read A, read B and compute
the sum are the classic way to walk a 2D array row by row.

## Concepts

- 2D arrays `int a[MAX][MAX]` and row-major access with `a[i][j]`
- Nested loops to read, process and print a matrix
- `#define MAX 10` to cap the size and keep the arrays on the stack
- Input validation: size must be between 1 and 10, `scanf` return checked

## How to run

```bash
gcc matrix_addition.c -o matrix_addition
./matrix_addition
```

## Sample run

```
$ ./matrix_addition
Enter rows and columns (max 10 x 10): 2 3
Enter 6 numbers for matrix A:
1 2 3
4 5 6
Enter 6 numbers for matrix B:
7 8 9
10 11 12
Sum of the two matrices:
   8  10  12
  14  16  18
```

An invalid size is rejected instead of crashing:

```
$ ./matrix_addition
Enter rows and columns (max 10 x 10): 0 5
Invalid size. Rows and columns must be between 1 and 10.
```
