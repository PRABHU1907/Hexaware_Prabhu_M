public class ProductBST {

    static class Node {
        String data;
        Node left, right;

        Node(String data) {
            this.data = data;
        }
    }

    static Node insert(Node root, String value) {

        if (root == null) {
            return new Node(value);
        }

        if (value.compareTo(root.data) < 0) {
            root.left = insert(root.left, value);
        }
        else if (value.compareTo(root.data) > 0) {
            root.right = insert(root.right, value);
        }

        return root;
    }

    static boolean search(Node root, String value) {

        if (root == null) {
            return false;
        }

        if (root.data.equals(value)) {
            return true;
        }

        if (value.compareTo(root.data) < 0) {
            return search(root.left, value);
        }

        return search(root.right, value);
    }

    static void inorder(Node root) {
        if (root != null) {
            inorder(root.left);
            System.out.print(root.data + " ");
            inorder(root.right);
        }
    }

    static void preorder(Node root) {
        if (root != null) {
            System.out.print(root.data + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    static void postorder(Node root) {
        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.data + " ");
        }
    }

    public static void main(String[] args) {

        Node root = null;

        String[] categories = {
            "Electronics", "Books", "Clothing",
            "Beauty", "Cameras", "Home",
            "Furniture", "Groceries", "Footwear",
            "Gaming", "Sports", "Mobiles",
            "Laptops", "Toys", "Watches"
        };

        // Insert 15 categories
        for (String category : categories) {
            root = insert(root, category);
        }

        System.out.println("Inorder Traversal:");
        inorder(root);

        System.out.println("\nPreorder Traversal:");
        preorder(root);

        System.out.println("\nPostorder Traversal:");
        postorder(root);

        System.out.println("\n\nSearch Mobiles:");
        System.out.println(search(root, "Mobiles"));
    }
}




OUTPUT:

Inorder Traversal:
Beauty Books Cameras Clothing Electronics
Footwear Furniture Gaming Groceries Home
Laptops Mobiles Sports Toys Watches

Preorder Traversal:
Electronics Books Beauty Clothing Cameras
Home Groceries Furniture Footwear Gaming
Sports Mobiles Laptops Toys Watches

Postorder Traversal:
Beauty Cameras Clothing Books Footwear
Gaming Furniture Groceries Laptops Mobiles
Watches Toys Sports Home Electronics

Search Mobiles:
true

