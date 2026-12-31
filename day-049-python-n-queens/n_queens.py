"""N-Queens Solver.

Places N queens on an N x N chessboard so that no two queens attack
each other (same row, column, or diagonal), using backtracking with
column and diagonal occupancy sets for O(1) safety checks.

Usage:
    python3 n_queens.py          # 8-queens, first solution + total count
    python3 n_queens.py 4        # 4-queens
    python3 n_queens.py 6 --all  # also print every solution board
"""

import argparse
import sys


def solve(n: int) -> list[list[int]]:
    """Return all solutions; each is a list of column index per row."""
    solutions: list[list[int]] = []
    placement: list[int] = []
    used_cols: set[int] = set()
    used_diag_down: set[int] = set()  # row - col is constant
    used_diag_up: set[int] = set()    # row + col is constant

    def backtrack(row: int) -> None:
        if row == n:
            solutions.append(list(placement))
            return
        for col in range(n):
            if col in used_cols or (row - col) in used_diag_down or (row + col) in used_diag_up:
                continue
            placement.append(col)
            used_cols.add(col)
            used_diag_down.add(row - col)
            used_diag_up.add(row + col)
            backtrack(row + 1)
            placement.pop()
            used_cols.discard(col)
            used_diag_down.discard(row - col)
            used_diag_up.discard(row + col)

    backtrack(0)
    return solutions


def render_board(solution: list[int]) -> str:
    n = len(solution)
    rows = []
    for row, queen_col in enumerate(solution):
        cells = ["Q" if col == queen_col else "." for col in range(n)]
        rows.append(" ".join(cells))
    return "\n".join(rows)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Solve the N-Queens problem by backtracking.")
    parser.add_argument("n", nargs="?", type=int, default=8, help="board size (default: 8)")
    parser.add_argument("--all", action="store_true", help="print every solution board")
    args = parser.parse_args(argv)

    if args.n < 1:
        parser.error("n must be at least 1")

    solutions = solve(args.n)
    print(f"{args.n}-Queens: {len(solutions)} solution(s) found")
    if not solutions:
        return 0

    if args.all:
        for index, solution in enumerate(solutions, start=1):
            print(f"\nSolution {index} (columns per row: {solution})")
            print(render_board(solution))
    else:
        print(f"\nFirst solution (columns per row: {solutions[0]})")
        print(render_board(solutions[0]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
