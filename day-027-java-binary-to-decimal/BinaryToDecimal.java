/**
 * Binary to Decimal Converter (Day 27 - Java)
 *
 * Converts a binary number (given as a string of 0s and 1s) to its
 * decimal value using positional weights: each bit is multiplied by
 * 2 raised to its position from the right, starting at 0.
 *
 * Usage:
 *   java BinaryToDecimal            -> built-in demo
 *   java BinaryToDecimal 1011       -> convert your own binary number
 */
public class BinaryToDecimal {

    /**
     * Converts a binary string to decimal.
     *
     * @throws IllegalArgumentException if the string is empty or
     *         contains any character other than '0' and '1'
     */
    public static long binaryToDecimal(String binary) {
        if (binary == null || binary.isEmpty()) {
            throw new IllegalArgumentException("Binary number must not be empty.");
        }

        long decimal = 0;
        long weight = 1; // 2^0 for the rightmost bit, doubling each step left

        for (int i = binary.length() - 1; i >= 0; i--) {
            char bit = binary.charAt(i);
            if (bit != '0' && bit != '1') {
                throw new IllegalArgumentException(
                        "Invalid binary digit '" + bit + "' in \"" + binary + "\". Only 0 and 1 are allowed.");
            }
            if (bit == '1') {
                decimal += weight;
            }
            weight *= 2;
        }
        return decimal;
    }

    private static void convertAndPrint(String binary) {
        try {
            long decimal = binaryToDecimal(binary);
            // Cross-check with the standard library.
            long check = Long.parseLong(binary, 2);
            System.out.printf("%-12s -> %d  (Long.parseLong check: %d)%n", binary, decimal, check);
        } catch (IllegalArgumentException e) {
            System.out.printf("%-12s -> Error: %s%n", binary, e.getMessage());
        }
    }

    public static void main(String[] args) {
        System.out.println("=== Binary to Decimal Converter ===");

        if (args.length > 0) {
            for (String arg : args) {
                convertAndPrint(arg);
            }
            return;
        }

        String[] demo = {"0", "1", "1010", "1111", "100000", "101101", "10201"};
        for (String binary : demo) {
            convertAndPrint(binary);
        }
    }
}
