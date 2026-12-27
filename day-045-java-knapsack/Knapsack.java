/**
 * Day 45 - 0/1 Knapsack (Java)
 *
 * Given items with weights and values and a bag of fixed capacity,
 * pick a subset (each item at most once) with the highest total value
 * without exceeding the capacity. Solved with dynamic programming:
 * dp[i][w] = best value using the first i items with capacity w.
 *
 * Usage:
 *   java Knapsack
 *   java Knapsack <capacity> <weight1:value1> <weight2:value2> ...
 *
 * Example:
 *   java Knapsack 10 2:3 3:4 4:5 5:6
 */
public class Knapsack {

    /** Returns the DP table so the chosen items can be traced back. */
    static int[][] solve(int[] weights, int[] values, int capacity) {
        int n = weights.length;
        int[][] dp = new int[n + 1][capacity + 1];
        for (int i = 1; i <= n; i++) {
            for (int w = 0; w <= capacity; w++) {
                dp[i][w] = dp[i - 1][w]; // skip item i
                if (weights[i - 1] <= w) {
                    int take = dp[i - 1][w - weights[i - 1]] + values[i - 1];
                    dp[i][w] = Math.max(dp[i][w], take); // take item i
                }
            }
        }
        return dp;
    }

    public static void main(String[] args) {
        int capacity = 10;
        int[] weights = {2, 3, 4, 5};
        int[] values = {3, 4, 5, 6};

        if (args.length >= 2) {
            try {
                capacity = Integer.parseInt(args[0]);
                weights = new int[args.length - 1];
                values = new int[args.length - 1];
                for (int i = 1; i < args.length; i++) {
                    String[] parts = args[i].split(":");
                    weights[i - 1] = Integer.parseInt(parts[0]);
                    values[i - 1] = Integer.parseInt(parts[1]);
                    if (weights[i - 1] <= 0 || values[i - 1] < 0) {
                        throw new IllegalArgumentException("weights must be > 0, values >= 0");
                    }
                }
                if (capacity < 0) {
                    throw new IllegalArgumentException("capacity must be >= 0");
                }
            } catch (RuntimeException e) {
                System.out.println("Usage: java Knapsack <capacity> <weight:value> ...");
                System.exit(1);
            }
        }

        System.out.println("Capacity: " + capacity);
        System.out.println("Items (weight:value):");
        for (int i = 0; i < weights.length; i++) {
            System.out.println("  item " + (i + 1) + ": " + weights[i] + ":" + values[i]);
        }

        int[][] dp = solve(weights, values, capacity);
        int best = dp[weights.length][capacity];

        // Trace back through the table to recover which items were chosen.
        int w = capacity;
        int totalWeight = 0;
        StringBuilder chosen = new StringBuilder();
        for (int i = weights.length; i >= 1; i--) {
            if (dp[i][w] != dp[i - 1][w]) {
                chosen.insert(0, "item " + i + " ");
                totalWeight += weights[i - 1];
                w -= weights[i - 1];
            }
        }

        System.out.println("Maximum value: " + best);
        System.out.println("Chosen items: " + (chosen.length() == 0 ? "none" : chosen.toString().trim()));
        System.out.println("Total weight used: " + totalWeight + " / " + capacity);
    }
}
