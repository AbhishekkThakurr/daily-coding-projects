"""Rock Paper Scissors game against the computer.

Play rounds with "rock", "paper" or "scissors" (or just "r", "p", "s").
The computer picks at random. First to the target score wins the match,
or play a single round with --rounds 1.
"""

import argparse
import random

CHOICES = ("rock", "paper", "scissors")
SHORTCUTS = {"r": "rock", "p": "paper", "s": "scissors"}
# What each choice beats: rock beats scissors, scissors beats paper,
# paper beats rock.
BEATS = {"rock": "scissors", "scissors": "paper", "paper": "rock"}


def decide_winner(player, computer):
    """Return "win", "lose" or "draw" for the player's choice."""
    if player == computer:
        return "draw"
    return "win" if BEATS[player] == computer else "lose"


def play_round(player_score, computer_score, target):
    """Play one round. Returns the updated (player_score, computer_score)."""
    while True:
        raw = input("Your move (rock/paper/scissors, or q to quit): ").strip().lower()
        if raw == "q":
            return player_score, computer_score, True
        player = SHORTCUTS.get(raw, raw)
        if player in CHOICES:
            break
        print("Invalid move — type rock, paper or scissors (or r, p, s).")

    computer = random.choice(CHOICES)
    result = decide_winner(player, computer)
    print(f"You chose {player}, computer chose {computer}.")

    if result == "win":
        print(f"{player.capitalize()} beats {computer} — you win this round!")
        player_score += 1
    elif result == "lose":
        print(f"{computer.capitalize()} beats {player} — computer wins this round.")
        computer_score += 1
    else:
        print("Same choice — it's a draw.")
    print(f"Score: You {player_score} - {computer_score} Computer "
          f"(first to {target})\n")
    return player_score, computer_score, False


def main():
    parser = argparse.ArgumentParser(
        description="Rock Paper Scissors against the computer.")
    parser.add_argument("--rounds", type=int, default=3,
                        help="points needed to win the match (default: 3)")
    parser.add_argument("--seed", type=int, default=None,
                        help="random seed, for a repeatable game")
    args = parser.parse_args()

    if args.rounds < 1:
        print("Rounds must be at least 1.")
        return
    if args.seed is not None:
        random.seed(args.seed)

    print("Rock Paper Scissors — first to "
          f"{args.rounds} point(s) wins. Type q to quit.\n")
    player_score = 0
    computer_score = 0
    while player_score < args.rounds and computer_score < args.rounds:
        player_score, computer_score, quit_game = play_round(
            player_score, computer_score, args.rounds)
        if quit_game:
            print(f"Match stopped. Final score: You {player_score} - "
                  f"{computer_score} Computer")
            return

    if player_score > computer_score:
        print(f"You win the match {player_score}-{computer_score}!")
    else:
        print(f"Computer wins the match {computer_score}-{player_score}. "
              "Better luck next time!")


if __name__ == "__main__":
    main()
