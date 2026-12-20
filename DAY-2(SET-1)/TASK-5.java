class GiftCardPairs {

    public static void main(String[] args) {

        int[] values = {10, 20, 30, 40, 50, 60, 70};

        int target = 80;

        int left = 0;
        int right = values.length - 1;

        System.out.println("Gift Card Value: " + target);
        System.out.println("Matching Pairs:");

        while (left < right) {

            int sum = values[left] + values[right];

            if (sum == target) {

                System.out.println(
                    values[left] + " + " + values[right]
                );

                left++;
                right--;

            } else if (sum < target) {

                left++;

            } else {

                right--;
            }
        }
    }
}


OUTPUT:

Gift Card Value: 80
Matching Pairs:
10 + 70
20 + 60
30 + 50
