public class Main {

    static void findHighestAverage(int[] parcels) {

        int k = 4;

        if (parcels.length < k) {
            System.out.println(
                "Not enough hourly data for a 4-hour window.");
            return;
        }

        // Calculate the first 4-hour window
        int windowSum = 0;

        for (int i = 0; i < k; i++) {
            windowSum += parcels[i];
        }

        int maxSum = windowSum;
        int startIndex = 0;

        // Slide the window
        for (int i = k; i < parcels.length; i++) {

            windowSum = windowSum + parcels[i]
                        - parcels[i - k];

            if (windowSum > maxSum) {
                maxSum = windowSum;
                startIndex = i - k + 1;
            }
        }

        double average = maxSum / (double) k;

        System.out.println("Highest 4-Hour Window:");
        System.out.println("Starting Hour: " + (startIndex + 1));
        System.out.println("Ending Hour: " + (startIndex + k));
        System.out.println("Total Parcels: " + maxSum);
        System.out.println("Average Parcels: " + average);
    }

    public static void main(String[] args) {

        int[] parcels = {
            20, 25, 30, 28, 35,
            40, 32, 38, 45, 42
        };

        findHighestAverage(parcels);

        // Empty input test
        System.out.println("\nEmpty Input Test:");

        int[] empty = {};
        findHighestAverage(empty);
    }
}




OUTPUT:

Highest 4-Hour Window:
Starting Hour: 7
Ending Hour: 10
Total Parcels: 157
Average Parcels: 39.25

Empty Input Test:
Not enough hourly data for a 4-hour window.

