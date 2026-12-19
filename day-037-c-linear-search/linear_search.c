/*
 * Linear Search
 *
 * Searches an array element by element for a target value and reports
 * every index where it occurs (not just the first match).
 *
 * Usage:
 *   ./linear_search <target> <value1> <value2> ...
 *   ./linear_search            (interactive input)
 *
 * Time complexity:  O(n) — each element is checked once.
 * Space complexity: O(1) — only a few counters are kept.
 */

#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <limits.h>

/* Parse a whole string as a long; return 1 on success, 0 on failure. */
static int parse_long(const char *text, long *out)
{
    char *end = NULL;
    errno = 0;
    long value = strtol(text, &end, 10);
    if (errno != 0 || end == text || *end != '\0') {
        return 0;
    }
    *out = value;
    return 1;
}

/*
 * Print every index at which target occurs in values[0..n-1].
 * Returns the number of matches found.
 */
static int linear_search_all(const long values[], int n, long target)
{
    int matches = 0;
    for (int i = 0; i < n; i++) {
        if (values[i] == target) {
            printf("  found at index %d\n", i);
            matches++;
        }
    }
    return matches;
}

int main(int argc, char *argv[])
{
    long target;
    long values[100];
    int n = 0;

    if (argc >= 3) {
        /* Command-line mode: first argument is the target. */
        if (!parse_long(argv[1], &target)) {
            fprintf(stderr, "Error: '%s' is not a valid integer target.\n", argv[1]);
            return 1;
        }
        for (int i = 2; i < argc && n < 100; i++) {
            if (!parse_long(argv[i], &values[n])) {
                fprintf(stderr, "Error: '%s' is not a valid integer.\n", argv[i]);
                return 1;
            }
            n++;
        }
    } else if (argc == 1) {
        /* Interactive mode. */
        printf("How many elements (1-100)? ");
        if (scanf("%d", &n) != 1 || n < 1 || n > 100) {
            fprintf(stderr, "Error: please enter a count between 1 and 100.\n");
            return 1;
        }
        printf("Enter %d integers: ", n);
        for (int i = 0; i < n; i++) {
            if (scanf("%ld", &values[i]) != 1) {
                fprintf(stderr, "Error: expected an integer.\n");
                return 1;
            }
        }
        printf("Enter the value to search for: ");
        if (scanf("%ld", &target) != 1) {
            fprintf(stderr, "Error: expected an integer target.\n");
            return 1;
        }
    } else {
        fprintf(stderr, "Usage: %s <target> <value1> <value2> ...\n", argv[0]);
        fprintf(stderr, "   or: %s   (interactive input)\n", argv[0]);
        return 1;
    }

    printf("Array: [");
    for (int i = 0; i < n; i++) {
        printf("%s%ld", i == 0 ? "" : ", ", values[i]);
    }
    printf("]\n");
    printf("Searching for %ld:\n", target);

    int matches = linear_search_all(values, n, target);
    if (matches == 0) {
        printf("  %ld is not present in the array.\n", target);
    } else {
        printf("%ld occurs %d time(s) in the array.\n", target, matches);
    }
    return 0;
}
