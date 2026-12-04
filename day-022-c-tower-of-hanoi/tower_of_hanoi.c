/*
 * Tower of Hanoi
 * --------------
 * Solves the classic Tower of Hanoi puzzle with recursion and prints
 * every move. The puzzle: move a stack of disks from the source peg to
 * the target peg, one disk at a time, never placing a larger disk on
 * top of a smaller one.
 *
 * Recursive idea: to move n disks from A to C using B as helper,
 *   1. move the top n-1 disks from A to B (using C),
 *   2. move the largest disk from A to C,
 *   3. move the n-1 disks from B to C (using A).
 * A stack of 1 disk is the base case: just move it.
 *
 * You can pass the disk count as a command-line argument, or type it
 * when the program asks. The number of moves is always 2^n - 1.
 *
 * Concepts: recursion, base case, function calls building a call
 * stack, argc/argv, atoi, scanf validation.
 *
 * Compile:  gcc tower_of_hanoi.c -o tower_of_hanoi
 * Run:      ./tower_of_hanoi 3
 *           ./tower_of_hanoi          (then type the disk count)
 */

#include <stdio.h>
#include <stdlib.h>

/* Counts the moves so the total can be printed at the end. */
static int move_count = 0;

/*
 * Moves n disks from the `from` peg to the `to` peg, using `aux`
 * as the helper peg, printing each single-disk move.
 */
static void tower_of_hanoi(int n, char from, char to, char aux) {
    if (n == 1) {
        /* Base case: one disk can move straight across. */
        move_count++;
        printf("Move %d: disk 1 from %c to %c\n", move_count, from, to);
        return;
    }
    /* Step 1: park the top n-1 disks on the helper peg. */
    tower_of_hanoi(n - 1, from, aux, to);
    /* Step 2: the largest disk is now free to move. */
    move_count++;
    printf("Move %d: disk %d from %c to %c\n", move_count, n, from, to);
    /* Step 3: stack the n-1 disks back on top of it. */
    tower_of_hanoi(n - 1, aux, to, from);
}

int main(int argc, char *argv[]) {
    int n = 0;

    if (argc > 1) {
        n = atoi(argv[1]);
    } else {
        printf("How many disks? ");
        if (scanf("%d", &n) != 1) {
            fprintf(stderr, "That was not a number.\n");
            return 1;
        }
    }

    if (n < 1 || n > 15) {
        fprintf(stderr, "Please enter a disk count between 1 and 15.\n");
        fprintf(stderr, "(More disks would need over 32767 moves.)\n");
        return 1;
    }

    printf("Tower of Hanoi with %d disk(s), pegs A (source), "
           "B (helper), C (target):\n", n);
    tower_of_hanoi(n, 'A', 'C', 'B');
    printf("Total moves: %d (2^%d - 1 = %d)\n", move_count, n, (1 << n) - 1);
    return 0;
}
