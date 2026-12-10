/*
 * Second Largest Element (C)
 *
 * Finds the second largest distinct value in a list of integers given
 * on the command line, in a single pass over the array.
 *
 * Usage: ./second_largest 12 45 7 45 23 9
 */
#include <stdio.h>
#include <stdlib.h>
#include <limits.h>

int main(int argc, char *argv[]) {
    if (argc < 3) {
        printf("Usage: %s <num1> <num2> [num3 ...]\n", argv[0]);
        printf("Example: %s 12 45 7 45 23 9\n", argv[0]);
        return 1;
    }

    int n = argc - 1;
    int largest = 0;
    int second = 0;
    int found_largest = 0;
    int found_second = 0;

    printf("Numbers:");
    for (int i = 0; i < n; i++) {
        char *end;
        long value = strtol(argv[i + 1], &end, 10);
        if (*end != '\0' || value < INT_MIN || value > INT_MAX) {
            printf("\nInvalid number: %s\n", argv[i + 1]);
            return 1;
        }
        int x = (int)value;
        printf(" %d", x);

        if (!found_largest || x > largest) {
            /* Old largest becomes the best second-largest candidate. */
            if (found_largest) {
                second = largest;
                found_second = 1;
            }
            largest = x;
            found_largest = 1;
        } else if (x < largest && (!found_second || x > second)) {
            /* Duplicates of the largest are ignored: second must be
               a distinct value. */
            second = x;
            found_second = 1;
        }
    }
    printf("\n");

    printf("Largest: %d\n", largest);
    if (found_second) {
        printf("Second largest: %d\n", second);
    } else {
        printf("Second largest: none (all numbers are equal)\n");
    }
    return 0;
}
