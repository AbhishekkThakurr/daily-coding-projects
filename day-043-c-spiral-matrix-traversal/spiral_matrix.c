/*
 * Spiral Matrix Traversal
 * Prints a matrix in spiral order: top row left-to-right, right column
 * top-to-bottom, bottom row right-to-left, left column bottom-to-top,
 * then repeats on the inner sub-matrix.
 *
 * Usage:
 *   ./spiral_matrix            (uses a built-in 3x4 demo matrix)
 *   ./spiral_matrix 2 3 1 2 3 4 5 6   (rows cols followed by the values)
 */
#include <stdio.h>
#include <stdlib.h>

#define MAX_DIM 10

static void print_matrix(int rows, int cols, int m[MAX_DIM][MAX_DIM]) {
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            printf("%4d", m[i][j]);
        }
        printf("\n");
    }
}

static void print_spiral(int rows, int cols, int m[MAX_DIM][MAX_DIM]) {
    int top = 0, bottom = rows - 1;
    int left = 0, right = cols - 1;
    int printed = 0;
    int total = rows * cols;

    while (printed < total) {
        for (int j = left; j <= right && printed < total; j++) {
            printf("%d%s", m[top][j], ++printed < total ? " " : "");
        }
        top++;

        for (int i = top; i <= bottom && printed < total; i++) {
            printf("%d%s", m[i][right], ++printed < total ? " " : "");
        }
        right--;

        for (int j = right; j >= left && printed < total; j--) {
            printf("%d%s", m[bottom][j], ++printed < total ? " " : "");
        }
        bottom--;

        for (int i = bottom; i >= top && printed < total; i--) {
            printf("%d%s", m[i][left], ++printed < total ? " " : "");
        }
        left++;
    }
    printf("\n");
}

int main(int argc, char *argv[]) {
    int m[MAX_DIM][MAX_DIM] = {
        {1, 2, 3, 4},
        {5, 6, 7, 8},
        {9, 10, 11, 12}
    };
    int rows = 3, cols = 4;

    if (argc > 1) {
        if (argc < 3) {
            fprintf(stderr, "Usage: %s [rows cols v1 v2 ...]\n", argv[0]);
            return 1;
        }
        rows = atoi(argv[1]);
        cols = atoi(argv[2]);
        if (rows < 1 || rows > MAX_DIM || cols < 1 || cols > MAX_DIM) {
            fprintf(stderr, "rows and cols must be between 1 and %d.\n", MAX_DIM);
            return 1;
        }
        if (argc != 3 + rows * cols) {
            fprintf(stderr, "Expected %d values for a %dx%d matrix, got %d.\n",
                    rows * cols, rows, cols, argc - 3);
            return 1;
        }
        int k = 3;
        for (int i = 0; i < rows; i++) {
            for (int j = 0; j < cols; j++) {
                m[i][j] = atoi(argv[k++]);
            }
        }
    }

    printf("Matrix (%dx%d):\n", rows, cols);
    print_matrix(rows, cols, m);
    printf("Spiral order: ");
    print_spiral(rows, cols, m);
    return 0;
}
