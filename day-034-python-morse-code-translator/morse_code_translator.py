#!/usr/bin/env python3
"""Morse Code Translator.

Encodes plain text (letters, digits and a few punctuation marks)
into Morse code and decodes Morse code back into text.

Conventions:
    - Letters inside a word are separated by a single space.
    - Words are separated by " / " when encoding.
    - When decoding, "/" separates words; extra spaces are ignored.

Usage:
    python3 morse_code_translator.py encode "HELLO WORLD"
    python3 morse_code_translator.py decode ".... . .-.. .-.. --- / .-- --- .-. .-.. -.."
    python3 morse_code_translator.py            (interactive mode)
"""

import argparse
import sys

MORSE = {
    "A": ".-", "B": "-...", "C": "-.-.", "D": "-..", "E": ".",
    "F": "..-.", "G": "--.", "H": "....", "I": "..", "J": ".---",
    "K": "-.-", "L": ".-..", "M": "--", "N": "-.", "O": "---",
    "P": ".--.", "Q": "--.-", "R": ".-.", "S": "...", "T": "-",
    "U": "..-", "V": "...-", "W": ".--", "X": "-..-", "Y": "-.--",
    "Z": "--..",
    "0": "-----", "1": ".----", "2": "..---", "3": "...--",
    "4": "....-", "5": ".....", "6": "-....", "7": "--...",
    "8": "---..", "9": "----.",
    ".": ".-.-.-", ",": "--..--", "?": "..--..", "'": ".----.",
    "!": "-.-.--", "/": "-..-.", "(": "-.--.", ")": "-.--.-",
    "&": ".-...", ":": "---...", ";": "-.-.-.", "=": "-...-",
    "+": ".-.-.", "-": "-....-", "_": "..--.-", '"': ".-..-.",
    "$": "...-..-", "@": ".--.-.",
}

REVERSE = {code: char for char, code in MORSE.items()}


def encode(text: str) -> str:
    """Convert text to Morse code. Raises ValueError on unknown chars."""
    words = text.upper().split()
    if not words:
        raise ValueError("nothing to encode: input is empty")
    encoded_words = []
    for word in words:
        codes = []
        for char in word:
            if char not in MORSE:
                raise ValueError(f"unsupported character: {char!r}")
            codes.append(MORSE[char])
        encoded_words.append(" ".join(codes))
    return " / ".join(encoded_words)


def decode(morse: str) -> str:
    """Convert Morse code back to text. Raises ValueError on bad codes."""
    tokens = morse.strip().split()
    if not tokens:
        raise ValueError("nothing to decode: input is empty")
    chars = []
    for token in tokens:
        if token == "/":
            chars.append(" ")
        elif token in REVERSE:
            chars.append(REVERSE[token])
        else:
            raise ValueError(f"unknown Morse code: {token!r}")
    return "".join(chars).strip()


def interactive() -> int:
    print("Morse Code Translator")
    print("Type 'encode <text>' or 'decode <morse>', or 'quit' to exit.")
    while True:
        try:
            line = input("> ").strip()
        except EOFError:
            print()
            return 0
        if not line:
            continue
        command, _, rest = line.partition(" ")
        command = command.lower()
        if command in ("quit", "exit"):
            return 0
        if command not in ("encode", "decode") or not rest.strip():
            print("Usage: encode <text>  |  decode <morse>  |  quit")
            continue
        try:
            result = encode(rest) if command == "encode" else decode(rest)
        except ValueError as exc:
            print(f"Error: {exc}")
        else:
            print(result)


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description="Encode/decode Morse code.")
    parser.add_argument("mode", nargs="?", choices=["encode", "decode"],
                        help="omit both arguments for interactive mode")
    parser.add_argument("text", nargs="*", help="text or Morse code to convert")
    args = parser.parse_args(argv)

    if args.mode is None:
        return interactive()
    if not args.text:
        parser.error(f"{args.mode} needs some input text")

    payload = " ".join(args.text)
    try:
        result = encode(payload) if args.mode == "encode" else decode(payload)
    except ValueError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 1
    print(result)
    return 0


if __name__ == "__main__":
    sys.exit(main())
