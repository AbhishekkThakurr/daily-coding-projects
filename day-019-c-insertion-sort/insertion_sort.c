/*
 * Insertion Sort
 * --------------
 * Sorts a list of integers in ascending order using the insertion sort
 * algorithm: build the sorted part one element at a time by taking the
 * next value (the "key") and sliding larger elements one place to the
 * right until the key's correct spot opens up.
 *
 * You can pass the numbers as command-line arguments, or type them
 * when the program asks.
 *
 * Concepts: arrays, nested loops, shifting elements, the key variable,
 * argc/argv, atoi, scanf validation.
 *
 * Compile:  gcc insertion_sort.c -o insertion_sort
 * Run:      ./insertion_sort 12 11 13 5 6
 *           ./insertion_sort            (then type the numbers)
 */

#include <stdio.h>
#include <stdlib.h>

#define MAX_NUMBERS 100

/* Prints the array on one line, separated by spaces. */
static void print_array(const int arr[], int n) {
    for (int i = 0; i < n; i++) {
        printf("%d", arr[i]);
        if (i < n - 1) {
            printf(" ");
        }
    }
    printf("\n");
}

/* Sorts arr[0..n-1] in ascending order using insertion sort. */
static void insertion_sort(int arr[], int n) {
    for (int i = 1; i < n; i++) {
        int key = arr[i];
        int j = i - 1;
        /* Slide every element larger than key one place right. */
        while (j >= 0 && arr[j] > key) {
            arr[j + 1] = arr[j];
            j--;
        }
        arr[j + 1] = key;
    }
}

int main(int argc, char *argv[]) {
    int arr[MAX_NUMBERS];
    int n = 0;

    if (argc > 1) {
        /* Numbers came from the command line. */
        if (argc - 1 > MAX_NUMBERS) {
            fprintf(stderr, "Too many numbers (max %d).\n", MAX_NUMBERS);
            return 1;
        }
        n = argc - 1;
        for (int i = 0; i < n; i++) {
            arr[i] = atoi(argv[i + 1]);
        }
    } else {
        /* Ask the user to type the numbers. */
        printf("How many numbers? ");
        if (scanf("%d", &n) != 1 || n < 1 || n > MAX_NUMBERS) {
            fprintf(stderr, "Please enter a count between 1 and %d.\n",
                    MAX_NUMBERS);
            return 1;
        }
        printf("Enter %d numbers: ", n);
        for (int i = 0; i < n; i++) {
            if (scanf("%d", &arr[i]) != 1) {
                fprintf(stderr, "That was not a number.\n");
                return 1;
            }
        }
    }

    printf("Before sorting: ");
    print_array(arr, n);
    insertion_sort(arr, n);
    printf("After sorting:  ");
    print_array(arr, n);
    return 0;
}
