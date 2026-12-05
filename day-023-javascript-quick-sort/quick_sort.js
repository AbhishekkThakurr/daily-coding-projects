// Quick Sort (JavaScript)
// Sorts a list of integers in ascending order using quick sort:
// pick a pivot element, partition the array so every element smaller
// than the pivot sits on its left and every larger element on its
// right, then apply quick sort again to each side. The pivot ends up
// in its final sorted position after every partition step, which is
// why no merging is needed afterwards (unlike merge sort).
//
// This version uses the Lomuto partition scheme with the last element
// as the pivot, and sorts the array in place.
//
// Usage:
//   node quick_sort.js 10 7 8 9 1 5
//   node quick_sort.js            (asks you to type the numbers)

"use strict";

const readline = require("readline");

// Swap the elements at positions i and j.
function swap(arr, i, j) {
  const temp = arr[i];
  arr[i] = arr[j];
  arr[j] = temp;
}

// Lomuto partition: place arr[high] (the pivot) at its correct sorted
// position, with all smaller elements to its left and all larger ones
// to its right. Returns the pivot's final index.
function partition(arr, low, high) {
  const pivot = arr[high];
  let i = low - 1; // index of the last element smaller than the pivot

  for (let j = low; j < high; j++) {
    if (arr[j] < pivot) {
      i++;
      swap(arr, i, j);
    }
  }
  swap(arr, i + 1, high); // pivot goes just after the smaller elements
  return i + 1;
}

// Recursive quick sort over the slice arr[low..high].
function quickSort(arr, low, high) {
  if (low < high) {
    const pivotIndex = partition(arr, low, high);
    quickSort(arr, low, pivotIndex - 1); // sort the left side
    quickSort(arr, pivotIndex + 1, high); // sort the right side
  }
  return arr;
}

function sortAndPrint(numbers) {
  console.log("Original array: [" + numbers.join(", ") + "]");
  quickSort(numbers, 0, numbers.length - 1);
  console.log("Sorted array:   [" + numbers.join(", ") + "]");
}

const args = process.argv.slice(2);

if (args.length > 0) {
  const numbers = args.map(Number);
  if (numbers.some(Number.isNaN)) {
    console.log("Please enter integers only.");
    process.exit(1);
  }
  sortAndPrint(numbers);
} else {
  const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
  });
  rl.question("Enter integers separated by spaces: ", (line) => {
    const numbers = line.trim().split(/\s+/).filter(Boolean).map(Number);
    if (numbers.length === 0 || numbers.some(Number.isNaN)) {
      console.log("Please enter integers only.");
    } else {
      sortAndPrint(numbers);
    }
    rl.close();
  });
}
