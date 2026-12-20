import java.util.*;

public class Main {

    static void checkParcelScans(
        String[] trackingNumbers,
        String[] hubCodes) {

        HashMap<String, HashSet<String>> parcelMap =
            new HashMap<>();

        if (trackingNumbers.length == 0) {
            System.out.println("No parcel records available.");
            return;
        }

        for (int i = 0; i < trackingNumbers.length; i++) {

            String tracking = trackingNumbers[i];
            String hub = hubCodes[i];

            // Create a set if parcel is scanned for the first time
            parcelMap.putIfAbsent(
                tracking, new HashSet<>());

            HashSet<String> scannedHubs =
                parcelMap.get(tracking);

            // Check whether parcel was scanned at this hub before
            if (scannedHubs.add(hub)) {
                System.out.println(
                    tracking + " scanned at " + hub
                    + " - New Scan");
            } else {
                System.out.println(
                    tracking + " scanned at " + hub
                    + " - Duplicate Scan");
            }
        }

        System.out.println("\nParcel Lookup:");

        for (String tracking : parcelMap.keySet()) {
            System.out.println(
                tracking + " -> " + parcelMap.get(tracking));
        }
    }

    public static void main(String[] args) {

        String[] trackingNumbers = {
            "TR100", "TR101", "TR100",
            "TR100", "TR101"
        };

        String[] hubCodes = {
            "H01", "H02", "H01",
            "H02", "H02"
        };

        System.out.println("Parcel Scan Detection:");

        checkParcelScans(trackingNumbers, hubCodes);

        // Empty input test
        System.out.println("\nEmpty Input Test:");

        String[] emptyTracking = {};
        String[] emptyHubs = {};

        checkParcelScans(emptyTracking, emptyHubs);
    }
}





OUTPUT:

Parcel Scan Detection:
TR100 scanned at H01 - New Scan
TR101 scanned at H02 - New Scan
TR100 scanned at H01 - Duplicate Scan
TR100 scanned at H02 - New Scan
TR101 scanned at H02 - Duplicate Scan

Parcel Lookup:
TR100 -> [H01, H02]
TR101 -> [H02]

Empty Input Test:
No parcel records available.
