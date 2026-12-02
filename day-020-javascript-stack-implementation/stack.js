// Stack Implementation
// A stack follows LIFO (Last In, First Out): the last item pushed is the
// first one popped - like a stack of plates, you take from the top.
// This file implements a Stack class on top of a JavaScript array and
// demonstrates every operation.
//
// Usage:
//   node stack.js                (runs the built-in demonstration)
//   node stack.js push:5 push:9 pop peek   (runs your own operations)

class Stack {
    constructor() {
        this.items = [];
    }

    // Add an item to the top of the stack.
    push(item) {
        this.items.push(item);
    }

    // Remove and return the top item. Popping an empty stack is an error,
    // called "stack underflow".
    pop() {
        if (this.isEmpty()) {
            throw new Error("Stack underflow: cannot pop from an empty stack.");
        }
        return this.items.pop();
    }

    // Return the top item without removing it.
    peek() {
        if (this.isEmpty()) {
            throw new Error("Stack underflow: cannot peek into an empty stack.");
        }
        return this.items[this.items.length - 1];
    }

    isEmpty() {
        return this.items.length === 0;
    }

    size() {
        return this.items.length;
    }

    // Show the stack with the top on the left.
    print() {
        if (this.isEmpty()) {
            return "Stack is empty.";
        }
        return "Top -> " + [...this.items].reverse().join(" | ");
    }
}

function demo() {
    const stack = new Stack();
    console.log("Pushing 10, 20, 30 onto the stack...");
    stack.push(10);
    stack.push(20);
    stack.push(30);
    console.log(stack.print());
    console.log("Top item (peek): " + stack.peek());
    console.log("Stack size: " + stack.size());
    console.log("Popped: " + stack.pop());
    console.log("Popped: " + stack.pop());
    console.log(stack.print());
    console.log("Popped: " + stack.pop());
    console.log(stack.print());
    console.log("Is the stack empty? " + stack.isEmpty());

    // Trying to pop once more must raise the underflow error.
    try {
        stack.pop();
    } catch (error) {
        console.log("Trying to pop again: " + error.message);
    }
}

function runOperations(ops) {
    const stack = new Stack();
    for (const op of ops) {
        if (op.startsWith("push:")) {
            const value = op.slice(5);
            stack.push(value);
            console.log("Pushed " + value);
        } else if (op === "pop") {
            console.log("Popped: " + stack.pop());
        } else if (op === "peek") {
            console.log("Top item (peek): " + stack.peek());
        } else if (op === "size") {
            console.log("Stack size: " + stack.size());
        } else if (op === "print") {
            console.log(stack.print());
        } else {
            console.log('Unknown operation "' + op + '". Use push:<value>, pop, peek, size or print.');
        }
    }
    console.log(stack.print());
}

try {
    const args = process.argv.slice(2);
    if (args.length === 0) {
        demo();
    } else {
        runOperations(args);
    }
} catch (error) {
    console.log(error.message);
    process.exitCode = 1;
}
