# Password Generator (Python)

Generates strong random passwords with the `secrets` module — the standard-library module meant for security-sensitive randomness, unlike `random`, whose output is predictable. Every password is guaranteed to contain at least one lowercase letter, one uppercase letter, one digit, and (unless disabled) one symbol.

## Concepts

- `secrets.choice` / `secrets.randbelow` for cryptographically secure randomness
- Guaranteeing one character from each group, then filling from the combined pool
- Fisher–Yates shuffle so the guaranteed characters are not always in the same positions
- `argparse` options: `--length`, `--count`, `--no-symbols`
- Verified with a 500-password check: correct length and every group present in all of them

## How to run

```bash
python3 password_generator.py                  # one 16-character password
python3 password_generator.py --length 20      # longer password
python3 password_generator.py --count 5        # five passwords
python3 password_generator.py --no-symbols     # letters and digits only
```

## Sample run

Output is random, so yours will differ:

```text
$ python3 password_generator.py --length 16 --count 3
nWsjdQJqj{yTe34v
<Qa!=b0*O?i9j)Ev
WP<VZ1^r}5+z_E#1

$ python3 password_generator.py --length 12 --no-symbols
452tUbcjMoLu
```
