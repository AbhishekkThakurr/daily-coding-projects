# Binary to Decimal Converter (Day 27 — Java)

Converts a binary number to its decimal value using positional weights. Each bit is worth 2 raised to its position from the right: the rightmost bit is worth 1 (2^0), the next 2 (2^1), then 4, 8, 16, and so on. Adding up the weights of every `1` bit gives the decimal value. This is the reverse of the Day 15 decimal-to-binary converter.

## Concepts

- Positional weights: a `weight` variable starts at 1 and doubles each step left, avoiding `Math.pow`
- Scanning a string right to left with `charAt` and a descending index
- Input validation: any character other than `0` or `1` throws `IllegalArgumentException`, caught and reported instead of crashing
- Cross-checking the manual result against `Long.parseLong(binary, 2)`
- Command-line arguments with a built-in demo fallback

## How to run

```bash
javac BinaryToDecimal.java
java BinaryToDecimal            # built-in demo
java BinaryToDecimal 1011       # convert your own binary number
```

## Sample run

```
=== Binary to Decimal Converter ===
0            -> 0  (Long.parseLong check: 0)
1            -> 1  (Long.parseLong check: 1)
1010         -> 10  (Long.parseLong check: 10)
1111         -> 15  (Long.parseLong check: 15)
100000       -> 32  (Long.parseLong check: 32)
101101       -> 45  (Long.parseLong check: 45)
10201        -> Error: Invalid binary digit '2' in "10201". Only 0 and 1 are allowed.
```

For `101101`: the 1 bits sit at weights 32, 8, 4 and 1, and 32 + 8 + 4 + 1 = 45.
