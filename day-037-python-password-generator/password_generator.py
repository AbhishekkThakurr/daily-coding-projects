#!/usr/bin/env python3
"""Password Generator.

Generates a strong random password using the `secrets` module, which is
designed for security-sensitive randomness (unlike `random`, whose output
is predictable). The password is guaranteed to contain at least one
lowercase letter, one uppercase letter, one digit, and one symbol.

Examples:
    python3 password_generator.py
    python3 password_generator.py --length 20
    python3 password_generator.py --length 12 --count 5
    python3 password_generator.py --length 16 --no-symbols
"""

import argparse
import secrets
import string
import sys


def generate_password(length: int, use_symbols: bool = True) -> str:
    """Return a random password of the given length.

    One character is first taken from each required group so every group
    is represented, the rest are drawn from the combined pool, and the
    result is shuffled with a secure shuffle so the guaranteed
    characters are not always in the same positions.
    """
    groups = [string.ascii_lowercase, string.ascii_uppercase, string.digits]
    if use_symbols:
        groups.append("!@#$%^&*()-_=+[]{}<>?")

    if length < len(groups):
        raise ValueError(
            f"length must be at least {len(groups)} so every character "
            "group can appear once"
        )

    pool = "".join(groups)
    chars = [secrets.choice(group) for group in groups]
    chars += [secrets.choice(pool) for _ in range(length - len(groups))]

    # Fisher-Yates shuffle driven by secrets, so positions stay random.
    for i in range(len(chars) - 1, 0, -1):
        j = secrets.randbelow(i + 1)
        chars[i], chars[j] = chars[j], chars[i]

    return "".join(chars)


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description="Generate strong random passwords.")
    parser.add_argument(
        "--length", type=int, default=16,
        help="password length (default: 16, minimum: 4, or 3 with --no-symbols)",
    )
    parser.add_argument(
        "--count", type=int, default=1,
        help="how many passwords to generate (default: 1)",
    )
    parser.add_argument(
        "--no-symbols", action="store_true",
        help="use only letters and digits",
    )
    args = parser.parse_args(argv)

    if args.count < 1:
        parser.error("--count must be at least 1")

    try:
        for _ in range(args.count):
            print(generate_password(args.length, use_symbols=not args.no_symbols))
    except ValueError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
