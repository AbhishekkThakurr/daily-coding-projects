# Matrix Multiplication (Java)

Multiplies two matrices **A (m×n)** and **B (n×p)** to produce
**C (m×p)**, where each cell `C[i][j]` is the dot product of row `i`
of A with column `j` of B.

## What it does

Runs the classic triple loop (`i`, `j`, `k`) over 2D arrays:
`C[i][j] = Σ A[i][k] × B[k][j]`. Before multiplying it validates that
the inner dimensions match — columns of A must equal rows of B — and
prints a clear error instead of crashing when they do not. With no
arguments it runs three built-in examples (two valid, one rejected);
with two arguments you can pass your own matrices.

## Concepts

- 2D arrays (`int[][]`) and `array.length` / `array[0].length` for dimensions
- Triple nested loop — `i` over rows of A, `j` over columns of B, `k` over the shared dimension
- Dimension validation — multiplication is only defined when `cols(A) == rows(B)`
- Static helper methods (`multiply`, `printMatrix`, `parse`, `run`)
- Command-line args with a small text format — rows separated by `;`, values by spaces

## How to run

```bash
javac MatrixMultiplication.java
java MatrixMultiplication
```

Or with your own matrices:

```bash
java MatrixMultiplication "1 2;3 4" "5 6;7 8"
```

## Sample run

```text
$ java MatrixMultiplication
A (2x3):
     1   2   3
     4   5   6
B (3x2):
     7   8
     9  10
    11  12
A x B (2x2):
    58  64
   139 154

A (2x2):
     2   0
     1   3
B (2x3):
     4   5   6
     7   8   9
A x B (2x3):
     8  10  12
    25  29  33

A (1x2):
     1   2
B (1x2):
     3   4
Cannot multiply: columns of A (2) must equal rows of B (1).
```
