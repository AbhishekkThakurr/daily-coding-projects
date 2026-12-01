# Sieve of Eratosthenes (Python)

Finds every prime number up to a limit N using the Sieve of
Eratosthenes, an algorithm about 2000 years old. Start by assuming
every number from 2 to N is prime, then cross out the multiples of 2,
then of 3, then of 5, and so on. Whatever is left uncrossed is prime.

## Concepts

- A boolean list (`is_prime`) indexed by the number itself
- Nested loops with a step (`range(p * p, limit + 1, p)`) to cross out multiples
- `math.isqrt` — you only need to sieve with primes up to the square root of N
- List comprehensions to collect the surviving primes
- `argparse` for `--limit` and `--check` options, with typed input as a fallback

## How to run

```bash
python3 sieve_of_eratosthenes.py --limit 50
python3 sieve_of_eratosthenes.py --limit 30 --check 29
python3 sieve_of_eratosthenes.py            # asks for the limit
```

## Sample run

```
$ python3 sieve_of_eratosthenes.py --limit 50
Primes up to 50 (15 found):
2 3 5 7 11 13 17 19 23 29 31 37 41 43 47
```

The `--check` option reports on one number:

```
$ python3 sieve_of_eratosthenes.py --limit 30 --check 29
Primes up to 30 (10 found):
2 3 5 7 11 13 17 19 23 29
29 is prime.
```
