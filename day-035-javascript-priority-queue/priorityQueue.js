// Priority Queue (Min-Heap) — Day 35
// The item with the SMALLEST priority number comes out first
// (priority 1 = most urgent). Internally it is a binary heap stored
// in a plain array: the children of index i live at 2i+1 and 2i+2,
// and the parent of index i lives at floor((i-1)/2). That layout is
// what makes enqueue and dequeue O(log n) instead of O(n).

class PriorityQueue {
  constructor() {
    this.heap = []; // each element: { value, priority }
  }

  get size() {
    return this.heap.length;
  }

  isEmpty() {
    return this.heap.length === 0;
  }

  // Look at the most urgent item without removing it.
  peek() {
    if (this.isEmpty()) throw new Error("peek from empty priority queue");
    return this.heap[0];
  }

  enqueue(value, priority) {
    if (typeof priority !== "number" || Number.isNaN(priority)) {
      throw new TypeError("priority must be a number");
    }
    this.heap.push({ value, priority });
    this.#bubbleUp(this.heap.length - 1);
  }

  dequeue() {
    if (this.isEmpty()) throw new Error("dequeue from empty priority queue");
    const top = this.heap[0];
    const last = this.heap.pop();
    if (!this.isEmpty()) {
      this.heap[0] = last; // move last item to the root...
      this.#sinkDown(0);   // ...then let it sink to its right level
    }
    return top;
  }

  // After inserting at the end, swap upward while the new item is
  // more urgent than its parent.
  #bubbleUp(index) {
    while (index > 0) {
      const parent = Math.floor((index - 1) / 2);
      if (this.heap[parent].priority <= this.heap[index].priority) break;
      [this.heap[parent], this.heap[index]] =
        [this.heap[index], this.heap[parent]];
      index = parent;
    }
  }

  // After replacing the root, swap downward with the more urgent
  // child until the heap property holds again.
  #sinkDown(index) {
    const n = this.heap.length;
    for (;;) {
      const left = 2 * index + 1;
      const right = 2 * index + 2;
      let smallest = index;
      if (left < n && this.heap[left].priority < this.heap[smallest].priority) {
        smallest = left;
      }
      if (right < n && this.heap[right].priority < this.heap[smallest].priority) {
        smallest = right;
      }
      if (smallest === index) break;
      [this.heap[index], this.heap[smallest]] =
        [this.heap[smallest], this.heap[index]];
      index = smallest;
    }
  }
}

function main() {
  // Hospital triage: lower number = treated sooner.
  const triage = new PriorityQueue();
  const patients = [
    ["Rahul (sprained ankle)", 4],
    ["Priya (high fever)", 2],
    ["Aman (chest pain)", 1],
    ["Sneha (routine checkup)", 5],
    ["Karan (fractured arm)", 3],
  ];

  console.log("Patients arriving:");
  for (const [name, priority] of patients) {
    triage.enqueue(name, priority);
    console.log(`  priority ${priority}: ${name}`);
  }

  console.log(`\nWaiting: ${triage.size}, next up: ${triage.peek().value}`);

  console.log("\nTreatment order (most urgent first):");
  let order = 1;
  while (!triage.isEmpty()) {
    const { value, priority } = triage.dequeue();
    console.log(`  ${order++}. [priority ${priority}] ${value}`);
  }

  // Error handling demo.
  try {
    triage.dequeue();
  } catch (err) {
    console.log(`\nEmpty queue handled: ${err.message}`);
  }
}

if (require.main === module) {
  main();
}

module.exports = { PriorityQueue };
