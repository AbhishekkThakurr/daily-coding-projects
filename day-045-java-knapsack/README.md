# Day 45 — 0/1 Knapsack (Java)

Pick the most valuable subset of items that fits in a bag of fixed
capacity, where each item can be taken at most once (the "0/1" choice).

## Concepts

- Dynamic programming table `dp[i][w]` = best value using the first
  `i` items with capacity `w`
- For every item: compare **skip it** (`dp[i-1][w]`) vs **take it**
  (`dp[i-1][w - weight] + value`) and keep the larger
- Tracing back through the table to recover which items were chosen
- Command-line args with `weight:value` parsing and input validation

## How to run

```bash
javac Knapsack.java
java Knapsack                      # built-in example
java Knapsack 7 1:1 3:4 4:5 5:7    # capacity 7, then weight:value pairs
```

## Sample run

```
$ java Knapsack
Capacity: 10
Items (weight:value):
  item 1: 2:3
  item 2: 3:4
  item 3: 4:5
  item 4: 5:6
Maximum value: 13
Chosen items: item 1 item 2 item 4
Total weight used: 10 / 10
```

```
$ java Knapsack 7 1:1 3:4 4:5 5:7
Capacity: 7
Items (weight:value):
  item 1: 1:1
  item 2: 3:4
  item 3: 4:5
  item 4: 5:7
Maximum value: 9
Chosen items: item 2 item 3
Total weight used: 7 / 7
```
