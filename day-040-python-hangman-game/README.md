# Hangman Game (Python)

Day 40 of my daily coding projects.

Guess the hidden word one letter at a time. You get 6 wrong guesses before the game is lost. Repeated and invalid guesses are rejected without penalty.

## Concepts

- Sets for tracking guessed letters and O(1) membership checks
- Generator expressions with `all()` to test the win condition
- `random.Random(seed)` for reproducible word selection
- `argparse` flags: `--word`, `--seed`, and `--demo` (scripted game)
- Input validation: single alphabetic character, no repeats
- Separating game logic (`play`) from input source, so the same code runs interactively or from a scripted guess iterator

## How to run

```bash
python3 hangman_game.py            # random word, interactive
python3 hangman_game.py --seed 7   # reproducible random word
python3 hangman_game.py --word python
python3 hangman_game.py --demo     # fixed scripted game
```

## Sample run

```
$ python3 hangman_game.py --demo
Word: _ _ _ _ _ _  (6 letters)
  Wrong: 'e' is not in the word. 5 guess(es) left. Wrong so far: e
  Correct: p _ _ _ _ _
  Correct: p y _ _ _ _
  Wrong: 'a' is not in the word. 4 guess(es) left. Wrong so far: e, a
  Correct: p y t _ _ _
  Correct: p y t h _ _
  Correct: p y t h o _
  Correct: p y t h o n
You win! The word was 'python' with 2 wrong guess(es).
```
