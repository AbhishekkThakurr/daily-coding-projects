/**
 * Longest Common Subsequence (LCS)
 *
 * Finds the longest sequence of characters that appears in both strings
 * in the same order (not necessarily consecutively), using dynamic
 * programming. The DP table is then walked backwards to reconstruct
 * one actual subsequence, not just its length.
 *
 * Usage:
 *   java LongestCommonSubsequence            (runs the built-in demo)
 *   java LongestCommonSubsequence ABCBDAB BDCABA
 */
public class LongestCommonSubsequence {

    /** Builds the DP table: dp[i][j] = LCS length of a[0..i) and b[0..j). */
    static int[][] buildTable(String a, String b) {
        int[][] dp = new int[a.length() + 1][b.length() + 1];
        for (int i = 1; i <= a.length(); i++) {
            for (int j = 1; j <= b.length(); j++) {
                if (a.charAt(i - 1) == b.charAt(j - 1)) {
                    dp[i][j] = dp[i - 1][j - 1] + 1;
                } else {
                    dp[i][j] = Math.max(dp[i - 1][j], dp[i][j - 1]);
                }
            }
        }
        return dp;
    }

    /** Walks the table backwards from the bottom-right to recover one LCS. */
    static String reconstruct(String a, String b, int[][] dp) {
        StringBuilder result = new StringBuilder();
        int i = a.length();
        int j = b.length();
        while (i > 0 && j > 0) {
            if (a.charAt(i - 1) == b.charAt(j - 1)) {
                result.append(a.charAt(i - 1));
                i--;
                j--;
            } else if (dp[i - 1][j] >= dp[i][j - 1]) {
                i--;
            } else {
                j--;
            }
        }
        return result.reverse().toString();
    }

    static void solve(String a, String b) {
        int[][] dp = buildTable(a, b);
        String lcs = reconstruct(a, b, dp);
        System.out.println("String 1 : " + a);
        System.out.println("String 2 : " + b);
        System.out.println("LCS      : " + (lcs.isEmpty() ? "(none)" : lcs));
        System.out.println("Length   : " + dp[a.length()][b.length()]);
    }

    public static void main(String[] args) {
        if (args.length == 2) {
            solve(args[0], args[1]);
        } else if (args.length == 0) {
            solve("ABCBDAB", "BDCABA");
            System.out.println();
            solve("AGGTAB", "GXTXAYB");
            System.out.println();
            solve("hello", "world");
        } else {
            System.out.println("Usage: java LongestCommonSubsequence [string1 string2]");
            System.exit(1);
        }
    }
}
