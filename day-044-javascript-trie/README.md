# Trie (Prefix Tree) — JavaScript

A trie stores words character by character in a tree, so checking whether a
word exists — or finding every word that starts with a prefix — only takes
time proportional to the word's length, no matter how many words are stored.
This is the data structure behind autocomplete and spell-checkers.

## Concepts

- Classes with private fields (`#root`, `#size`) and private methods
- `Map` for child nodes (character → node)
- `isEndOfWord` flag to tell a complete word apart from a mere prefix
- Depth-first traversal to collect all words under a prefix, sorted
- Input validation with `TypeError`

## How to run

```bash
node trie.js            # built-in demo queries
node trie.js cat do     # your own prefixes to look up
```

## Sample run

```text
$ node trie.js
Inserted 10 words: apple, app, application, apply, banana, band, bandana, cat, cater, dog
"app" -> exact word: true, prefix matches: app, apple, application, apply
"appl" -> exact word: false, prefix matches: apple, application, apply
"ban" -> exact word: false, prefix matches: banana, band, bandana
"xyz" -> exact word: false, prefix matches: (none)
```

Note how `"appl"` is not itself a stored word but still matches three words —
that is exactly the difference between `search()` and `startsWith()`.
