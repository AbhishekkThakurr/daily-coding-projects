#include <stdio.h>

#define MAX 10

int main(void) {
    int rows, cols;
    int a[MAX][MAX], b[MAX][MAX], sum[MAX][MAX];

    printf("Enter rows and columns (max %d x %d): ", MAX, MAX);
    if (scanf("%d %d", &rows, &cols) != 2 || rows < 1 || cols < 1 ||
        rows > MAX || cols > MAX) {
        printf("Invalid size. Rows and columns must be between 1 and %d.\n", MAX);
        return 1;
    }

    printf("Enter %d numbers for matrix A:\n", rows * cols);
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            if (scanf("%d", &a[i][j]) != 1) {
                printf("Invalid input.\n");
                return 1;
            }
        }
    }

    printf("Enter %d numbers for matrix B:\n", rows * cols);
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            if (scanf("%d", &b[i][j]) != 1) {
                printf("Invalid input.\n");
                return 1;
            }
        }
    }

    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            sum[i][j] = a[i][j] + b[i][j];
        }
    }

    printf("Sum of the two matrices:\n");
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            printf("%4d", sum[i][j]);
        }
        printf("\n");
    }

    return 0;
}
