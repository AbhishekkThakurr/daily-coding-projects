#!/usr/bin/env python3
"""Dijkstra's Shortest Path (Python).

Finds the cheapest route between two cities in a weighted graph, where
each edge weight is the travel cost (say, hours) between two cities.
Unlike plain BFS, which only counts hops, Dijkstra always expands the
unvisited city with the smallest known total cost first, using a
priority queue (heapq). A predecessor map lets us rebuild the route.

Usage:
    python3 dijkstra_shortest_path.py            # Delhi -> Chennai demo
    python3 dijkstra_shortest_path.py Delhi Pune # any two cities
"""

import argparse
import heapq
import sys

# Undirected graph: city -> list of (neighbour, cost in hours).
GRAPH = {
    "Delhi": [("Jaipur", 5), ("Lucknow", 8), ("Chandigarh", 4)],
    "Chandigarh": [("Delhi", 4), ("Jaipur", 9)],
    "Jaipur": [("Delhi", 5), ("Chandigarh", 9), ("Ahmedabad", 10), ("Indore", 8)],
    "Lucknow": [("Delhi", 8), ("Patna", 9), ("Indore", 12)],
    "Patna": [("Lucknow", 9), ("Kolkata", 10)],
    "Ahmedabad": [("Jaipur", 10), ("Mumbai", 9), ("Indore", 6)],
    "Indore": [("Jaipur", 8), ("Lucknow", 12), ("Ahmedabad", 6), ("Nagpur", 7), ("Pune", 9)],
    "Mumbai": [("Ahmedabad", 9), ("Pune", 4), ("Hyderabad", 12)],
    "Pune": [("Mumbai", 4), ("Indore", 9), ("Hyderabad", 8), ("Bengaluru", 13)],
    "Nagpur": [("Indore", 7), ("Hyderabad", 8), ("Kolkata", 14)],
    "Kolkata": [("Patna", 10), ("Nagpur", 14), ("Chennai", 20)],
    "Hyderabad": [("Mumbai", 12), ("Pune", 8), ("Nagpur", 8), ("Bengaluru", 9), ("Chennai", 11)],
    "Bengaluru": [("Pune", 13), ("Hyderabad", 9), ("Chennai", 6)],
    "Chennai": [("Kolkata", 20), ("Hyderabad", 11), ("Bengaluru", 6)],
}


def dijkstra(graph, start, goal):
    """Return (total_cost, path) for the cheapest start->goal route.

    Returns (None, []) if the goal cannot be reached.
    """
    dist = {start: 0}
    prev = {}
    visited = set()
    heap = [(0, start)]  # (cost so far, city); heapq pops the smallest cost

    while heap:
        cost, city = heapq.heappop(heap)
        if city in visited:
            continue  # a cheaper entry for this city was already processed
        visited.add(city)
        if city == goal:
            break
        for neighbour, weight in graph.get(city, []):
            new_cost = cost + weight
            if neighbour not in dist or new_cost < dist[neighbour]:
                dist[neighbour] = new_cost
                prev[neighbour] = city
                heapq.heappush(heap, (new_cost, neighbour))

    if goal not in dist:
        return None, []

    path = [goal]
    while path[-1] != start:
        path.append(prev[path[-1]])
    path.reverse()
    return dist[goal], path


def main(argv=None):
    parser = argparse.ArgumentParser(description="Cheapest route between two cities (Dijkstra).")
    parser.add_argument("start", nargs="?", default="Delhi", help="start city (default: Delhi)")
    parser.add_argument("goal", nargs="?", default="Chennai", help="goal city (default: Chennai)")
    args = parser.parse_args(argv)

    for city in (args.start, args.goal):
        if city not in GRAPH:
            print(f"Unknown city: {city}")
            print("Known cities:", ", ".join(sorted(GRAPH)))
            return 1

    cost, path = dijkstra(GRAPH, args.start, args.goal)
    if cost is None:
        print(f"No route from {args.start} to {args.goal}.")
        return 1

    print(f"Cheapest route from {args.start} to {args.goal}:")
    legs = []
    for a, b in zip(path, path[1:]):
        weight = dict(GRAPH[a])[b]
        legs.append(f"{a} -({weight}h)-> {b}")
    print("  " + "\n  ".join(legs))
    print(f"Total cost: {cost} hours across {len(path) - 1} legs.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
