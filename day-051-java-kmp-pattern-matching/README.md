# KMP Pattern Matching

Finds every occurrence of a pattern inside a text using the Knuth-Morris-Pratt (KMP) algorithm, which runs in O(n + m) time instead of the naive O(n × m).

## Concepts

- LPS table — for each position in the pattern, the length of the longest proper prefix that is also a suffix
- On a mismatch, the pattern slides forward using the LPS value, so the text index never moves backwards
- Overlapping matches are reported (pattern `AAA` in `AAAAA` matches at 0, 1 and 2)
- `ArrayList` for collecting match indices, command-line args with a built-in demo fallback

## How to run

```bash
javac KmpPatternMatching.java
java KmpPatternMatching                  # built-in demo
java KmpPatternMatching "hello world hello" "hello"
```

## Sample run

```text
Text    : ABABDABACDABABCABAB
Pattern : ABABCABAB
LPS     : [0, 0, 1, 2, 0, 1, 2, 3, 4]
Found at index: [10]

Overlapping demo: pattern "AAA" in "AAAAA"
Found at index: [0, 1, 2]
```
