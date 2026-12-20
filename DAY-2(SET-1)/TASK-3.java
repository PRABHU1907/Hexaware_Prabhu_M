import java.util.*;

class MicroserviceGraph {

    static Map<String, List<String>> graph = new LinkedHashMap<>();

    static void addService(String service) {
        graph.putIfAbsent(service, new ArrayList<>());
    }

    static void addDependency(String service, String dependency) {
        graph.get(service).add(dependency);
    }

    // BFS traversal
    static void BFS(String start) {
        Queue<String> queue = new LinkedList<>();
        Set<String> visited = new HashSet<>();

        queue.add(start);
        visited.add(start);

        System.out.print("BFS: ");

        while (!queue.isEmpty()) {
            String current = queue.poll();
            System.out.print(current + " ");

            for (String next : graph.get(current)) {
                if (!visited.contains(next)) {
                    visited.add(next);
                    queue.add(next);
                }
            }
        }
        System.out.println();
    }

    // DFS traversal
    static void DFS(String current, Set<String> visited) {
        visited.add(current);
        System.out.print(current + " ");

        for (String next : graph.get(current)) {
            if (!visited.contains(next)) {
                DFS(next, visited);
            }
        }
    }

    // Detect circular dependency using DFS
    static boolean hasCycle(String current,
                            Set<String> visited,
                            Set<String> recursionStack) {

        visited.add(current);
        recursionStack.add(current);

        for (String next : graph.get(current)) {

            if (!visited.contains(next)) {
                if (hasCycle(next, visited, recursionStack)) {
                    return true;
                }
            } else if (recursionStack.contains(next)) {
                return true;
            }
        }

        recursionStack.remove(current);
        return false;
    }

    public static void main(String[] args) {

        addService("Cart");
        addService("Pricing");
        addService("Inventory");
        addService("Payment");
        addService("Notification");

        // Dependencies: service -> dependency
        addDependency("Cart", "Pricing");
        addDependency("Pricing", "Inventory");
        addDependency("Cart", "Payment");
        addDependency("Payment", "Notification");

        System.out.println("Microservice Dependencies:");
        System.out.println(graph);

        BFS("Cart");

        System.out.print("DFS: ");
        DFS("Cart", new HashSet<>());
        System.out.println();

        Set<String> visited = new HashSet<>();
        Set<String> recursionStack = new HashSet<>();

        boolean cycle = false;

        for (String service : graph.keySet()) {
            if (!visited.contains(service)) {
                if (hasCycle(service, visited, recursionStack)) {
                    cycle = true;
                    break;
                }
            }
        }

        System.out.println("Circular Dependency: " + cycle);

        // Valid deployment order using topological sorting
        Map<String, Integer> indegree = new LinkedHashMap<>();

        for (String service : graph.keySet()) {
            indegree.put(service, 0);
        }

        for (String service : graph.keySet()) {
            for (String dependency : graph.get(service)) {
                indegree.put(dependency,
                        indegree.get(dependency) + 1);
            }
        }

        Queue<String> queue = new LinkedList<>();

        for (String service : indegree.keySet()) {
            if (indegree.get(service) == 0) {
                queue.add(service);
            }
        }

        List<String> order = new ArrayList<>();

        while (!queue.isEmpty()) {
            String current = queue.poll();
            order.add(current);

            for (String next : graph.get(current)) {
                indegree.put(next, indegree.get(next) - 1);

                if (indegree.get(next) == 0) {
                    queue.add(next);
                }
            }
        }

        if (order.size() == graph.size()) {
            Collections.reverse(order);
            System.out.println("Deployment Order: " + order);
        } else {
            System.out.println("Deployment Order: Not Possible");
        }
    }
}




OUTPUT:
Microservice Dependencies:
{Cart=[Pricing, Payment],
 Pricing=[Inventory],
 Inventory=[],
 Payment=[Notification],
 Notification=[]}

BFS: Cart Pricing Payment Inventory Notification
DFS: Cart Pricing Inventory Payment Notification
Circular Dependency: false
Deployment Order: [Cart, Payment, Notification, Pricing, Inventory]
