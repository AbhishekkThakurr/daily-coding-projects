import java.util.Arrays;

/**
 * Counting Sort: sorts non-negative integers by counting how many times
 * each value appears, then writing values back in order.
 * Time O(n + k), space O(k), where k is the maximum value.
 */
public class CountingSort {

    public static int[] countingSort(int[] arr) {
        if (arr.length == 0) {
            return new int[0];
        }
        int max = arr[0];
        for (int value : arr) {
            if (value < 0) {
                throw new IllegalArgumentException("Counting sort here needs non-negative values: " + value);
            }
            if (value > max) {
                max = value;
            }
        }
        int[] count = new int[max + 1];
        for (int value : arr) {
            count[value]++;
        }
        int[] sorted = new int[arr.length];
        int index = 0;
        for (int value = 0; value <= max; value++) {
            while (count[value] > 0) {
                sorted[index++] = value;
                count[value]--;
            }
        }
        return sorted;
    }

    public static void main(String[] args) {
        int[] input;
        if (args.length > 0) {
            input = new int[args.length];
            for (int i = 0; i < args.length; i++) {
                input[i] = Integer.parseInt(args[i]);
            }
        } else {
            input = new int[] {4, 2, 2, 8, 3, 3, 1};
        }
        System.out.println("Input : " + Arrays.toString(input));
        System.out.println("Sorted: " + Arrays.toString(countingSort(input)));
    }
}
