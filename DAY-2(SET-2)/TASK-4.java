public class Main {

    static void findLongestRun(int[] claims) {

        if (claims.length == 0) {
            System.out.println("No daily claim data available.");
            return;
        }

        int currentCount = 0;
        int maxCount = 0;

        int startDay = 0;
        int endDay = 0;
        int tempStart = 0;

        for (int i = 0; i < claims.length; i++) {

            if (claims[i] > 100) {

                if (currentCount == 0) {
                    tempStart = i + 1;
                }

                currentCount++;

                if (currentCount > maxCount) {
                    maxCount = currentCount;
                    startDay = tempStart;
                    endDay = i + 1;
                }

            } else {
                currentCount = 0;
            }
        }

        if (maxCount == 0) {
            System.out.println("No days exceeded 100 claims.");
        } else {
            System.out.println("Longest Consecutive Run: "
                               + maxCount + " days");
            System.out.println("Starting Day: " + startDay);
            System.out.println("Ending Day: " + endDay);
        }
    }

    public static void main(String[] args) {

        int[] claims = {
            85, 110, 125, 105, 98, 130, 115,
            120, 90, 140, 150, 105, 115
        };

        System.out.println("Insurance Claim Analysis:");
        findLongestRun(claims);

        System.out.println("\nEmpty Input Test:");
        int[] emptyClaims = {};
        findLongestRun(emptyClaims);
    }
}





OUTPUT:

Insurance Claim Analysis:
Longest Consecutive Run: 4 days
Starting Day: 10
Ending Day: 13

Empty Input Test:
No daily claim data available.
