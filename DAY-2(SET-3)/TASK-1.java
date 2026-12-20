public class Main {

    static class Node {
        String data;
        Node left, right;

        Node(String data) {
            this.data = data;
            left = right = null;
        }
    }

    // Insert a hub into BST
    static Node insert(Node root, String data) {

        if (root == null) {
            return new Node(data);
        }

        if (data.compareTo(root.data) < 0) {
            root.left = insert(root.left, data);
        }
        else if (data.compareTo(root.data) > 0) {
            root.right = insert(root.right, data);
        }

        return root;
    }

    // Search for a hub
    static boolean search(Node root, String key) {

        if (root == null) {
            return false;
        }

        if (root.data.equals(key)) {
            return true;
        }

        if (key.compareTo(root.data) < 0) {
            return search(root.left, key);
        }

        return search(root.right, key);
    }

    // Calculate height of BST
    static int height(Node root) {

        if (root == null) {
            return 0;
        }

        int leftHeight = height(root.left);
        int rightHeight = height(root.right);

        return 1 + Math.max(leftHeight, rightHeight);
    }

    public static void main(String[] args) {

        Node root = null;

        String[] hubs = {
            "H50", "H30", "H70",
            "H20", "H40", "H60", "H80"
        };

        // Insert hub codes
        for (String hub : hubs) {
            root = insert(root, hub);
        }

        // Search operation
        System.out.println("Hub H60 found: "
                           + search(root, "H60"));

        System.out.println("Hub H99 found: "
                           + search(root, "H99"));

        // Calculate height
        System.out.println("BST height for given insertion order: "
                           + height(root) + " levels");

        // Test with sorted input
        Node sortedRoot = null;

        String[] sortedHubs = {
            "H10", "H20", "H30", "H40", "H50"
        };

        for (String hub : sortedHubs) {
            sortedRoot = insert(sortedRoot, hub);
        }

        System.out.println("Height for sorted insertion: "
                           + height(sortedRoot) + " levels");
    }
}





OUTPUT:

Hub H60 found: true
Hub H99 found: false
BST height for given insertion order: 3 levels
Height for sorted insertion: 5 levels
