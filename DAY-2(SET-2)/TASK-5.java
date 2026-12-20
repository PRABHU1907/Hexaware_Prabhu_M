import java.util.Arrays;

public class Main {

    static int[] mergeSortedArrays(int[] office1, int[] office2) {

        int n = office1.length;
        int m = office2.length;

        int[] result = new int[n + m];

        int i = 0;
        int j = 0;
        int k = 0;

        // Compare elements from both arrays
        while (i < n && j < m) {

            if (office1[i] <= office2[j]) {
                result[k] = office1[i];
                i++;
            } else {
                result[k] = office2[j];
                j++;
            }

            k++;
        }

        // Copy remaining elements from office1
        while (i < n) {
            result[k] = office1[i];
            i++;
            k++;
        }

        // Copy remaining elements from office2
        while (j < m) {
            result[k] = office2[j];
            j++;
            k++;
        }

        return result;
    }

    public static void main(String[] args) {

        int[] office1 = {10, 30, 50, 70};
        int[] office2 = {20, 40, 60, 80};

        System.out.println("Office 1 Claims: "
                           + Arrays.toString(office1));

        System.out.println("Office 2 Claims: "
                           + Arrays.toString(office2));

        int[] merged = mergeSortedArrays(office1, office2);

        System.out.println("Merged Claim List: "
                           + Arrays.toString(merged));

        // Empty input test
        int[] empty = {};
        int[] result = mergeSortedArrays(empty, office2);

        System.out.println("\nEmpty Input Test:");
        System.out.println(Arrays.toString(result));
    }
}





OUTPUT:

Office 1 Claims: [10, 30, 50, 70]
Office 2 Claims: [20, 40, 60, 80]
Merged Claim List: [10, 20, 30, 40, 50, 60, 70, 80]

Empty Input Test:
[20, 40, 60, 80]
