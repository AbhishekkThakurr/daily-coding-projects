# Morse Code Translator

Encodes plain text (letters, digits and common punctuation) into
Morse code, and decodes Morse code back into text.

## Concepts

- Dictionary lookup tables for encoding, and a reversed dictionary
  built with a dict comprehension for decoding
- String methods: `upper()`, `split()`, `join()`, `partition()`
- Raising and catching `ValueError` for unsupported characters and
  unknown Morse codes
- `argparse` command-line interface with an interactive fallback mode

Letters inside a word are separated by a single space, and words are
separated by ` / `.

## How to run

```bash
python3 morse_code_translator.py encode "HELLO WORLD"
python3 morse_code_translator.py decode ".... . .-.. .-.. --- / .-- --- .-. .-.. -.."
python3 morse_code_translator.py   # interactive mode
```

## Sample run

```text
$ python3 morse_code_translator.py encode "HELLO WORLD"
.... . .-.. .-.. --- / .-- --- .-. .-.. -..

$ python3 morse_code_translator.py decode ".... . .-.. .-.. --- / .-- --- .-. .-.. -.."
HELLO WORLD

$ python3 morse_code_translator.py encode "SOS 2026"
... --- ... / ..--- ----- ..--- -....
```
