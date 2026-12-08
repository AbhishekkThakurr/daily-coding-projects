// Linked List Implementation (Singly Linked List)
// Run: node linked_list.js
//      node linked_list.js --demo reverse

class Node {
    constructor(value) {
        this.value = value;
        this.next = null;
    }
}

class LinkedList {
    constructor() {
        this.head = null;
        this.length = 0;
    }

    // Add a value at the end — O(n) because we walk to the tail.
    append(value) {
        const node = new Node(value);
        if (!this.head) {
            this.head = node;
        } else {
            let current = this.head;
            while (current.next) current = current.next;
            current.next = node;
        }
        this.length++;
    }

    // Add a value at the front — O(1), the new node becomes the head.
    prepend(value) {
        const node = new Node(value);
        node.next = this.head;
        this.head = node;
        this.length++;
    }

    // Insert a value at a given 0-based index.
    insertAt(index, value) {
        if (index < 0 || index > this.length) {
            throw new RangeError(`Index ${index} out of bounds (size ${this.length})`);
        }
        if (index === 0) return this.prepend(value);
        if (index === this.length) return this.append(value);
        const node = new Node(value);
        let current = this.head;
        for (let i = 0; i < index - 1; i++) current = current.next;
        node.next = current.next;
        current.next = node;
        this.length++;
    }

    // Remove the first node holding `value`; returns true if removed.
    delete(value) {
        if (!this.head) return false;
        if (this.head.value === value) {
            this.head = this.head.next;
            this.length--;
            return true;
        }
        let current = this.head;
        while (current.next && current.next.value !== value) {
            current = current.next;
        }
        if (!current.next) return false;
        current.next = current.next.next;
        this.length--;
        return true;
    }

    // Return the 0-based index of `value`, or -1 if it is not present.
    search(value) {
        let current = this.head;
        let index = 0;
        while (current) {
            if (current.value === value) return index;
            current = current.next;
            index++;
        }
        return -1;
    }

    // Reverse the list in place by flipping every `next` pointer.
    reverse() {
        let prev = null;
        let current = this.head;
        while (current) {
            const next = current.next;
            current.next = prev;
            prev = current;
            current = next;
        }
        this.head = prev;
    }

    size() {
        return this.length;
    }

    toArray() {
        const result = [];
        let current = this.head;
        while (current) {
            result.push(current.value);
            current = current.next;
        }
        return result;
    }

    print() {
        console.log(this.toArray().join(' -> ') + ' -> null');
    }
}

function demo() {
    const list = new LinkedList();
    list.append(10);
    list.append(20);
    list.append(30);
    list.prepend(5);
    console.log('After append(10, 20, 30) and prepend(5):');
    list.print();

    list.insertAt(2, 15);
    console.log('After insertAt(2, 15):');
    list.print();

    console.log(`search(20) = ${list.search(20)}`);
    console.log(`search(99) = ${list.search(99)}`);
    console.log(`size() = ${list.size()}`);

    list.delete(15);
    console.log('After delete(15):');
    list.print();

    list.reverse();
    console.log('After reverse():');
    list.print();
}

if (process.argv.includes('--demo')) {
    demo();
} else {
    demo();
}
