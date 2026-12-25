# Sudoku Validator (Python)

Checks whether a completed 9x9 Sudoku board is valid: every row, every
column and every 3x3 box must contain the digits 1-9 exactly once.
Instead of a plain True/False, it lists exactly which rows, columns or
boxes are wrong, and reports empty or out-of-range cells separately.

## Concepts

- Sets for "contains 1-9 exactly once" checks (`set(row) == set(range(1, 10))`)
- Nested loops and list comprehensions to extract columns and 3x3 boxes
- Stepping by 3 (`range(0, 9, 3)`) to visit each box's top-left corner
- `argparse` for a `--broken` demo flag, and exit codes (0 valid, 1 invalid)

## How to run

```bash
python3 sudoku_validator.py            # built-in valid board
python3 sudoku_validator.py --broken   # same board with one digit changed
```

## Sample run

```text
$ python3 sudoku_validator.py --broken
3 3 4 | 6 7 8 | 9 1 2
6 7 2 | 1 9 5 | 3 4 8
1 9 8 | 3 4 2 | 5 6 7
------+-------+------
8 5 9 | 7 6 1 | 4 2 3
4 2 6 | 8 5 3 | 7 9 1
7 1 3 | 9 2 4 | 8 5 6
------+-------+------
9 6 1 | 5 3 7 | 2 8 4
2 8 7 | 4 1 9 | 6 3 5
3 4 5 | 2 8 6 | 1 7 9

Invalid board:
 - Row 1 does not contain 1-9 exactly once.
 - Column 1 does not contain 1-9 exactly once.
 - Box starting at (1,1) does not contain 1-9 exactly once.
```
