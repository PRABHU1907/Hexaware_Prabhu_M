import java.util.*;

public class Main {

    static Map<String, List<String>> graph = new LinkedHashMap<>();

    // Add a stage to the graph
    static void addStage(String stage) {
        graph.put(stage, new ArrayList<>());
    }

    // Add a directed connection
    static void addEdge(String from, String to) {
        graph.get(from).add(to);
    }

    // BFS to find the shortest path
    static void BFS(String start, String end) {

        Queue<String> queue = new LinkedList<>();

        Set<String> visited = new HashSet<>();

        Map<String, String> parent = new HashMap<>();

        queue.add(start);
        visited.add(start);

        while (!queue.isEmpty()) {

            String current = queue.poll();

            if (current.equals(end)) {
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

        // Check whether destination was reached
        if (!visited.contains(end)) {
            System.out.println("No path found.");
            return;
        }

        // Reconstruct shortest path
        List<String> path = new ArrayList<>();

        String current = end;

        while (current != null) {
            path.add(current);
            current = parent.get(current);
        }

        Collections.reverse(path);

        System.out.println("Shortest Path: "
                + String.join(" -> ", path));
    }

    // DFS cycle detection
    static boolean DFS(String node,
                       Set<String> visited,
                       Set<String> recursionStack) {

        visited.add(node);
        recursionStack.add(node);

        for (String neighbor : graph.get(node)) {

            if (!visited.contains(neighbor)) {

                if (DFS(neighbor, visited, recursionStack)) {
                    return true;
                }
            }
            else if (recursionStack.contains(neighbor)) {

                return true;
            }
        }

        recursionStack.remove(node);

        return false;
    }

    // Check for cycles in the entire graph
    static boolean detectCycle() {

        Set<String> visited = new HashSet<>();

        Set<String> recursionStack = new HashSet<>();

        for (String stage : graph.keySet()) {

            if (!visited.contains(stage)) {

                if (DFS(stage, visited, recursionStack)) {
                    return true;
                }
            }
        }

        return false;
    }

    public static void main(String[] args) {

        // Create approval stages
        addStage("Registration");
        addStage("Assessment");
        addStage("Surveyor");
        addStage("Settlement");

        // Create directed connections
        addEdge("Registration", "Assessment");
        addEdge("Assessment", "Surveyor");
        addEdge("Assessment", "Settlement");
        addEdge("Surveyor", "Settlement");
        addEdge("Surveyor", "Assessment");

        // BFS shortest path
        System.out.println("BFS - Shortest Path:");

        BFS("Registration", "Settlement");

        // DFS cycle detection
        System.out.println("\nDFS - Cycle Detection:");

        if (detectCycle()) {
            System.out.println("Cycle detected in claim workflow.");
        }
        else {
            System.out.println("No cycle detected.");
        }
    }
}





OUTPUT:

BFS - Shortest Path:
Shortest Path: Registration -> Assessment -> Settlement

DFS - Cycle Detection:
Cycle detected in claim workflow.
