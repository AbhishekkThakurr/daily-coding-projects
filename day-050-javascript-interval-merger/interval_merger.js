// Day 50 - Interval Merger (JavaScript)
// Merge overlapping [start, end] intervals into the smallest set of
// non-overlapping intervals that covers the same range.
//
// Usage:
//   node interval_merger.js "1-3,2-6,8-10,15-18"
//   node interval_merger.js            (runs a built-in demo)

function mergeIntervals(intervals) {
  if (intervals.length === 0) return [];

  // Sort by start (then end) so overlaps always sit next to each other.
  const sorted = [...intervals].sort((a, b) => a[0] - b[0] || a[1] - b[1]);
  const merged = [sorted[0].slice()];

  for (let i = 1; i < sorted.length; i++) {
    const [start, end] = sorted[i];
    const last = merged[merged.length - 1];
    if (start <= last[1]) {
      // Overlaps (or touches) the previous interval: stretch it if needed.
      last[1] = Math.max(last[1], end);
    } else {
      merged.push([start, end]);
    }
  }
  return merged;
}

function parseIntervals(text) {
  return text.split(",").map((part) => {
    const pieces = part.trim().split("-").map(Number);
    if (pieces.length !== 2 || pieces.some(Number.isNaN)) {
      throw new Error(`Invalid interval "${part.trim()}" - expected start-end`);
    }
    const [start, end] = pieces;
    if (end < start) {
      throw new Error(`Invalid interval "${part.trim()}" - end is before start`);
    }
    return [start, end];
  });
}

function format(intervals) {
  return intervals.map(([s, e]) => `[${s}, ${e}]`).join(", ");
}

function main() {
  const input = process.argv[2];
  const intervals = input
    ? parseIntervals(input)
    : [[1, 3], [2, 6], [8, 10], [15, 18], [17, 20], [25, 25]];

  console.log(`Input : ${format(intervals)}`);
  console.log(`Merged: ${format(mergeIntervals(intervals))}`);
}

try {
  main();
} catch (err) {
  console.error(`Error: ${err.message}`);
  process.exit(1);
}
