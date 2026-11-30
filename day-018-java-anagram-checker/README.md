# Anagram Checker (Java)

Checks whether two strings are **anagrams** — the same letters used
the same number of times, just in a different order
(`listen` / `silent`, `triangle` / `integral`).

## What it does

Counts how often each letter (a–z) appears in the first string into a
26-slot array, then subtracts the letter counts of the second string.
If every slot ends at zero, the two strings are anagrams. The check
ignores case and spaces, so `Dormitory` matches `dirty room`.
A quick length check rejects different-length strings first.

## Concepts

- Frequency counting with an `int[26]` array — `char - 'a'` maps a letter to its slot
- String normalisation — `toLowerCase()` and removing spaces before comparing
- Early exit — different lengths can never be anagrams
- Static helper methods (`isAnagram`, `normalise`, `report`)
- Command-line args (`java AnagramChecker listen silent`), built-in examples with no args, `Scanner` fallback otherwise

## How to run

```bash
javac AnagramChecker.java
java AnagramChecker listen silent
```

Or run without arguments to see the built-in examples:

```bash
java AnagramChecker
```

## Sample run

```text
$ java AnagramChecker
"listen" and "silent" -> anagrams
"triangle" and "integral" -> anagrams
"Dormitory" and "dirty room" -> anagrams
"hello" and "world" -> not anagrams
"java" and "python" -> not anagrams
```
