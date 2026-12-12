import java.util.ArrayList;
import java.util.List;

/**
 * Perfect Number Checker
 *
 * A perfect number is a positive integer that equals the sum of its
 * proper divisors (all positive divisors except the number itself).
 * Example: 6 = 1 + 2 + 3, and 28 = 1 + 2 + 4 + 7 + 14.
 *
 * Numbers are also classified as abundant (proper-divisor sum is
 * greater than the number) or deficient (sum is smaller).
 */
public class PerfectNumberChecker {

    /** Returns the proper divisors of n in increasing order. */
    static List<Long> properDivisors(long n) {
        List<Long> divisors = new ArrayList<>();
        if (n <= 1) {
            return divisors;
        }
        divisors.add(1L);
        // Divisors come in pairs (i, n / i), so we only scan up to sqrt(n).
        for (long i = 2; i * i <= n; i++) {
            if (n % i == 0) {
                divisors.add(i);
                if (i != n / i) {
                    divisors.add(n / i);
                }
            }
        }
        divisors.sort(Long::compareTo);
        return divisors;
    }

    static long sum(List<Long> values) {
        long total = 0;
        for (long value : values) {
            total += value;
        }
        return total;
    }

    static String classify(long n, long divisorSum) {
        if (divisorSum == n) {
            return "perfect";
        }
        return divisorSum > n ? "abundant" : "deficient";
    }

    static void check(long n) {
        if (n <= 0) {
            System.out.println(n + " -> not a positive integer, skipped");
            return;
        }
        List<Long> divisors = properDivisors(n);
        long divisorSum = sum(divisors);
        StringBuilder line = new StringBuilder();
        line.append(n).append(" -> proper divisors: ");
        if (divisors.isEmpty()) {
            line.append("(none)");
        } else {
            for (int i = 0; i < divisors.size(); i++) {
                if (i > 0) {
                    line.append(" + ");
                }
                line.append(divisors.get(i));
            }
        }
        line.append(" = ").append(divisorSum)
            .append(" -> ").append(classify(n, divisorSum));
        System.out.println(line);
    }

    public static void main(String[] args) {
        long[] numbers;
        if (args.length == 0) {
            numbers = new long[] {6, 28, 12, 16, 496};
            System.out.println("No numbers given, checking a demo set:");
        } else {
            numbers = new long[args.length];
            for (int i = 0; i < args.length; i++) {
                try {
                    numbers[i] = Long.parseLong(args[i]);
                } catch (NumberFormatException e) {
                    System.out.println("'" + args[i] + "' is not a valid integer, skipped");
                    numbers[i] = 0;
                }
            }
        }
        for (long n : numbers) {
            if (n != 0) {
                check(n);
            }
        }
    }
}
