import java.util.ArrayDeque;
import java.util.Queue;

/**
 * Binary Search Tree with four traversals: inorder, preorder,
 * postorder and level order (breadth-first).
 *
 * Usage:
 *   java BinaryTreeTraversal 50 30 70 20 40 60 80
 * With no arguments a small default tree is used.
 */
public class BinaryTreeTraversal {

    private static class Node {
        int value;
        Node left;
        Node right;

        Node(int value) {
            this.value = value;
        }
    }

    private Node root;

    /** Inserts a value keeping the BST property: left < node < right. */
    public void insert(int value) {
        root = insert(root, value);
    }

    private Node insert(Node node, int value) {
        if (node == null) {
            return new Node(value);
        }
        if (value < node.value) {
            node.left = insert(node.left, value);
        } else if (value > node.value) {
            node.right = insert(node.right, value);
        }
        // Duplicates are ignored.
        return node;
    }

    /** Left -> Root -> Right. For a BST this prints values in sorted order. */
    public void inorder() {
        inorder(root);
        System.out.println();
    }

    private void inorder(Node node) {
        if (node == null) return;
        inorder(node.left);
        System.out.print(node.value + " ");
        inorder(node.right);
    }

    /** Root -> Left -> Right. Useful for copying / serialising a tree. */
    public void preorder() {
        preorder(root);
        System.out.println();
    }

    private void preorder(Node node) {
        if (node == null) return;
        System.out.print(node.value + " ");
        preorder(node.left);
        preorder(node.right);
    }

    /** Left -> Right -> Root. Useful for deleting a tree bottom-up. */
    public void postorder() {
        postorder(root);
        System.out.println();
    }

    private void postorder(Node node) {
        if (node == null) return;
        postorder(node.left);
        postorder(node.right);
        System.out.print(node.value + " ");
    }

    /** Breadth-first: level by level, using a queue. */
    public void levelOrder() {
        if (root == null) {
            System.out.println("(empty tree)");
            return;
        }
        Queue<Node> queue = new ArrayDeque<>();
        queue.add(root);
        while (!queue.isEmpty()) {
            Node node = queue.poll();
            System.out.print(node.value + " ");
            if (node.left != null) queue.add(node.left);
            if (node.right != null) queue.add(node.right);
        }
        System.out.println();
    }

    public static void main(String[] args) {
        int[] values = {50, 30, 70, 20, 40, 60, 80};
        if (args.length > 0) {
            values = new int[args.length];
            try {
                for (int i = 0; i < args.length; i++) {
                    values[i] = Integer.parseInt(args[i]);
                }
            } catch (NumberFormatException e) {
                System.out.println("Please pass integers only, e.g. java BinaryTreeTraversal 50 30 70");
                return;
            }
        }

        BinaryTreeTraversal tree = new BinaryTreeTraversal();
        System.out.print("Inserted: ");
        for (int v : values) {
            tree.insert(v);
            System.out.print(v + " ");
        }
        System.out.println();

        System.out.print("Inorder   (Left-Root-Right): ");
        tree.inorder();
        System.out.print("Preorder  (Root-Left-Right): ");
        tree.preorder();
        System.out.print("Postorder (Left-Right-Root): ");
        tree.postorder();
        System.out.print("Level order (breadth-first): ");
        tree.levelOrder();
    }
}
