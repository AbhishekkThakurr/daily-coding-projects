/**
 * Harshad Number Checker
 *
 * A Harshad number (also called a Niven number) is a positive integer
 * that is divisible by the sum of its own digits.
 * Example: 18 -> digit sum 1 + 8 = 9, and 18 / 9 = 2, so 18 is Harshad.
 * Example: 19 -> digit sum 1 + 9 = 10, and 19 % 10 != 0, so it is not.
 *
 * Usage:
 *   java HarshadNumberChecker            -> checks a built-in demo set
 *   java HarshadNumberChecker 18 19 21   -> checks the numbers you pass
 */
public class HarshadNumberChecker {

    /** Returns the sum of the decimal digits of a non-negative number. */
    static long digitSum(long n) {
        long sum = 0;
        while (n > 0) {
            sum += n % 10;   // last digit
            n /= 10;         // drop the last digit
        }
        return sum;
    }

    /** A number is Harshad when it is positive and divisible by its digit sum. */
    static boolean isHarshad(long n) {
        if (n <= 0) {
            return false;
        }
        long sum = digitSum(n);
        return sum != 0 && n % sum == 0;
    }

    /** Prints one result line for a single number. */
    static void check(long n) {
        if (n <= 0) {
            System.out.println(n + " -> not a positive number, skipped");
            return;
        }
        long sum = digitSum(n);
        if (isHarshad(n)) {
            System.out.println(n + " -> digit sum " + sum + ", "
                    + n + " / " + sum + " = " + (n / sum) + " -> Harshad");
        } else {
            System.out.println(n + " -> digit sum " + sum + ", "
                    + n + " % " + sum + " = " + (n % sum) + " -> not Harshad");
        }
    }

    public static void main(String[] args) {
        if (args.length == 0) {
            System.out.println("No numbers given, checking a demo set:");
            long[] demo = {18, 19, 21, 100, 1729};
            for (long n : demo) {
                check(n);
            }
            return;
        }

        for (String arg : args) {
            try {
                check(Long.parseLong(arg));
            } catch (NumberFormatException e) {
                System.out.println(arg + " -> not a valid whole number, skipped");
            }
        }
    }
}
