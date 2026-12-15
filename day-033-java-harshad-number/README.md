# Harshad Number Checker (Java)

Checks whether a number is a **Harshad number** (also called a Niven
number) — a positive integer that is divisible by the sum of its own
digits. For example, 18 has digit sum 1 + 8 = 9 and 18 / 9 = 2, so 18
is Harshad; 19 has digit sum 10 and 19 % 10 = 9, so it is not.

## Concepts

- Digit extraction with `% 10` (last digit) and `/ 10` (drop last digit)
  inside a `while` loop
- Separate small methods: `digitSum()`, `isHarshad()` and `check()`
- Guard cases: non-positive numbers and invalid (non-numeric) input
- Command-line arguments with `Long.parseLong` and
  `NumberFormatException` handling, plus a built-in demo set when no
  arguments are given

## How to run

```bash
javac HarshadNumberChecker.java
java HarshadNumberChecker            # demo set
java HarshadNumberChecker 10 11 12   # your own numbers
```

## Sample run

```text
$ java HarshadNumberChecker
No numbers given, checking a demo set:
18 -> digit sum 9, 18 / 9 = 2 -> Harshad
19 -> digit sum 10, 19 % 10 = 9 -> not Harshad
21 -> digit sum 3, 21 / 3 = 7 -> Harshad
100 -> digit sum 1, 100 / 1 = 100 -> Harshad
1729 -> digit sum 19, 1729 / 19 = 91 -> Harshad
```
