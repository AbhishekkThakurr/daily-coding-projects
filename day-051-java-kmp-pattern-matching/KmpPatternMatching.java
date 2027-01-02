import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Knuth-Morris-Pratt (KMP) pattern matching.
 *
 * Finds every occurrence of a pattern inside a text in O(n + m) time.
 * The key idea is the LPS ("longest proper prefix which is also a
 * suffix") table: when a mismatch happens, the pattern slides forward
 * using the LPS value instead of restarting from scratch, so the text
 * index never moves backwards.
 *
 * Usage:
 *   java KmpPatternMatching                  (runs the built-in demo)
 *   java KmpPatternMatching <text> <pattern> (searches your own input)
 */
public class KmpPatternMatching {

    /** Builds the LPS table for the pattern. */
    static int[] buildLps(String pattern) {
        int[] lps = new int[pattern.length()];
        int len = 0; // length of the current longest prefix-suffix
        int i = 1;

        while (i < pattern.length()) {
            if (pattern.charAt(i) == pattern.charAt(len)) {
                len++;
                lps[i] = len;
                i++;
            } else if (len > 0) {
                // Fall back to the previous border and retry this char.
                len = lps[len - 1];
            } else {
                lps[i] = 0;
                i++;
            }
        }
        return lps;
    }

    /** Returns the start index of every occurrence of pattern in text. */
    static List<Integer> search(String text, String pattern) {
        List<Integer> matches = new ArrayList<>();
        if (pattern.isEmpty() || pattern.length() > text.length()) {
            return matches;
        }

        int[] lps = buildLps(pattern);
        int i = 0; // index in text
        int j = 0; // index in pattern

        while (i < text.length()) {
            if (text.charAt(i) == pattern.charAt(j)) {
                i++;
                j++;
                if (j == pattern.length()) {
                    matches.add(i - j);
                    j = lps[j - 1]; // keep going, overlapping matches count
                }
            } else if (j > 0) {
                j = lps[j - 1];
            } else {
                i++;
            }
        }
        return matches;
    }

    public static void main(String[] args) {
        String text = args.length >= 2 ? args[0] : "ABABDABACDABABCABAB";
        String pattern = args.length >= 2 ? args[1] : "ABABCABAB";

        System.out.println("Text    : " + text);
        System.out.println("Pattern : " + pattern);
        System.out.println("LPS     : " + Arrays.toString(buildLps(pattern)));

        List<Integer> matches = search(text, pattern);
        if (matches.isEmpty()) {
            System.out.println("Pattern not found in the text.");
        } else {
            System.out.println("Found at index: " + matches);
        }

        if (args.length < 2) {
            // Overlapping matches demo: "AAA" inside "AAAAA" hits thrice.
            System.out.println();
            System.out.println("Overlapping demo: pattern \"AAA\" in \"AAAAA\"");
            System.out.println("Found at index: " + search("AAAAA", "AAA"));
        }
    }
}
