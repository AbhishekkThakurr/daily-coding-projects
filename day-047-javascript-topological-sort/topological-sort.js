// Topological Sort (Kahn's algorithm)
// Orders tasks so every prerequisite comes before the task that needs it.
// Works only on a Directed Acyclic Graph (DAG); a cycle means no valid order.

function topologicalSort(nodes, edges) {
  const adjacency = new Map(nodes.map((node) => [node, []]));
  const indegree = new Map(nodes.map((node) => [node, 0]));

  for (const [from, to] of edges) {
    if (!adjacency.has(from) || !adjacency.has(to)) {
      throw new Error(`Unknown node in edge ${from} -> ${to}`);
    }
    adjacency.get(from).push(to);
    indegree.set(to, indegree.get(to) + 1);
  }

  // Start with every node that has no prerequisites.
  const queue = nodes.filter((node) => indegree.get(node) === 0);
  const order = [];

  while (queue.length > 0) {
    const node = queue.shift();
    order.push(node);
    for (const next of adjacency.get(node)) {
      indegree.set(next, indegree.get(next) - 1);
      if (indegree.get(next) === 0) queue.push(next);
    }
  }

  // If some nodes never reached indegree 0, they sit on a cycle.
  return order.length === nodes.length ? order : null;
}

function printOrder(title, nodes, edges) {
  console.log(title);
  const order = topologicalSort(nodes, edges);
  if (order === null) {
    console.log("  No valid order: the graph contains a cycle.");
  } else {
    console.log(`  ${order.join(" -> ")}`);
  }
}

// Course prerequisites: an edge A -> B means "take A before B".
const courses = [
  "Programming Basics",
  "Data Structures",
  "Algorithms",
  "Databases",
  "Operating Systems",
  "Compiler Design",
];
const prerequisites = [
  ["Programming Basics", "Data Structures"],
  ["Programming Basics", "Databases"],
  ["Data Structures", "Algorithms"],
  ["Data Structures", "Operating Systems"],
  ["Algorithms", "Compiler Design"],
  ["Operating Systems", "Compiler Design"],
];
printOrder("Course order (prerequisites first):", courses, prerequisites);

// A cyclic example: A needs B, B needs C, C needs A.
printOrder(
  "Cyclic example:",
  ["A", "B", "C"],
  [
    ["A", "B"],
    ["B", "C"],
    ["C", "A"],
  ]
);
