import java.util.*;

public class Main {

    static Map<String, List<String>> graph =
        new LinkedHashMap<>();

    // Add hubs and their direct connections
    static void addHub(String hub, String... connections) {
        graph.put(hub, new ArrayList<>(
            Arrays.asList(connections)));
    }

    // BFS - Find shortest route
    static void bfs(String start, String destination) {

        Queue<String> queue = new LinkedList<>();

        Set<String> visited = new HashSet<>();

        Map<String, String> parent = new HashMap<>();

        queue.add(start);
        visited.add(start);

        while (!queue.isEmpty()) {

            String current = queue.poll();

            if (current.equals(destination)) {
                break;
            }

            for (String neighbor : graph.get(current)) {

                if (!visited.contains(neighbor)) {

                    visited.add(neighbor);
                    parent.put(neighbor, current);

                    queue.add(neighbor);
                }
            }
        }

        if (!visited.contains(destination)) {
            System.out.println("No route found.");
            return;
        }

        // Reconstruct shortest route
        List<String> path = new ArrayList<>();

        String current = destination;

        while (current != null) {

            path.add(current);
            current = parent.get(current);
        }

        Collections.reverse(path);

        System.out.println(
            "Shortest Route: " + String.join(" -> ", path));

        System.out.println(
            "Total Hops: " + (path.size() - 1));
    }

    // DFS - Find all reachable hubs
    static void dfs(String hub, Set<String> visited) {

        visited.add(hub);

        System.out.print(hub + " ");

        for (String neighbor : graph.get(hub)) {

            if (!visited.contains(neighbor)) {
                dfs(neighbor, visited);
            }
        }
    }

    public static void main(String[] args) {

        // Create 10 hubs and their connections
        addHub("H1", "H2", "H3");
        addHub("H2", "H4", "H5");
        addHub("H3", "H6");
        addHub("H4", "H7");
        addHub("H5", "H8");
        addHub("H6", "H9");
        addHub("H7", "H10");
        addHub("H8");
        addHub("H9");
        addHub("H10");

        // BFS operation
        System.out.println("BFS - Shortest Route:");

        bfs("H1", "H10");

        // DFS operation
        System.out.println("\nDFS - Reachable Hubs:");

        Set<String> visited = new LinkedHashSet<>();

        dfs("H1", visited);

        System.out.println();
    }
}





OUTPUT:

BFS - Shortest Route:
Shortest Route: H1 -> H2 -> H4 -> H7 -> H10
Total Hops: 4

DFS - Reachable Hubs:
H1 H2 H4 H7 H10 H5 H8 H3 H6 H9
