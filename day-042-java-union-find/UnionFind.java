import java.util.Arrays;

/**
 * Union-Find (Disjoint Set Union) with path compression and union by rank.
 *
 * Each element starts in its own set. union(a, b) merges the two sets,
 * find(x) returns the representative (root) of x's set, and connected(a, b)
 * tells whether a and b are already in the same set. This is the classic
 * structure behind Kruskal's minimum spanning tree and connectivity queries.
 */
public class UnionFind {

    private final int[] parent;
    private final int[] rank;
    private int components;

    public UnionFind(int n) {
        if (n <= 0) {
            throw new IllegalArgumentException("Size must be positive, got: " + n);
        }
        parent = new int[n];
        rank = new int[n];
        components = n;
        for (int i = 0; i < n; i++) {
            parent[i] = i; // every element is its own root at first
        }
    }

    /** Returns the root of x's set, flattening the path along the way. */
    public int find(int x) {
        checkIndex(x);
        if (parent[x] != x) {
            parent[x] = find(parent[x]); // path compression
        }
        return parent[x];
    }

    /** Merges the sets containing a and b. Returns false if already merged. */
    public boolean union(int a, int b) {
        int rootA = find(a);
        int rootB = find(b);
        if (rootA == rootB) {
            return false;
        }
        // Attach the shorter tree under the taller one (union by rank).
        if (rank[rootA] < rank[rootB]) {
            parent[rootA] = rootB;
        } else if (rank[rootA] > rank[rootB]) {
            parent[rootB] = rootA;
        } else {
            parent[rootB] = rootA;
            rank[rootA]++;
        }
        components--;
        return true;
    }

    public boolean connected(int a, int b) {
        return find(a) == find(b);
    }

    public int countComponents() {
        return components;
    }

    private void checkIndex(int x) {
        if (x < 0 || x >= parent.length) {
            throw new IndexOutOfBoundsException(
                    "Index " + x + " out of range 0.." + (parent.length - 1));
        }
    }

    public static void main(String[] args) {
        // Eight computers; each union() call adds a cable between two of them.
        UnionFind network = new UnionFind(8);
        int[][] cables = {{0, 1}, {1, 2}, {3, 4}, {5, 6}, {2, 3}, {0, 2}};

        System.out.println("Adding cables between 8 computers:");
        for (int[] cable : cables) {
            boolean merged = network.union(cable[0], cable[1]);
            System.out.printf("  union(%d, %d) -> %s%n", cable[0], cable[1],
                    merged ? "sets merged" : "already connected, skipped");
        }

        System.out.println();
        System.out.println("Connectivity checks:");
        int[][] queries = {{0, 4}, {0, 5}, {5, 6}, {6, 7}};
        for (int[] q : queries) {
            System.out.printf("  connected(%d, %d) = %b%n",
                    q[0], q[1], network.connected(q[0], q[1]));
        }

        System.out.println();
        System.out.println("Separate networks left: " + network.countComponents());
        System.out.println("Roots: " + Arrays.toString(rootsOf(network, 8)));
    }

    private static int[] rootsOf(UnionFind uf, int n) {
        int[] roots = new int[n];
        for (int i = 0; i < n; i++) {
            roots[i] = uf.find(i);
        }
        return roots;
    }
}
