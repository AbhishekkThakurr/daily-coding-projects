/**
 * Queue Implementation (Day 24 — Java)
 *
 * A queue is a First-In-First-Out (FIFO) data structure: the element
 * inserted first is removed first, like people standing in a line.
 *
 * This implementation uses a circular array so that slots freed at the
 * front can be reused at the rear without shifting elements. Two
 * indices track the ends:
 *   front -> index of the oldest element (next to be removed)
 *   rear  -> index where the next element will be inserted
 * Both advance with (index + 1) % capacity, which wraps them around.
 * A separate size counter distinguishes "full" from "empty", since
 * front == rear can mean either one in a circular array.
 *
 * Run with no arguments for the built-in demo, or pass integers to
 * enqueue your own values first, e.g.:
 *   java QueueImplementation 10 20 30
 */
public class QueueImplementation {

    static class Queue {
        private final int[] data;
        private int front;
        private int rear;
        private int size;

        Queue(int capacity) {
            if (capacity <= 0) {
                throw new IllegalArgumentException("Capacity must be positive");
            }
            data = new int[capacity];
            front = 0;
            rear = 0;
            size = 0;
        }

        boolean isEmpty() {
            return size == 0;
        }

        boolean isFull() {
            return size == data.length;
        }

        int size() {
            return size;
        }

        /** Adds a value at the rear. Returns false if the queue is full. */
        boolean enqueue(int value) {
            if (isFull()) {
                return false;
            }
            data[rear] = value;
            rear = (rear + 1) % data.length;
            size++;
            return true;
        }

        /** Removes and returns the front value, or null if empty. */
        Integer dequeue() {
            if (isEmpty()) {
                return null;
            }
            int value = data[front];
            front = (front + 1) % data.length;
            size--;
            return value;
        }

        /** Returns the front value without removing it, or null if empty. */
        Integer peek() {
            if (isEmpty()) {
                return null;
            }
            return data[front];
        }

        /** Prints the queue contents from front to rear. */
        void display() {
            if (isEmpty()) {
                System.out.println("Queue: [ ] (empty)");
                return;
            }
            StringBuilder sb = new StringBuilder("Queue: [");
            for (int i = 0; i < size; i++) {
                int index = (front + i) % data.length;
                if (i > 0) {
                    sb.append(", ");
                }
                sb.append(data[index]);
            }
            sb.append("]  <- front is first");
            System.out.println(sb);
        }
    }

    public static void main(String[] args) {
        Queue queue = new Queue(5);

        System.out.println("=== Queue Implementation (capacity 5) ===");

        if (args.length > 0) {
            for (String arg : args) {
                try {
                    int value = Integer.parseInt(arg);
                    if (queue.enqueue(value)) {
                        System.out.println("Enqueued: " + value);
                    } else {
                        System.out.println("Queue full, could not enqueue: " + value);
                    }
                } catch (NumberFormatException e) {
                    System.out.println("Skipping non-integer argument: " + arg);
                }
            }
            queue.display();
            System.out.println("Peek (front): " + queue.peek());
            System.out.println("Size: " + queue.size());
            return;
        }

        // Built-in demo: fill, wrap around, then drain.
        int[] initial = {10, 20, 30, 40};
        for (int value : initial) {
            queue.enqueue(value);
            System.out.println("Enqueued: " + value);
        }
        queue.display();

        System.out.println("Peek (front): " + queue.peek());
        System.out.println("Dequeued: " + queue.dequeue());
        System.out.println("Dequeued: " + queue.dequeue());
        queue.display();

        // These two reuse the freed front slots (circular wrap-around).
        queue.enqueue(50);
        System.out.println("Enqueued: 50");
        queue.enqueue(60);
        System.out.println("Enqueued: 60");
        queue.display();

        System.out.println("Enqueued 70 (queue now full): " + queue.enqueue(70));
        queue.display();
        System.out.println("Enqueue 80 into a full queue: " + queue.enqueue(80));

        System.out.println("Draining the queue:");
        while (!queue.isEmpty()) {
            System.out.println("  Dequeued: " + queue.dequeue());
        }
        queue.display();
        System.out.println("Dequeue from empty queue: " + queue.dequeue());
    }
}
