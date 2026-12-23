// Graph BFS Traversal (JavaScript)
// Breadth-First Search on an undirected graph using an adjacency list.
// BFS explores level by level with a queue, so the first time it reaches
// a node is via a shortest path (fewest edges) from the start.

class Graph {
  #adjacency = new Map();

  addVertex(vertex) {
    if (!this.#adjacency.has(vertex)) this.#adjacency.set(vertex, []);
  }

  addEdge(a, b) {
    this.addVertex(a);
    this.addVertex(b);
    this.#adjacency.get(a).push(b);
    this.#adjacency.get(b).push(a);
  }

  neighbours(vertex) {
    return this.#adjacency.get(vertex) ?? [];
  }

  // Returns { order, distance, parent } for a BFS starting at `start`.
  bfs(start) {
    if (!this.#adjacency.has(start)) {
      throw new Error(`unknown start vertex: ${start}`);
    }
    const visited = new Set([start]);
    const distance = new Map([[start, 0]]);
    const parent = new Map([[start, null]]);
    const order = [];
    const queue = [start];
    let head = 0; // index pointer instead of shift(), which is O(n)

    while (head < queue.length) {
      const vertex = queue[head++];
      order.push(vertex);
      for (const next of this.neighbours(vertex)) {
        if (!visited.has(next)) {
          visited.add(next);
          distance.set(next, distance.get(vertex) + 1);
          parent.set(next, vertex);
          queue.push(next);
        }
      }
    }
    return { order, distance, parent };
  }

  shortestPath(start, target) {
    const { distance, parent } = this.bfs(start);
    if (!distance.has(target)) return null;
    const path = [];
    let current = target;
    while (current !== null) {
      path.push(current);
      current = parent.get(current);
    }
    return path.reverse();
  }
}

function buildDemoGraph() {
  const graph = new Graph();
  const edges = [
    ['A', 'B'], ['A', 'C'],
    ['B', 'D'], ['B', 'E'],
    ['C', 'F'],
    ['D', 'G'],
    ['E', 'G'], ['E', 'H'],
    ['F', 'H'],
  ];
  for (const [a, b] of edges) graph.addEdge(a, b);
  graph.addVertex('I'); // isolated vertex, unreachable from A
  return graph;
}

function main() {
  const start = (process.argv[2] || 'A').toUpperCase();
  const target = (process.argv[3] || 'H').toUpperCase();
  const graph = buildDemoGraph();

  let result;
  try {
    result = graph.bfs(start);
  } catch (err) {
    console.error(err.message);
    process.exit(1);
  }

  console.log(`BFS from ${start}`);
  console.log(`visit order: ${result.order.join(' -> ')}`);
  console.log('distances:');
  for (const vertex of result.order) {
    console.log(`  ${vertex}: ${result.distance.get(vertex)}`);
  }

  const path = graph.shortestPath(start, target);
  if (path) {
    console.log(`shortest path ${start} to ${target}: ${path.join(' -> ')} (${path.length - 1} edges)`);
  } else {
    console.log(`no path from ${start} to ${target}`);
  }
}

main();
