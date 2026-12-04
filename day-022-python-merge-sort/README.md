# Merge Sort (Python)

Sorts a list of integers in ascending order using merge sort, a
divide-and-conquer algorithm: split the list into two halves, sort
each half by applying merge sort to it again, then merge the two
sorted halves by repeatedly taking the smaller of the two front
elements. A list with zero or one element is already sorted — that
is the base case that stops the recursion.

Merge sort always takes O(n log n) time, whatever the input order,
which makes it more predictable than the simple quadratic sorts
(bubble, selection, insertion).

You can give the numbers as command-line arguments, add `--verbose`
to watch every merge happen, or run it with no arguments and type
the numbers when asked.

## Concepts

- Divide and conquer: split, recurse, combine
- Recursion with a base case (`len(numbers) <= 1`)
- Merging two sorted lists with two index pointers (`i` and `j`)
- List slicing (`numbers[:mid]`, `numbers[mid:]`) and `extend`
- `sys.argv` parsing with a `--verbose` flag, typed input as a fallback

## How to run

```bash
python3 merge_sort.py 38 27 43 3 9 82 10
python3 merge_sort.py --verbose 38 27 43 3 9 82 10
python3 merge_sort.py            # then type the numbers
```

## Sample run

```
$ python3 merge_sort.py 38 27 43 3 9 82 10
Before sorting: 38 27 43 3 9 82 10
After sorting:  3 9 10 27 38 43 82
```

The `--verbose` flag shows each merge step:

```
$ python3 merge_sort.py --verbose 38 27 43 3 9 82 10
Before sorting: 38 27 43 3 9 82 10
    merge([27], [43]) -> [27, 43]
  merge([38], [27, 43]) -> [27, 38, 43]
    merge([3], [9]) -> [3, 9]
    merge([82], [10]) -> [10, 82]
  merge([3, 9], [10, 82]) -> [3, 9, 10, 82]
merge([27, 38, 43], [3, 9, 10, 82]) -> [3, 9, 10, 27, 38, 43, 82]
After sorting:  3 9 10 27 38 43 82
```

Negative numbers work too:

```
$ python3 merge_sort.py -5 0 -1 42 7
Before sorting: -5 0 -1 42 7
After sorting:  -5 -1 0 7 42
```
