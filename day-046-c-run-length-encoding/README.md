# Run-Length Encoding (C)

Compresses a string by replacing each run of the same character with
the character followed by its count: `aaabbbcc` becomes `a3b3c2`. A run
of length 1 is written without a count (`abc` stays `abc`). The program
then decodes the compressed form back and checks that the round trip
reproduces the original string exactly, and reports how much space was
saved. Digits in the input are rejected, because a digit in the encoded
form would be ambiguous with a run count.

## Concepts

- Scanning a string run by run with an inner counting loop
- `snprintf` to append a character plus count safely into a fixed buffer
- `strtol` to parse the count back while decoding, `memset` to expand a run
- `ctype.h` (`isdigit`) for input validation, `strcmp` for the round-trip check

## How to run

```bash
gcc -Wall -Wextra -std=c11 -o run_length_encoding run_length_encoding.c
./run_length_encoding              # built-in demo string
./run_length_encoding wwwaaadexxxxxx
```

## Sample run

```text
$ ./run_length_encoding
Original : aaabbbbbbccdddddddde (20 chars)
Encoded  : a3b6c2d8e (9 chars)
Decoded  : aaabbbbbbccdddddddde
Round trip: OK - matches the original
Saved 55.0% of the space.

$ ./run_length_encoding abc
Original : abc (3 chars)
Encoded  : abc (3 chars)
Decoded  : abc
Round trip: OK - matches the original
No space saved - RLE only helps when there are long runs.
```
