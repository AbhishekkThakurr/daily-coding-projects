# Rock Paper Scissors Game (Python)

A Rock Paper Scissors match against the computer. You type `rock`,
`paper` or `scissors` (shortcuts `r`, `p`, `s` also work), the computer
picks at random, and the first to reach the target score wins the
match. Type `q` any time to stop.

The rules live in one small dictionary: `BEATS = {"rock": "scissors",
"scissors": "paper", "paper": "rock"}` — each choice beats exactly
one other choice, so deciding a round is a single dictionary lookup
instead of a chain of `if` statements.

## Concepts

- `random.choice` for the computer's move, with an optional `--seed` for a repeatable game
- Dictionaries as lookup tables (`BEATS`, `SHORTCUTS`)
- A function that returns one of three results: `"win"`, `"lose"`, `"draw"`
- `while True` input loop with validation, `argparse` for `--rounds` and `--seed`
- Score keeping across rounds until someone reaches the target

## How to run

```bash
python3 rock_paper_scissors.py
python3 rock_paper_scissors.py --rounds 2
python3 rock_paper_scissors.py --rounds 2 --seed 7   # repeatable game
```

## Sample run

```
$ python3 rock_paper_scissors.py --rounds 2 --seed 7
Rock Paper Scissors — first to 2 point(s) wins. Type q to quit.

Your move (rock/paper/scissors, or q to quit): rock
You chose rock, computer chose paper.
Paper beats rock — computer wins this round.
Score: You 0 - 1 Computer (first to 2)

Your move (rock/paper/scissors, or q to quit): paper
You chose paper, computer chose rock.
Paper beats rock — you win this round!
Score: You 1 - 1 Computer (first to 2)

Your move (rock/paper/scissors, or q to quit): scissors
You chose scissors, computer chose paper.
Scissors beats paper — you win this round!
Score: You 2 - 1 Computer (first to 2)

You win the match 2-1!
```
