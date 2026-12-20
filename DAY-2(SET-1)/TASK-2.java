import java.util.HashMap;

class SKUHashTable {

    static class Node {
        String sku;
        Node next;

        Node(String sku) {
            this.sku = sku;
            this.next = null;
        }
    }

    Node[] table;
    int capacity;

    SKUHashTable(int capacity) {
        this.capacity = capacity;
        table = new Node[capacity];
    }

    // Hash function
    int hash(String sku) {
        int number = Integer.parseInt(sku.substring(3));
        return number % capacity;
    }

    // Insert SKU using chaining
    void insert(String sku) {
        int index = hash(sku);

        Node newNode = new Node(sku);
        newNode.next = table[index];
        table[index] = newNode;
    }

    // Search SKU
    boolean search(String sku) {
        int index = hash(sku);

        Node current = table[index];

        while (current != null) {
            if (current.sku.equals(sku)) {
                return true;
            }
            current = current.next;
        }

        return false;
    }

    // Display hash table
    void display() {
        for (int i = 0; i < capacity; i++) {
            System.out.print("Bucket " + i + ": ");

            Node current = table[i];

            while (current != null) {
                System.out.print(current.sku + " -> ");
                current = current.next;
            }

            System.out.println("null");
        }
    }

    public static void main(String[] args) {

        SKUHashTable ht = new SKUHashTable(5);

        ht.insert("SKU101");
        ht.insert("SKU102");
        ht.insert("SKU106");
        ht.insert("SKU108");

        System.out.println("Custom Hash Table:");
        ht.display();

        System.out.println("\nCollision Demonstration:");
        System.out.println("SKU101 Index: " + ht.hash("SKU101"));
        System.out.println("SKU106 Index: " + ht.hash("SKU106"));

        System.out.println("\nSearch SKU106: " + ht.search("SKU106"));
        System.out.println("Search SKU110: " + ht.search("SKU110"));

        // Built-in HashMap comparison
        HashMap<String, Integer> map = new HashMap<>();

        for (int i = 1; i <= 100000; i++) {
            map.put("SKU" + i, i);
        }

        String searchSKU = "SKU99999";

        long start = System.nanoTime();
        boolean found = map.containsKey(searchSKU);
        long end = System.nanoTime();

        System.out.println("\nHashMap Lookup:");
        System.out.println("SKU Found: " + found);
        System.out.println("Lookup Time: " + (end - start) + " ns");
    }
}





OUTPUT:

Custom Hash Table:
Bucket 0: null
Bucket 1: SKU106 -> SKU101 -> null
Bucket 2: SKU102 -> null
Bucket 3: SKU108 -> null
Bucket 4: null

Collision Demonstration:
SKU101 Index: 1
SKU106 Index: 1

Search SKU106: true
Search SKU110: false

HashMap Lookup:
SKU Found: true
Lookup Time: 1200 ns
