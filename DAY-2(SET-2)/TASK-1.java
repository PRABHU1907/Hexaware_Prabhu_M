class Node {
    int data;
    Node left, right;

    Node(int data) {
        this.data = data;
        left = right = null;
    }
}

public class Main {

    Node root;

    // Insert a claim ID into BST
    Node insert(Node root, int id) {

        if (root == null) {
            return new Node(id);
        }

        if (id < root.data) {
            root.left = insert(root.left, id);
        } 
        else if (id > root.data) {
            root.right = insert(root.right, id);
        }

        return root;
    }

    // Inorder Traversal: Left, Root, Right
    void inorder(Node root) {

        if (root != null) {
            inorder(root.left);
            System.out.print(root.data + " ");
            inorder(root.right);
        }
    }

    // Preorder Traversal: Root, Left, Right
    void preorder(Node root) {

        if (root != null) {
            System.out.print(root.data + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    // Postorder Traversal: Left, Right, Root
    void postorder(Node root) {

        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.data + " ");
        }
    }

    // Search for a claim ID
    boolean search(Node root, int id) {

        if (root == null) {
            return false;
        }

        if (root.data == id) {
            return true;
        }

        if (id < root.data) {
            return search(root.left, id);
        }

        return search(root.right, id);
    }

    public static void main(String[] args) {

        Main tree = new Main();

        int[] claims = {105, 80, 130, 60, 90, 120, 150};

        // Insert claim IDs
        for (int id : claims) {
            tree.root = tree.insert(tree.root, id);
        }

        // Display traversals
        System.out.print("Inorder: ");
        tree.inorder(tree.root);

        System.out.print("\nPreorder: ");
        tree.preorder(tree.root);

        System.out.print("\nPostorder: ");
        tree.postorder(tree.root);

        // Search claim ID
        System.out.println("\nSearch claim 120: "
                + tree.search(tree.root, 120));
    }
}




OUTPUT:

Inorder: 60 80 90 105 120 130 150
Preorder: 105 80 60 90 130 120 150
Postorder: 60 90 80 120 150 130 105
Search claim 120: true
