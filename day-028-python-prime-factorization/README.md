# Prime Factorization (Python)

Breaks a positive integer into its prime factors using trial division
and prints the result in exponent form, for example
`360 = 2^3 x 3^2 x 5`, along with the expanded form.

The key idea: you only need to try divisors up to the square root of
what is left. If a number has a factor larger than its square root,
the matching co-factor is smaller than the square root and would
already have been found. Whatever remains after trial division is
itself prime.

## Concepts

- Trial division: try 2, then odd divisors only
- `math.isqrt` for the shrinking square-root loop bound
- Dictionary of `{prime: exponent}` built with `dict.get`
- Repeated division with `//=` to count each prime's exponent
- `argparse` for the command-line argument, validation for `n <= 0`
  and the special case `n == 1`

## How to run

```bash
python3 prime_factorization.py 360
```

## Sample run

```
$ python3 prime_factorization.py 360
360 = 2^3 x 3^2 x 5
Expanded: 360 = 2 x 2 x 2 x 3 x 3 x 5
```

A prime number reports itself:

```
$ python3 prime_factorization.py 97
97 = 97
97 is a prime number.
```
