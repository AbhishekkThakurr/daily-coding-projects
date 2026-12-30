# Day 48 — Longest Common Subsequence (Java)

Finds the longest sequence of characters that appears in both strings in
the same order (not necessarily consecutively) — the classic dynamic
programming problem behind diff tools and DNA sequence comparison.

## Concepts

- Dynamic programming table `dp[i][j]` = LCS length of the first `i`
  characters of string 1 and the first `j` characters of string 2
- Recurrence: matching characters extend the diagonal (`dp[i-1][j-1] + 1`),
  otherwise take the better of skipping a character from either string
- Traceback: walking the table backwards from the bottom-right corner to
  reconstruct one actual subsequence, not just its length
- Command-line arguments with a built-in demo when none are given

## How to run

```bash
javac LongestCommonSubsequence.java
java LongestCommonSubsequence                 # built-in demo
java LongestCommonSubsequence ABCBDAB BDCABA # your own pair
```

## Sample run

```text
$ java LongestCommonSubsequence
String 1 : ABCBDAB
String 2 : BDCABA
LCS      : BCBA
Length   : 4

String 1 : AGGTAB
String 2 : GXTXAYB
LCS      : GTAB
Length   : 4

String 1 : hello
String 2 : world
LCS      : l
Length   : 1
```

Time complexity is O(m × n) for strings of length m and n — every cell of
the table is filled exactly once.
