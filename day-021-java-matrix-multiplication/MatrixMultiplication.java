/**
 * Matrix Multiplication (Day 21 — Java)
 *
 * Multiplies two matrices A (m x n) and B (n x p) to produce C (m x p).
 * Each cell C[i][j] is the dot product of row i of A with column j of B:
 * C[i][j] = sum over k of A[i][k] * B[k][j].
 *
 * The program validates that the inner dimensions match (columns of A
 * must equal rows of B) and prints a clear error otherwise.
 *
 * Run with no arguments for the built-in examples, or pass your own
 * matrices as space-separated rows, e.g.:
 *   java MatrixMultiplication "1 2;3 4" "5 6;7 8"
 * (rows separated by ';', values separated by spaces).
 */
public class MatrixMultiplication {

    /** Returns A x B, or null if the dimensions do not allow multiplication. */
    static int[][] multiply(int[][] a, int[][] b) {
        int rowsA = a.length;
        int colsA = a[0].length;
        int rowsB = b.length;
        int colsB = b[0].length;
        if (colsA != rowsB) {
            return null;
        }
        int[][] c = new int[rowsA][colsB];
        for (int i = 0; i < rowsA; i++) {
            for (int j = 0; j < colsB; j++) {
                int sum = 0;
                for (int k = 0; k < colsA; k++) {
                    sum += a[i][k] * b[k][j];
                }
                c[i][j] = sum;
            }
        }
        return c;
    }

    static void printMatrix(String label, int[][] m) {
        System.out.println(label + " (" + m.length + "x" + m[0].length + "):");
        for (int[] row : m) {
            StringBuilder sb = new StringBuilder("  ");
            for (int j = 0; j < row.length; j++) {
                sb.append(String.format("%4d", row[j]));
            }
            System.out.println(sb);
        }
    }

    /** Parses "1 2;3 4" into {{1,2},{3,4}}. Returns null on bad input. */
    static int[][] parse(String spec) {
        try {
            String[] rowSpecs = spec.split(";");
            int[][] m = new int[rowSpecs.length][];
            int width = -1;
            for (int i = 0; i < rowSpecs.length; i++) {
                String[] parts = rowSpecs[i].trim().split("\\s+");
                if (width == -1) {
                    width = parts.length;
                } else if (parts.length != width) {
                    return null;
                }
                m[i] = new int[parts.length];
                for (int j = 0; j < parts.length; j++) {
                    m[i][j] = Integer.parseInt(parts[j]);
                }
            }
            return m;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    static void run(int[][] a, int[][] b) {
        printMatrix("A", a);
        printMatrix("B", b);
        int[][] c = multiply(a, b);
        if (c == null) {
            System.out.println("Cannot multiply: columns of A (" + a[0].length
                    + ") must equal rows of B (" + b.length + ").");
        } else {
            printMatrix("A x B", c);
        }
        System.out.println();
    }

    public static void main(String[] args) {
        if (args.length == 2) {
            int[][] a = parse(args[0]);
            int[][] b = parse(args[1]);
            if (a == null || b == null) {
                System.out.println("Invalid matrix format. Use rows separated by ';' and values by spaces, e.g. \"1 2;3 4\".");
                return;
            }
            run(a, b);
            return;
        }
        if (args.length != 0) {
            System.out.println("Usage: java MatrixMultiplication [\"row1;row2\" \"row1;row2\"]");
            return;
        }

        int[][] a1 = {{1, 2, 3}, {4, 5, 6}};
        int[][] b1 = {{7, 8}, {9, 10}, {11, 12}};
        run(a1, b1);

        int[][] a2 = {{2, 0}, {1, 3}};
        int[][] b2 = {{4, 5, 6}, {7, 8, 9}};
        run(a2, b2);

        int[][] a3 = {{1, 2}};
        int[][] b3 = {{3, 4}};
        run(a3, b3);
    }
}
