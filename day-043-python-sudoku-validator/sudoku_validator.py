"""Sudoku Validator.

Checks whether a completed 9x9 Sudoku board is valid: every row, every
column and every 3x3 box must contain the digits 1-9 exactly once.
Empty cells (0 or '.') make the board incomplete, which is reported
separately from a rule violation.

Usage:
    python3 sudoku_validator.py            # checks a built-in valid board
    python3 sudoku_validator.py --broken   # checks a board with a duplicate
"""

import argparse
import sys

VALID_BOARD = [
    [5, 3, 4, 6, 7, 8, 9, 1, 2],
    [6, 7, 2, 1, 9, 5, 3, 4, 8],
    [1, 9, 8, 3, 4, 2, 5, 6, 7],
    [8, 5, 9, 7, 6, 1, 4, 2, 3],
    [4, 2, 6, 8, 5, 3, 7, 9, 1],
    [7, 1, 3, 9, 2, 4, 8, 5, 6],
    [9, 6, 1, 5, 3, 7, 2, 8, 4],
    [2, 8, 7, 4, 1, 9, 6, 3, 5],
    [3, 4, 5, 2, 8, 6, 1, 7, 9],
]


def find_problems(board):
    """Return a list of human-readable problems; empty list means valid."""
    problems = []

    if len(board) != 9 or any(len(row) != 9 for row in board):
        return ["Board must be exactly 9x9."]

    for r in range(9):
        for c in range(9):
            value = board[r][c]
            if value in (0, ".", None):
                problems.append(f"Cell ({r + 1},{c + 1}) is empty.")
            elif not isinstance(value, int) or not 1 <= value <= 9:
                problems.append(f"Cell ({r + 1},{c + 1}) has invalid value {value!r}.")
    if problems:
        return problems

    expected = set(range(1, 10))

    for r in range(9):
        if set(board[r]) != expected:
            problems.append(f"Row {r + 1} does not contain 1-9 exactly once.")

    for c in range(9):
        column = [board[r][c] for r in range(9)]
        if set(column) != expected:
            problems.append(f"Column {c + 1} does not contain 1-9 exactly once.")

    for box_r in range(0, 9, 3):
        for box_c in range(0, 9, 3):
            box = [
                board[box_r + dr][box_c + dc]
                for dr in range(3)
                for dc in range(3)
            ]
            if set(box) != expected:
                problems.append(
                    f"Box starting at ({box_r + 1},{box_c + 1}) "
                    "does not contain 1-9 exactly once."
                )

    return problems


def print_board(board):
    for r, row in enumerate(board):
        if r in (3, 6):
            print("------+-------+------")
        cells = []
        for c, value in enumerate(row):
            if c in (3, 6):
                cells.append("|")
            cells.append(str(value))
        print(" ".join(cells))


def main(argv=None):
    parser = argparse.ArgumentParser(description="Validate a completed Sudoku board.")
    parser.add_argument(
        "--broken",
        action="store_true",
        help="check a copy of the board with one digit changed (invalid)",
    )
    args = parser.parse_args(argv)

    board = [row[:] for row in VALID_BOARD]
    if args.broken:
        board[0][0] = 3  # duplicates the 3 already in row 1

    print_board(board)
    problems = find_problems(board)
    if problems:
        print("\nInvalid board:")
        for problem in problems:
            print(f" - {problem}")
        return 1

    print("\nValid Sudoku board: every row, column and 3x3 box holds 1-9.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
