# Stack Implementation (JavaScript)

Implements the **stack** data structure — LIFO (Last In, First Out) — as a
class on top of a JavaScript array, with every operation demonstrated.

## What it does

- **`push(item)`** adds an item to the top of the stack.
- **`pop()`** removes and returns the top item. Popping an empty stack
  throws a "stack underflow" error.
- **`peek()`** returns the top item without removing it.
- **`isEmpty()`** and **`size()`** report the stack's state.
- **`print()`** shows the stack with the top on the left.
- With no arguments it runs a built-in demonstration: push 10, 20, 30,
  peek, pop everything, then show the underflow error.
- With arguments it runs your own operations, e.g.
  `node stack.js push:5 push:9 pop peek`.

## Concepts used

- Classes and methods (`constructor`, `this`)
- Arrays as the storage (`push`, `pop`, `length`, spread + `reverse`)
- LIFO (Last In, First Out) principle
- `throw` / `try-catch` for the stack-underflow error
- `process.argv` to read operations from the command line

## How to run

Built-in demonstration:

```bash
node stack.js
```

Your own operations:

```bash
node stack.js push:5 push:9 push:12 pop peek size print
```

## Sample run

```text
$ node stack.js
Pushing 10, 20, 30 onto the stack...
Top -> 30 | 20 | 10
Top item (peek): 30
Stack size: 3
Popped: 30
Popped: 20
Top -> 10
Popped: 10
Stack is empty.
Is the stack empty? true
Trying to pop again: Stack underflow: cannot pop from an empty stack.
```

```text
$ node stack.js push:5 push:9 push:12 pop peek size print
Pushed 5
Pushed 9
Pushed 12
Popped: 12
Top item (peek): 9
Stack size: 2
Top -> 9 | 5
Top -> 9 | 5
```
