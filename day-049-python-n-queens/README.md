# N-Queens Solver (Python)

Places N queens on an N × N chessboard so that no two queens attack each other — no shared row, column, or diagonal.

## What it does

Backtracking, one row at a time: try each column in the current row, place a queen if the square is safe, recurse to the next row, and undo the placement when a row has no safe column. Safety checks are O(1) because three sets track what is already attacked:

- `used_cols` — occupied columns
- `used_diag_down` — `row - col` is constant along a ↘ diagonal
- `used_diag_up` — `row + col` is constant along a ↙ diagonal

It finds **all** solutions, then prints the count plus the first board (or every board with `--all`).

## Concepts

- Backtracking with place / recurse / undo
- Encoding diagonals as `row - col` and `row + col` set keys
- Nested function closing over shared state, `argparse` CLI

## How to run

```bash
python3 n_queens.py          # 8-queens (default)
python3 n_queens.py 4 --all  # 4-queens, print both solutions
```

## Sample run

```text
$ python3 n_queens.py 4 --all
4-Queens: 2 solution(s) found

Solution 1 (columns per row: [1, 3, 0, 2])
. Q . .
. . . Q
Q . . .
. . Q .

Solution 2 (columns per row: [2, 0, 3, 1])
. . Q .
Q . . .
. . . Q
. Q . .
```

The classic 8-queens board has 92 solutions; the solver also confirms the known counts for n = 1, 5, 6, 7 (1, 10, 4, 40).
