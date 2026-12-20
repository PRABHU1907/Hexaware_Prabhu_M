class BusiestWindow {

    public static void main(String[] args) {

        // Requests received in each minute
        int[] requests = new int[1440];

        // Sample data: 24 hours
        for (int i = 0; i < requests.length; i++) {
            requests[i] = 10;
        }

        // Higher traffic during a particular 3-hour period
        for (int i = 300; i < 480; i++) {
            requests[i] = 50;
        }

        int windowSize = 180;

        // Calculate the first window sum
        int windowSum = 0;

        for (int i = 0; i < windowSize; i++) {
            windowSum += requests[i];
        }

        int maxSum = windowSum;
        int bestStart = 0;

        // Slide the window
        for (int i = windowSize; i < requests.length; i++) {

            windowSum = windowSum
                    - requests[i - windowSize]
                    + requests[i];

            if (windowSum > maxSum) {
                maxSum = windowSum;
                bestStart = i - windowSize + 1;
            }
        }

        int bestEnd = bestStart + windowSize - 1;

        System.out.println("Busiest 3-Hour Window:");
        System.out.println("Start Minute: " + bestStart);
        System.out.println("End Minute: " + bestEnd);
        System.out.println("Total Requests: " + maxSum);

        System.out.println("Start Time: "
                + (bestStart / 60) + ":"
                + String.format("%02d", bestStart % 60));

        System.out.println("End Time: "
                + ((bestEnd + 1) / 60) + ":"
                + String.format("%02d", (bestEnd + 1) % 60));
    }
}




OUTPUT:

Busiest 3-Hour Window:
Start Minute: 300
End Minute: 479
Total Requests: 9000
Start Time: 5:00
End Time: 8:00
