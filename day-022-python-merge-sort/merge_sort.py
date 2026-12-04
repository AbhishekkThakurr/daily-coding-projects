"""
Merge Sort
----------
Sorts a list of integers in ascending order using merge sort, a
divide-and-conquer algorithm:

1. Divide: split the list into two halves.
2. Conquer: sort each half (by applying merge sort to it again).
3. Combine: merge the two sorted halves into one sorted list by
   repeatedly taking the smaller of the two front elements.

A list with zero or one element is already sorted — that is the
base case that stops the recursion.

Merge sort always takes O(n log n) time, whatever the input order,
which makes it more predictable than the simple quadratic sorts.

Usage:
    python3 merge_sort.py 38 27 43 3 9 82 10
    python3 merge_sort.py --verbose 38 27 43 3 9 82 10
    python3 merge_sort.py            # then type the numbers
"""

import sys


def merge(left, right):
    """Merge two sorted lists into one sorted list."""
    merged = []
    i = j = 0
    # Take the smaller front element until one list runs out.
    while i < len(left) and j < len(right):
        if left[i] <= right[j]:
            merged.append(left[i])
            i += 1
        else:
            merged.append(right[j])
            j += 1
    # Whatever is left in either list is already in order.
    merged.extend(left[i:])
    merged.extend(right[j:])
    return merged


def merge_sort(numbers, verbose=False, depth=0):
    """Return a new list with the numbers sorted in ascending order."""
    if len(numbers) <= 1:
        return list(numbers)
    mid = len(numbers) // 2
    left = merge_sort(numbers[:mid], verbose, depth + 1)
    right = merge_sort(numbers[mid:], verbose, depth + 1)
    result = merge(left, right)
    if verbose:
        indent = "  " * depth
        print(f"{indent}merge({left}, {right}) -> {result}")
    return result


def main(argv):
    verbose = "--verbose" in argv
    args = [a for a in argv if a != "--verbose"]

    if args:
        try:
            numbers = [int(a) for a in args]
        except ValueError:
            print("Please give whole numbers only, e.g. 38 27 43 3",
                  file=sys.stderr)
            return 1
    else:
        raw = input("Enter numbers separated by spaces: ").strip()
        if not raw:
            print("No numbers given.", file=sys.stderr)
            return 1
        try:
            numbers = [int(part) for part in raw.split()]
        except ValueError:
            print("Please give whole numbers only, e.g. 38 27 43 3",
                  file=sys.stderr)
            return 1

    print("Before sorting:", " ".join(str(n) for n in numbers))
    sorted_numbers = merge_sort(numbers, verbose=verbose)
    print("After sorting: ", " ".join(str(n) for n in sorted_numbers))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
