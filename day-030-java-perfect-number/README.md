# Perfect Number Checker (Java)

Checks whether a number is **perfect** — equal to the sum of its proper
divisors (all positive divisors except the number itself). For example,
6 = 1 + 2 + 3 and 28 = 1 + 2 + 4 + 7 + 14. Each number is also classified
as **abundant** (divisor sum greater than the number) or **deficient**
(divisor sum smaller).

## Concepts

- Divisors come in pairs `(i, n / i)`, so the scan only runs up to `sqrt(n)`
- `ArrayList<Long>` to collect divisors, sorted before printing
- `StringBuilder` for building the output line
- Command-line arguments with `Long.parseLong` and `NumberFormatException`
  handling, plus a built-in demo set when no arguments are given

## How to run

```bash
javac PerfectNumberChecker.java
java PerfectNumberChecker            # demo set
java PerfectNumberChecker 10 18 28   # your own numbers
```

## Sample run

```text
$ java PerfectNumberChecker
No numbers given, checking a demo set:
6 -> proper divisors: 1 + 2 + 3 = 6 -> perfect
28 -> proper divisors: 1 + 2 + 4 + 7 + 14 = 28 -> perfect
12 -> proper divisors: 1 + 2 + 3 + 4 + 6 = 16 -> abundant
16 -> proper divisors: 1 + 2 + 4 + 8 = 15 -> deficient
496 -> proper divisors: 1 + 2 + 4 + 8 + 16 + 31 + 62 + 124 + 248 = 496 -> perfect
```
