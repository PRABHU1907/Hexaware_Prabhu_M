import java.util.*;

public class Main {

    static boolean isPalindromeRoute(String route) {

        if (route == null || route.trim().isEmpty()) {
            return false;
        }

        // Split the route using separators
        String[] raw = route.trim().split("[^A-Za-z0-9]+");

        List<String> hubs = new ArrayList<>();

        // Convert all hub codes to uppercase
        for (String hub : raw) {
            if (!hub.isEmpty()) {
                hubs.add(hub.toUpperCase(Locale.ROOT));
            }
        }

        // Two pointers
        int left = 0;
        int right = hubs.size() - 1;

        while (left < right) {

            if (!hubs.get(left).equals(hubs.get(right))) {
                return false;
            }

            left++;
            right--;
        }

        return !hubs.isEmpty();
    }

    public static void main(String[] args) {

        String route1 = "H1-H2-H3-H2-H1";
        String route2 = "H1/H2/H3";
        String route3 = "h1, h2, H1";

        System.out.println(
            "Route " + route1 + " palindrome? "
            + isPalindromeRoute(route1)
        );

        System.out.println(
            "Route " + route2 + " palindrome? "
            + isPalindromeRoute(route2)
        );

        System.out.println(
            "Route " + route3 + " palindrome? "
            + isPalindromeRoute(route3)
        );

        System.out.println("Empty Input Test:");
        System.out.println("Palindrome? " + isPalindromeRoute(""));
    }
}





OUTPUT:

Route H1-H2-H3-H2-H1 palindrome? true
Route H1/H2/H3 palindrome? false
Route h1, h2, H1 palindrome? true
Empty Input Test:
Palindrome? false
