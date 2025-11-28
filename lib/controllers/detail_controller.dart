// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart'; // Added for location services
// import 'package:get/get.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// class DetailController extends GetxController {
//   Future<Map<String, double>> getLatLongFromAddress(String address) async {
//     try {
//       print('Abhishek bhai, address se lat-long nikal raha hoon: $address');
//       List<Location> locations = await locationFromAddress(address);
//       if (locations.isNotEmpty) {
//         double latitude = locations.first.latitude;
//         double longitude = locations.first.longitude;
//         print('Abhishek bhai, lat-long mil gaya - Lat: $latitude, Long: $longitude');
//         return {'latitude': latitude, 'longitude': longitude};
//       } else {
//         print('Abhishek bhai, address ke liye lat-long nahi mila: $address');
//         return {'latitude': 0.0, 'longitude': 0.0};
//       }
//     } catch (e) {
//       print('Abhishek bhai, lat-long fetch karne mein error: $e');
//       return {'latitude': 0.0, 'longitude': 0.0};
//     }
//   }
//
//   Future<void> openGoogleMapsRoute(double destinationLat, double destinationLng) async {
//     try {
//       // Check if location services are enabled
//       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) {
//         serviceEnabled = await Geolocator.requestPermission() == LocationPermission.always ||
//             await Geolocator.requestPermission() == LocationPermission.whileInUse;
//         if (!serviceEnabled) {
//           Get.snackbar("Error", "Location services are disabled.");
//           return;
//         }
//       }
//
//       // Check location permissions
//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied) {
//         permission = await Geolocator.requestPermission();
//         if (permission != LocationPermission.whileInUse &&
//             permission != LocationPermission.always) {
//           Get.snackbar("Error", "Location permission denied.");
//           return;
//         }
//       }
//
//       // Get current location
//       Position currentLocation;
//       try {
//         currentLocation = await Geolocator.getCurrentPosition(
//           desiredAccuracy: LocationAccuracy.high,
//         );
//       } catch (e) {
//         Get.snackbar("Error", "Failed to get current location: $e");
//         return;
//       }
//
//       if (currentLocation.latitude == null || currentLocation.longitude == null) {
//         Get.snackbar("Error", "Unable to retrieve current location.");
//         return;
//       }
//
//       // Construct Google Maps URL for navigation
//       final String googleMapsUrl =
//           "google.navigation:q=$destinationLat,$destinationLng&mode=d";
//
//       final Uri uri = Uri.parse(googleMapsUrl);
//       if (await canLaunchUrl(uri)) {
//         await launchUrl(uri, mode: LaunchMode.externalApplication);
//       } else {
//         // Fallback to web-based Google Maps if app fails
//         final String fallbackUrl =
//             "https://www.google.com/maps/dir/?api=1&destination=$destinationLat,$destinationLng";
//         final Uri fallbackUri = Uri.parse(fallbackUrl);
//         if (await canLaunchUrl(fallbackUri)) {
//           await launchUrl(fallbackUri);
//         } else {
//           print("Abhishek:- print lat long $destinationLat,$destinationLng");
//           Get.snackbar("Error", "Could not open Google Maps.");
//         }
//       }
//     } catch (e) {
//       Get.snackbar("Error", "An error occurred: $e");
//     }
//   }
// }