"""Collatz Sequence Explorer.

The Collatz rule: start with a positive integer. If it is even, halve
it; if it is odd, replace it with 3n + 1. Repeat. The famous unproven
Collatz conjecture says every starting number eventually reaches 1.

This program prints the full sequence for a starting number, plus the
number of steps it took and the highest value reached along the way.

Usage:
    python3 collatz_sequence.py 27
    python3 collatz_sequence.py          # asks for a number instead
"""

import argparse
import sys


def collatz_sequence(start):
    """Return the Collatz sequence from start down to 1 (inclusive)."""
    sequence = [start]
    n = start
    while n != 1:
        n = n // 2 if n % 2 == 0 else 3 * n + 1
        sequence.append(n)
    return sequence


def main():
    parser = argparse.ArgumentParser(description="Explore the Collatz sequence.")
    parser.add_argument(
        "start",
        nargs="?",
        type=int,
        help="positive integer to start from (prompted if omitted)",
    )
    args = parser.parse_args()

    start = args.start
    if start is None:
        try:
            start = int(input("Enter a positive integer: "))
        except ValueError:
            print("Invalid input: please enter a whole number.")
            return 1

    if start < 1:
        print("Invalid input: the starting number must be positive.")
        return 1

    sequence = collatz_sequence(start)

    print(f"Starting number: {start}")
    print("Sequence: " + " -> ".join(str(n) for n in sequence))
    print(f"Steps to reach 1: {len(sequence) - 1}")
    print(f"Highest value reached: {max(sequence)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
