import java.util.HashSet;
import java.util.Locale;

class Claim {
    String policyNumber;
    String incidentDate;

    Claim(String policyNumber, String incidentDate) {
        this.policyNumber = policyNumber;
        this.incidentDate = incidentDate;
    }
}

public class Main {

    // Normalize text by removing spaces and ignoring case
    static String normalize(String value) {
        return value.replaceAll("\\s+", "")
                    .toLowerCase(Locale.ROOT);
    }

    // Generate a unique key for each claim
    static String createKey(Claim claim) {

        String policy = normalize(claim.policyNumber);
        String date = normalize(claim.incidentDate);

        return policy.length() + ":" + policy + date;
    }

    // Detect duplicate claims using HashSet
    static void detectDuplicates(Claim[] claims) {

        HashSet<String> claimSet = new HashSet<>();

        if (claims.length == 0) {
            System.out.println("No claims available.");
            return;
        }

        for (Claim claim : claims) {

            String key = createKey(claim);

            if (claimSet.contains(key)) {
                System.out.println(
                    claim.policyNumber + " - Duplicate Claim"
                );
            }
            else {
                claimSet.add(key);

                System.out.println(
                    claim.policyNumber + " - Unique Claim"
                );
            }
        }
    }

    public static void main(String[] args) {

        Claim[] claims = {
            new Claim("POL123", "2026-12-10"),
            new Claim("pol123", "2026-12-10"),
            new Claim("POL 123", "2026-12-10"),
            new Claim("POL456", "2026-12-12"),
            new Claim("POL789", "2026-12-15")
        };

        System.out.println("Insurance Claim Detection:");

        detectDuplicates(claims);

        // Test case: Empty input
        System.out.println("\nEmpty Input Test:");

        Claim[] emptyClaims = {};

        detectDuplicates(emptyClaims);
    }
}




OUTPUT:

Insurance Claim Detection:

POL123 - Unique Claim
pol123 - Duplicate Claim
POL 123 - Duplicate Claim
POL456 - Unique Claim
POL789 - Unique Claim

Empty Input Test:

No claims available.
