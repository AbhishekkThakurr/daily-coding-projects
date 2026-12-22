"""Hangman Game (Python)

Day 40 of daily coding projects.

Guess the hidden word one letter at a time. You get 6 wrong guesses
before the game is lost. Run with --demo for a fixed, scripted game
(useful for testing), or play interactively in the terminal.
"""

import argparse
import random
import sys

WORDS = [
    "python", "compiler", "database", "network", "algorithm",
    "variable", "function", "keyboard", "semester", "project",
]
MAX_WRONG = 6


def masked_word(word, guessed):
    """Show guessed letters, hide the rest with underscores."""
    return " ".join(ch if ch in guessed else "_" for ch in word)


def play(word, guesses):
    """Play one game. `guesses` is an iterable of letters, or None
    to read guesses interactively from the terminal.
    Returns True if the player wins."""
    guessed = set()
    wrong = []

    def next_guess():
        if guesses is not None:
            return next(guesses, None)
        try:
            return input("Guess a letter: ").strip().lower()
        except EOFError:
            return None

    print(f"Word: {masked_word(word, guessed)}  ({len(word)} letters)")

    while len(wrong) < MAX_WRONG:
        guess = next_guess()
        if guess is None:
            print("No more guesses.")
            return False
        guess = guess.lower()
        if len(guess) != 1 or not guess.isalpha():
            print(f"  '{guess}' is not a single letter, try again.")
            continue
        if guess in guessed or guess in wrong:
            print(f"  '{guess}' was already guessed.")
            continue

        if guess in word:
            guessed.add(guess)
            print(f"  Correct: {masked_word(word, guessed)}")
            if all(ch in guessed for ch in word):
                print(f"You win! The word was '{word}' "
                      f"with {len(wrong)} wrong guess(es).")
                return True
        else:
            wrong.append(guess)
            left = MAX_WRONG - len(wrong)
            print(f"  Wrong: '{guess}' is not in the word. "
                  f"{left} guess(es) left. Wrong so far: "
                  f"{', '.join(wrong)}")

    print(f"You lose! The word was '{word}'.")
    return False


def main(argv=None):
    parser = argparse.ArgumentParser(description="Hangman game")
    parser.add_argument("--word", help="play with this exact word")
    parser.add_argument("--seed", type=int,
                        help="seed for picking a random word")
    parser.add_argument("--demo", action="store_true",
                        help="run a fixed scripted game instead of "
                             "interactive play")
    args = parser.parse_args(argv)

    if args.word:
        word = args.word.lower()
        if not word.isalpha():
            parser.error("--word must contain letters only")
    elif args.demo:
        word = "python"
    else:
        rng = random.Random(args.seed)
        word = rng.choice(WORDS)

    if args.demo:
        # A scripted game: two wrong guesses, then the solution.
        scripted = iter(["e", "p", "y", "a", "t", "h", "o", "n"])
        play(word, scripted)
    else:
        print(f"Hangman: guess the word in {MAX_WRONG} wrong guesses.")
        play(word, None)
    return 0


if __name__ == "__main__":
    sys.exit(main())
