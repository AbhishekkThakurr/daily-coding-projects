# Dijkstra's Shortest Path (Python)

Finds the cheapest route between two cities in a weighted graph, where
each edge weight is the travel cost in hours. Unlike plain BFS, which
only counts hops, Dijkstra always expands the unvisited city with the
smallest known total cost first. A predecessor map records how each
city was reached, so the full route can be rebuilt at the end.

## Concepts

- Weighted graph as a dict of adjacency lists: `city -> [(neighbour, cost)]`
- `heapq` priority queue of `(cost, city)` pairs, always popping the cheapest
- Relaxation: updating a neighbour when a cheaper route to it is found
- Predecessor map + reverse walk to reconstruct the path
- `argparse` positional arguments with defaults, exit code 1 on bad input

## How to run

```bash
python3 dijkstra_shortest_path.py             # Delhi -> Chennai demo
python3 dijkstra_shortest_path.py Delhi Pune  # any two known cities
```

## Sample run

```text
$ python3 dijkstra_shortest_path.py
Cheapest route from Delhi to Chennai:
  Delhi -(5h)-> Jaipur
  Jaipur -(8h)-> Indore
  Indore -(7h)-> Nagpur
  Nagpur -(8h)-> Hyderabad
  Hyderabad -(11h)-> Chennai
Total cost: 39 hours across 5 legs.

$ python3 dijkstra_shortest_path.py Delhi Pune
Cheapest route from Delhi to Pune:
  Delhi -(5h)-> Jaipur
  Jaipur -(8h)-> Indore
  Indore -(9h)-> Pune
Total cost: 22 hours across 3 legs.
```
