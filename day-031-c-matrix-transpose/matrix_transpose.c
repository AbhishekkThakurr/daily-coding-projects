/*
 * Matrix Transpose
 *
 * Reads a matrix from standard input (first line: rows cols, then
 * rows * cols integers) and prints the matrix and its transpose.
 * The transpose flips rows into columns: element (i, j) moves to
 * position (j, i), so an R x C matrix becomes a C x R matrix.
 *
 * Usage:
 *   gcc matrix_transpose.c -o matrix_transpose
 *   printf "2 3\n1 2 3\n4 5 6\n" | ./matrix_transpose
 */

#include <stdio.h>

#define MAX_DIM 10

static void print_matrix(const int matrix[MAX_DIM][MAX_DIM],
                         int rows, int cols)
{
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            printf("%4d", matrix[i][j]);
        }
        printf("\n");
    }
}

int main(void)
{
    int rows, cols;
    int matrix[MAX_DIM][MAX_DIM];
    int transpose[MAX_DIM][MAX_DIM];

    printf("Enter rows and columns: ");
    if (scanf("%d %d", &rows, &cols) != 2 ||
        rows < 1 || rows > MAX_DIM || cols < 1 || cols > MAX_DIM) {
        printf("Invalid size. Rows and columns must be between 1 and %d.\n",
               MAX_DIM);
        return 1;
    }

    printf("Enter %d elements:\n", rows * cols);
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            if (scanf("%d", &matrix[i][j]) != 1) {
                printf("Invalid input: expected an integer.\n");
                return 1;
            }
        }
    }

    /* Core idea: transpose[j][i] = matrix[i][j]. */
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            transpose[j][i] = matrix[i][j];
        }
    }

    printf("\nOriginal matrix (%d x %d):\n", rows, cols);
    print_matrix(matrix, rows, cols);

    printf("\nTranspose (%d x %d):\n", cols, rows);
    print_matrix(transpose, cols, rows);

    return 0;
}
