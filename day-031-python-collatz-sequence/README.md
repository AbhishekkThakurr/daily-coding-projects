# Collatz Sequence Explorer (Python)

Applies the Collatz rule to a starting number: if it is even, halve it;
if it is odd, replace it with 3n + 1. Repeat until reaching 1. The
famous unproven Collatz conjecture says every positive starting number
eventually reaches 1 — nobody has proved it yet, and nobody has found
a counterexample either.

The program prints the full sequence, how many steps it took, and the
highest value reached on the way.

## Concepts

- `while` loop with a stopping condition (`n != 1`)
- Conditional expression: `n // 2 if n % 2 == 0 else 3 * n + 1`
- Building a list of results and using `len()` / `max()` on it
- `argparse` with an optional positional argument and a prompt fallback
- Input validation for non-positive numbers

## How to run

```bash
python3 collatz_sequence.py 27
python3 collatz_sequence.py        # asks for a number instead
```

## Sample run

```
$ python3 collatz_sequence.py 6
Starting number: 6
Sequence: 6 -> 3 -> 10 -> 5 -> 16 -> 8 -> 4 -> 2 -> 1
Steps to reach 1: 8
Highest value reached: 16
```

Small numbers can still wander far: starting from 27 takes 111 steps
and climbs as high as 9232 before finally coming down to 1.
