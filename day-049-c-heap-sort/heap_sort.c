/*
 * Heap Sort
 *
 * Sorts integers in ascending order by first building a max-heap in the
 * array itself, then repeatedly moving the largest element (the root)
 * to the end and restoring the heap property on the shrinking prefix.
 *
 * Usage:
 *   ./heap_sort 12 5 8 3 19 1 7
 *   ./heap_sort            (uses a built-in demo array)
 */

#include <stdio.h>
#include <stdlib.h>

static void swap(int *a, int *b) {
    int tmp = *a;
    *a = *b;
    *b = tmp;
}

/* Restore the max-heap property below index i within arr[0..n-1]. */
static void heapify(int arr[], int n, int i) {
    int largest = i;
    int left = 2 * i + 1;
    int right = 2 * i + 2;

    if (left < n && arr[left] > arr[largest]) {
        largest = left;
    }
    if (right < n && arr[right] > arr[largest]) {
        largest = right;
    }
    if (largest != i) {
        swap(&arr[i], &arr[largest]);
        heapify(arr, n, largest);
    }
}

static void heap_sort(int arr[], int n) {
    /* Build the max-heap: start from the last parent node. */
    for (int i = n / 2 - 1; i >= 0; i--) {
        heapify(arr, n, i);
    }
    /* Extract the maximum one by one into its final position. */
    for (int end = n - 1; end > 0; end--) {
        swap(&arr[0], &arr[end]);
        heapify(arr, end, 0);
    }
}

static void print_array(const char *label, const int arr[], int n) {
    printf("%s", label);
    for (int i = 0; i < n; i++) {
        printf("%d%s", arr[i], i + 1 < n ? " " : "");
    }
    printf("\n");
}

int main(int argc, char *argv[]) {
    int demo[] = {12, 5, 8, 3, 19, 1, 7, 5};
    int *arr = demo;
    int n = (int)(sizeof(demo) / sizeof(demo[0]));
    int *allocated = NULL;

    if (argc > 1) {
        n = argc - 1;
        allocated = malloc((size_t)n * sizeof(int));
        if (allocated == NULL) {
            fprintf(stderr, "Out of memory\n");
            return 1;
        }
        for (int i = 0; i < n; i++) {
            char *endptr = NULL;
            long value = strtol(argv[i + 1], &endptr, 10);
            if (endptr == argv[i + 1] || *endptr != '\0') {
                fprintf(stderr, "Invalid integer: %s\n", argv[i + 1]);
                free(allocated);
                return 1;
            }
            allocated[i] = (int)value;
        }
        arr = allocated;
    }

    print_array("Before: ", arr, n);
    heap_sort(arr, n);
    print_array("After:  ", arr, n);

    free(allocated);
    return 0;
}
