"""
Sieve of Eratosthenes
---------------------
Finds every prime number up to a limit N using the Sieve of
Eratosthenes, an ancient algorithm (about 2000 years old): start by
assuming every number from 2 to N is prime, then cross out the
multiples of 2, then of 3, then of 5, and so on. Whatever is left
uncrossed is prime.

Concepts: boolean lists, nested loops, math.isqrt, functions,
argparse command-line options, input validation.

Run:   python3 sieve_of_eratosthenes.py --limit 50
       python3 sieve_of_eratosthenes.py --limit 30 --check 29
       python3 sieve_of_eratosthenes.py          (asks for the limit)
"""

import argparse
import math
import sys


def sieve(limit):
    """Return a list of all primes up to and including limit."""
    if limit < 2:
        return []
    is_prime = [True] * (limit + 1)
    is_prime[0] = is_prime[1] = False
    for p in range(2, math.isqrt(limit) + 1):
        if is_prime[p]:
            # Cross out every multiple of p, starting at p * p
            # (smaller multiples were already crossed out).
            for multiple in range(p * p, limit + 1, p):
                is_prime[multiple] = False
    return [n for n in range(2, limit + 1) if is_prime[n]]


def main():
    parser = argparse.ArgumentParser(
        description="List prime numbers with the Sieve of Eratosthenes.")
    parser.add_argument("--limit", type=int, default=None,
                        help="find all primes up to this number")
    parser.add_argument("--check", type=int, default=None,
                        help="also report whether this number is prime")
    args = parser.parse_args()

    limit = args.limit
    if limit is None:
        try:
            limit = int(input("Find primes up to: "))
        except ValueError:
            print("Please enter a whole number.", file=sys.stderr)
            sys.exit(1)

    if limit < 2:
        print("There are no primes below 2.")
        return

    primes = sieve(limit)
    print(f"Primes up to {limit} ({len(primes)} found):")
    print(" ".join(str(p) for p in primes))

    if args.check is not None:
        verdict = "is prime" if args.check in primes else "is not prime"
        print(f"{args.check} {verdict}.")


if __name__ == "__main__":
    main()
