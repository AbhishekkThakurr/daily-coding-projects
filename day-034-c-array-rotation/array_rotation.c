/*
 * Array Rotation (Left Rotation by K)
 *
 * Rotates an array to the left by K positions using the
 * reversal algorithm, which needs O(1) extra space:
 *   1. Reverse the first K elements.
 *   2. Reverse the remaining N-K elements.
 *   3. Reverse the whole array.
 *
 * Example: [1 2 3 4 5] rotated left by 2 -> [3 4 5 1 2]
 *
 * Usage:
 *   ./array_rotation              (interactive input)
 *   ./array_rotation 2 1 2 3 4 5  (K followed by the elements)
 */

#include <stdio.h>
#include <stdlib.h>

#define MAX_SIZE 100

/* Reverse arr[lo..hi] in place with two pointers. */
static void reverse(int arr[], int lo, int hi)
{
    while (lo < hi) {
        int tmp = arr[lo];
        arr[lo] = arr[hi];
        arr[hi] = tmp;
        lo++;
        hi--;
    }
}

/* Rotate arr[0..n-1] left by k positions (k is normalised first). */
static void rotate_left(int arr[], int n, int k)
{
    if (n <= 1)
        return;
    k %= n;
    if (k < 0)
        k += n; /* negative k means rotate right */
    if (k == 0)
        return;

    reverse(arr, 0, k - 1);
    reverse(arr, k, n - 1);
    reverse(arr, 0, n - 1);
}

static void print_array(const char *label, const int arr[], int n)
{
    printf("%s", label);
    for (int i = 0; i < n; i++)
        printf("%d%s", arr[i], (i == n - 1) ? "\n" : " ");
}

int main(int argc, char *argv[])
{
    int arr[MAX_SIZE];
    int n, k;

    if (argc >= 3) {
        /* Command-line mode: first arg is K, the rest are elements. */
        char *end;
        long kval = strtol(argv[1], &end, 10);
        if (*end != '\0') {
            fprintf(stderr, "Error: K must be an integer.\n");
            return 1;
        }
        k = (int)kval;
        n = argc - 2;
        if (n > MAX_SIZE) {
            fprintf(stderr, "Error: at most %d elements supported.\n", MAX_SIZE);
            return 1;
        }
        for (int i = 0; i < n; i++) {
            long v = strtol(argv[i + 2], &end, 10);
            if (*end != '\0') {
                fprintf(stderr, "Error: '%s' is not an integer.\n", argv[i + 2]);
                return 1;
            }
            arr[i] = (int)v;
        }
    } else if (argc == 1) {
        /* Interactive mode. */
        printf("Enter number of elements (1-%d): ", MAX_SIZE);
        if (scanf("%d", &n) != 1 || n < 1 || n > MAX_SIZE) {
            fprintf(stderr, "Error: invalid size.\n");
            return 1;
        }
        printf("Enter %d elements: ", n);
        for (int i = 0; i < n; i++) {
            if (scanf("%d", &arr[i]) != 1) {
                fprintf(stderr, "Error: invalid element.\n");
                return 1;
            }
        }
        printf("Enter K (positions to rotate left): ");
        if (scanf("%d", &k) != 1) {
            fprintf(stderr, "Error: invalid K.\n");
            return 1;
        }
    } else {
        fprintf(stderr, "Usage: %s [K element1 element2 ...]\n", argv[0]);
        return 1;
    }

    print_array("Original array: ", arr, n);
    rotate_left(arr, n, k);
    printf("Rotated left by %d: ", k);
    for (int i = 0; i < n; i++)
        printf("%d%s", arr[i], (i == n - 1) ? "\n" : " ");

    return 0;
}
