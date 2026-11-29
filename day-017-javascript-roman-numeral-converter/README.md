# Roman Numeral Converter (JavaScript)

Converts between integers (1 to 3999) and Roman numerals in **both
directions**, and proves each conversion with a round trip check.

## What it does

- **Integer → Roman:** uses a greedy algorithm over a table that includes
  the subtractive forms (`IV` = 4, `IX` = 9, `XL` = 40, `CM` = 900, ...),
  always taking the largest symbol that fits.
- **Roman → Integer:** first validates the input with a regular expression
  (so invalid forms like `IIII` are rejected), then walks the string right
  to left — a symbol smaller than the one after it is subtracted, otherwise
  added (that is how the `I` in `IV` works).
- Every conversion prints a **round trip check**: the result is converted
  back, so you can see both directions agree.

## Concepts used

- Functions (`toRoman`, `fromRoman`, `report`) and `throw`/`try-catch` for errors
- Greedy algorithm with a value/symbol table
- Regular expressions for input validation (`RegExp.test`)
- Right-to-left string parsing with a lookup object
- `process.argv` to read the value from the command line

## How to run

Integer to Roman:

```bash
node roman-numeral-converter.js 1994
```

Roman to integer:

```bash
node roman-numeral-converter.js MCMXCIV
```

With no arguments it runs built-in examples in both directions:

```bash
node roman-numeral-converter.js
```

## Sample run

```text
$ node roman-numeral-converter.js
1 -> I  (round trip check: I -> 1)
4 -> IV  (round trip check: IV -> 4)
9 -> IX  (round trip check: IX -> 9)
58 -> LVIII  (round trip check: LVIII -> 58)
1994 -> MCMXCIV  (round trip check: MCMXCIV -> 1994)
2026 -> MMXXVI  (round trip check: MMXXVI -> 2026)
3999 -> MMMCMXCIX  (round trip check: MMMCMXCIX -> 3999)

XIV -> 14  (round trip check: 14 -> XIV)
XLII -> 42  (round trip check: 42 -> XLII)
MCMXCIV -> 1994  (round trip check: 1994 -> MCMXCIV)
MMXXVI -> 2026  (round trip check: 2026 -> MMXXVI)
```

Invalid input is rejected with a clear message:

```text
$ node roman-numeral-converter.js IIII
"IIII" is not a valid Roman numeral (1 to 3999).
```
