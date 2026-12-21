# Binary Tree Traversal (Java)

Day 39 of my daily coding projects.

Builds a Binary Search Tree (BST) from the given numbers and prints it in all four traversal orders.

## Concepts

- Binary Search Tree property: left child < node < right child
- Recursion for insert and for depth-first traversals
- Inorder (Left-Root-Right) — prints a BST in sorted order
- Preorder (Root-Left-Right) — useful for copying/serialising a tree
- Postorder (Left-Right-Root) — useful for deleting a tree bottom-up
- Level order (breadth-first) using a `Queue` (`ArrayDeque`)
- Command-line arguments with `Integer.parseInt` and validation

## How to run

```bash
javac BinaryTreeTraversal.java
java BinaryTreeTraversal                 # default tree
java BinaryTreeTraversal 10 5 15 3 7     # your own numbers
```

## Sample run

```
$ java BinaryTreeTraversal
Inserted: 50 30 70 20 40 60 80
Inorder   (Left-Root-Right): 20 30 40 50 60 70 80
Preorder  (Root-Left-Right): 50 30 20 40 70 60 80
Postorder (Left-Right-Root): 20 40 30 60 80 70 50
Level order (breadth-first): 50 30 70 20 40 60 80
```
