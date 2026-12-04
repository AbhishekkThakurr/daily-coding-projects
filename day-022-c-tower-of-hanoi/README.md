# Tower of Hanoi (C)

Solves the classic Tower of Hanoi puzzle with recursion and prints
every move. The puzzle: move a stack of disks from the source peg to
the target peg, one disk at a time, never placing a larger disk on
top of a smaller one.

The recursive idea: to move n disks from A to C using B as helper,
first move the top n-1 disks from A to B, then move the largest disk
from A to C, then move the n-1 disks from B to C. A stack of one
disk is the base case — it moves straight across. The total number
of moves is always 2^n - 1.

You can give the disk count as a command-line argument, or run it
with no argument and type the count when asked.

## Concepts

- Recursion with a clear base case (`n == 1`)
- How each call breaks the problem into two smaller copies of itself
- The call stack: moves print in order as the calls return
- A global move counter, and the 2^n - 1 move formula
- `argc`/`argv` with `atoi` for command-line input, `scanf` with validation for typed input

## How to run

```bash
gcc tower_of_hanoi.c -o tower_of_hanoi
./tower_of_hanoi 3
./tower_of_hanoi            # then type the disk count
```

## Sample run

```
$ ./tower_of_hanoi 3
Tower of Hanoi with 3 disk(s), pegs A (source), B (helper), C (target):
Move 1: disk 1 from A to C
Move 2: disk 2 from A to B
Move 3: disk 1 from C to B
Move 4: disk 3 from A to C
Move 5: disk 1 from B to A
Move 6: disk 2 from B to C
Move 7: disk 1 from A to C
Total moves: 7 (2^3 - 1 = 7)
```

With 4 disks it takes 15 moves, ending with:

```
$ ./tower_of_hanoi 4
...
Move 15: disk 1 from B to C
Total moves: 15 (2^4 - 1 = 15)
```
