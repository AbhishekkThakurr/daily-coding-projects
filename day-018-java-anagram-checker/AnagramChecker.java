import java.util.Scanner;

/**
 * Anagram Checker
 *
 * Two strings are anagrams if they use exactly the same letters
 * the same number of times, just in a different order.
 * Example: "listen" and "silent" are anagrams.
 *
 * Method: count how often each letter (a-z) appears in the first
 * string, then subtract the counts of the second string. If every
 * count ends at zero, the strings are anagrams.
 * Comparison ignores case and spaces.
 */
public class AnagramChecker {

    // Returns true if a and b are anagrams (ignoring case and spaces).
    public static boolean isAnagram(String a, String b) {
        String first = normalise(a);
        String second = normalise(b);

        // Different lengths can never be anagrams.
        if (first.length() != second.length()) {
            return false;
        }

        int[] count = new int[26]; // one slot per letter a-z
        for (int i = 0; i < first.length(); i++) {
            count[first.charAt(i) - 'a']++;
        }
        for (int i = 0; i < second.length(); i++) {
            count[second.charAt(i) - 'a']--;
        }
        for (int c : count) {
            if (c != 0) {
                return false;
            }
        }
        return true;
    }

    // Lowercase and drop spaces, so "Dormitory" matches "dirty room".
    private static String normalise(String s) {
        return s.toLowerCase().replace(" ", "");
    }

    private static void report(String a, String b) {
        System.out.println("\"" + a + "\" and \"" + b + "\" -> "
                + (isAnagram(a, b) ? "anagrams" : "not anagrams"));
    }

    public static void main(String[] args) {
        if (args.length == 2) {
            report(args[0], args[1]);
            return;
        }
        if (args.length == 0) {
            // Built-in examples.
            report("listen", "silent");
            report("triangle", "integral");
            report("Dormitory", "dirty room");
            report("hello", "world");
            report("java", "python");
            return;
        }
        // Wrong number of arguments: ask interactively.
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter first string: ");
        String a = sc.nextLine();
        System.out.print("Enter second string: ");
        String b = sc.nextLine();
        report(a, b);
        sc.close();
    }
}
