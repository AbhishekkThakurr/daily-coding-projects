"""Prime Factorization (Python)

Breaks a positive integer into its prime factors using trial division,
and prints the result in exponent form, e.g. 360 = 2^3 x 3^2 x 5.

Usage: python3 prime_factorization.py 360
"""

import argparse
import math
import sys


def prime_factors(n):
    """Return a dict {prime: exponent} for n >= 2."""
    factors = {}
    remaining = n

    # Try 2 first, then odd divisors only. The loop bound shrinks as
    # factors are divided out, because remaining gets smaller.
    divisor = 2
    while divisor <= math.isqrt(remaining):
        while remaining % divisor == 0:
            factors[divisor] = factors.get(divisor, 0) + 1
            remaining //= divisor
        divisor += 1 if divisor == 2 else 2

    if remaining > 1:
        # Whatever is left has no divisor up to its square root,
        # so it must itself be prime.
        factors[remaining] = factors.get(remaining, 0) + 1

    return factors


def format_factors(factors):
    parts = []
    for prime in sorted(factors):
        exponent = factors[prime]
        parts.append(str(prime) if exponent == 1 else f"{prime}^{exponent}")
    return " x ".join(parts)


def main():
    parser = argparse.ArgumentParser(description="Find the prime factorization of a number.")
    parser.add_argument("number", type=int, help="positive integer to factorize")
    args = parser.parse_args()

    n = args.number
    if n <= 0:
        print("Please enter a positive integer (1 or greater).")
        return 1
    if n == 1:
        print("1 has no prime factors (it is neither prime nor composite).")
        return 0

    factors = prime_factors(n)
    print(f"{n} = {format_factors(factors)}")

    if len(factors) == 1 and n in factors:
        print(f"{n} is a prime number.")
    else:
        expanded = []
        for prime in sorted(factors):
            expanded.extend([str(prime)] * factors[prime])
        print(f"Expanded: {n} = {' x '.join(expanded)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
