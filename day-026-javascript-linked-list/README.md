# Linked List Implementation (JavaScript)

A singly linked list built from scratch — each node holds a value and a
pointer to the next node. No arrays are used for storage; the list grows
and shrinks by re-linking nodes.

## What it does

`linked_list.js` defines a `Node` class and a `LinkedList` class with:

| Method | What it does | Time |
| --- | --- | --- |
| `append(value)` | Add a value at the end | O(n) — walks to the tail |
| `prepend(value)` | Add a value at the front | O(1) |
| `insertAt(index, value)` | Insert at a 0-based index | O(n) |
| `delete(value)` | Remove the first node with this value | O(n) |
| `search(value)` | Return the index of a value, or -1 | O(n) |
| `reverse()` | Flip every `next` pointer in place | O(n) |
| `size()` | Number of nodes | O(1) — tracked on every change |
| `toArray()` / `print()` | List contents as an array / `a -> b -> null` | O(n) |

`insertAt` throws a `RangeError` for an out-of-bounds index, and `delete`
returns `false` when the value is not in the list.

## Concepts

- Classes and objects (`Node`, `LinkedList`)
- Pointers/references — a node only knows its `next` neighbour
- Traversal with a `while (current)` loop
- In-place reversal with three pointers (`prev`, `current`, `next`)
- Why `prepend` is O(1) but `append` is O(n) in a singly linked list
- Error handling with `throw` / `RangeError`

## How to run

```bash
node linked_list.js
```

No arguments are needed — the file runs a demo that builds a list,
inserts, searches, deletes, and reverses it.

## Sample run

```
$ node linked_list.js
After append(10, 20, 30) and prepend(5):
5 -> 10 -> 20 -> 30 -> null
After insertAt(2, 15):
5 -> 10 -> 15 -> 20 -> 30 -> null
search(20) = 3
search(99) = -1
size() = 5
After delete(15):
5 -> 10 -> 20 -> 30 -> null
After reverse():
30 -> 20 -> 10 -> 5 -> null
```
