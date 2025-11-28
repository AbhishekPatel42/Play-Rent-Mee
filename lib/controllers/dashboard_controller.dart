import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/helper/navigation.dart';

class DashboardController extends GetxController {
  // MASTER data (full dataset fetched from Firebase)
  var roomsList = <Map<String, dynamic>>[].obs;

  // DISPLAY data (what UI shows) - used for lazy loading
  var displayedRooms = <Map<String, dynamic>>[].obs;

  var isLoading = true.obs;
  var isMoreLoading = false.obs;

  var currentIndexList = <RxInt>[].obs;
  var isFavoriteList = <RxBool>[].obs;
  var currentLocation = Rxn<Position>();
  var isLocationAvailable = false.obs;
  var roomLocations = <Map<String, dynamic>>[].obs;
  var profileImages = <String, String?>{}.obs; // Cache for profile images
  var distances = <double?>[].obs; // distances aligned with displayedRooms

  final DatabaseReference _database = FirebaseDatabase.instance.ref().child('rooms');
  final DatabaseReference _usersRef = FirebaseDatabase.instance.ref().child('users');
  final DatabaseReference _userProfileRef = FirebaseDatabase.instance.ref().child('userprofile');
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var _isActive = true.obs;
  var locationSubscription;
  var serviceStatusSubscription;

  // Pagination settings
  final int _limit = 6;           // pagination limit (6 items per batch)
  int _lastIndex = 0;             // next batch starting index into roomsList
  ScrollController scrollController = ScrollController();

  // Existing pagination used earlier (kept for compatibility with some functions)
  final int pageSize = 6; // kept but not used by new pagination
  int page = 1;
  bool noMoreData = false;
  bool isLoadingMore = false;

  @override
  void onInit() {
    super.onInit();

    if (_isActive.value) {
      Future.microtask(() async {
        await _getCurrentLocationAndListen();
        // await fetchRoomsAndLocations(); // MASTER fetch + setup pagination
        _initDisplayedRoomsFromSortedMaster(); // prepare first page for UI
      });

      // Single, robust scroll listener for pagination
      scrollController.addListener(() {
        final threshold = 200.0;
        if (!isMoreLoading.value &&
            scrollController.position.pixels >=
                scrollController.position.maxScrollExtent - threshold) {
          _loadNextBatchIntoDisplayed();
        }
      });

      serviceStatusSubscription = Geolocator.getServiceStatusStream().listen((ServiceStatus status) async {
        if (status == ServiceStatus.enabled) {
          isLocationAvailable.value = true;
          await _getCurrentLocationAndListen();
          // await fetchRoomsAndLocations();
          _resetDisplayedAndSync();
          print('Abhishek bhai, location service enabled real-time');
        } else {
          isLocationAvailable.value = false;
          currentLocation.value = null;
          roomLocations.forEach((location) => location['distance'] = null);
          roomLocations.refresh();
          print('Abhishek bhai, location service disabled real-time');
        }
      });
    }
    updateUserProfileImage();
  }

  @override
  void onReady() {
    super.onReady();
    resumeOperations();
  }

  @override
  void onClose() {
    locationSubscription?.cancel();
    serviceStatusSubscription?.cancel();
    scrollController.dispose();
    super.onClose();
  }

  void pauseOperations() {
    _isActive.value = false;
    Get.log('Abhishek bhai, DashboardController operations paused');
  }

  void resumeOperations() {
    _isActive.value = true;
    // fetchRoomsAndLocations();
    _resetDisplayedAndSync();
    Get.log('Abhishek bhai, DashboardController operations resumed');
  }

  // -------------------------------
  // Pagination helpers
  // -------------------------------
  void _initDisplayedRoomsFromSortedMaster() {
    // called after roomsList (MASTER) is filled & sorted by distance
    _lastIndex = 0;
    displayedRooms.clear();
    distances.clear();

    _loadNextBatchIntoDisplayed();
  }

  void _resetDisplayedAndSync() {
    // keep on first page after refetch
    _lastIndex = 0;
    displayedRooms.clear();
    distances.clear();
    currentIndexList.clear();
    isFavoriteList.clear();
    _syncAuxListsForDisplayed(); // will prepare auxiliaries for full master (roomsList)
    _loadNextBatchIntoDisplayed();
  }

  Future<void> _loadNextBatchIntoDisplayed() async {
    if (isMoreLoading.value) return;
    if (_lastIndex >= roomsList.length) return;

    isMoreLoading.value = true;

    await Future.delayed(const Duration(milliseconds: 300));

    final start = _lastIndex;
    final end = (_lastIndex + _limit) > roomsList.length
        ? roomsList.length
        : (_lastIndex + _limit);

    final nextSlice = roomsList.sublist(start, end);

    displayedRooms.addAll(nextSlice);

    final nextDistances = nextSlice.map<double?>((r) {
      if (r.containsKey('distance') && r['distance'] != null) {
        final d = r['distance'];
        return d is double ? d : double.tryParse(d.toString());
      }
      return null;
    }).toList();

    print("🟡 Pagination triggered...");
    print("➡️ Start Index: $start");
    print("➡️ End Index: $end");
    print("➡️ Rooms Loaded This Batch: ${nextSlice.length}");
    print("➡️ Total Rooms Loaded Till Now: ${displayedRooms.length}");
    print("------------------------------------------");

    distances.addAll(nextDistances);
    distances.refresh();

    _lastIndex = end;

    _syncAuxListsForDisplayed();

    if (_lastIndex >= roomsList.length) {
      noMoreData = true;
      print("🚫 No more data to load.");
    }

    isMoreLoading.value = false;
  }


  // -------------------------------
  // MASTER fetch + generate roomLocations + sort by distance
  // -------------------------------
  Future<void> fetchRoomsAndLocations() async {
    if (!_isActive.value) {
      Get.log('Abhishek bhai, skipping fetchRoomsAndLocations as controller is paused');
      return;
    }

    try {
      isLoading.value = true;

      if (_auth.currentUser == null) {
        print('Abhishek bhai, user not logged in, redirecting to login');
        roomsList.clear();
        displayedRooms.clear();
        currentIndexList.clear();
        isFavoriteList.clear();
        roomLocations.clear();
        distances.clear();
        return;
      }

      print('Abhishek bhai, fetching all rooms (MASTER fetch)');
      DataSnapshot snapshot = await _database.get();

      // Clear master and display before refill
      roomsList.clear();
      currentIndexList.clear();
      isFavoriteList.clear();
      roomLocations.clear();
      displayedRooms.clear();
      distances.clear();

      if (snapshot.exists && snapshot.value != null) {
        Map<dynamic, dynamic> rooms = snapshot.value as Map<dynamic, dynamic>;
        roomsList.assignAll(rooms.entries.map((entry) {
          Map<String, dynamic> roomData = Map<String, dynamic>.from(entry.value);
          roomData['roomId'] = entry.key;
          return roomData;
        }).toList());

        // Prepare aux lists for master
        currentIndexList.assignAll(List.generate(roomsList.length, (_) => 0.obs));
        isFavoriteList.assignAll(List.generate(roomsList.length, (_) => false.obs));

        await fetchFavorites();

        // Build roomLocations (geocode addresses) — same logic as before
        Map<String, Map<String, dynamic>> addressCache = {};
        List<Map<String, dynamic>> newRoomLocations = [];

        for (var room in roomsList) {
          String roomId = room['roomId'];
          String address = room['address']?.toString() ?? '';

          if (address.isEmpty || _isInvalidAddress(address)) {
            newRoomLocations.add({
              'roomId': roomId,
              'address': address,
              'latitude': null,
              'longitude': null,
              'distance': null,
            });
            continue;
          }

          Map<String, dynamic>? cachedLocation = addressCache[address];
          if (cachedLocation != null) {
            newRoomLocations.add(cachedLocation);
            continue;
          }

          try {
            String formattedAddress = _formatAddress(address);
            List<Location> locations = await locationFromAddress(formattedAddress);

            if (locations.isNotEmpty) {
              Location location = locations.first;
              double latitude = location.latitude;
              double longitude = location.longitude;

              double? distanceInKm;
              if (isLocationAvailable.value && currentLocation.value != null) {
                double distanceInMeters = Geolocator.distanceBetween(
                  currentLocation.value!.latitude,
                  currentLocation.value!.longitude,
                  latitude,
                  longitude,
                );
                distanceInKm = distanceInMeters / 1000;
              }

              var locationData = {
                'roomId': roomId,
                'address': address,
                'latitude': latitude,
                'longitude': longitude,
                'distance': distanceInKm,
              };
              newRoomLocations.add(locationData);
              addressCache[address] = locationData;
            } else {
              newRoomLocations.add({
                'roomId': roomId,
                'address': address,
                'latitude': null,
                'longitude': null,
                'distance': null,
              });
            }
          } catch (e) {
            newRoomLocations.add({
              'roomId': roomId,
              'address': address,
              'latitude': null,
              'longitude': null,
              'distance': null,
            });
          }
        }

        roomLocations.assignAll(newRoomLocations);

        // Now update roomsList entries with distance (in km) taken from roomLocations
        for (var i = 0; i < roomsList.length; i++) {
          final rid = roomsList[i]['roomId'];
          final loc = roomLocations.firstWhere((l) => l['roomId'] == rid, orElse: () => {});
          if (loc.isNotEmpty && loc['distance'] != null) {
            roomsList[i]['distance'] = loc['distance']; // already in km
          } else {
            roomsList[i]['distance'] = null;
          }
        }

        print("🟢 Firebase se total rooms mile: ${rooms.length}");

        // Sort master list by distance (nulls to end)
        roomsList.sort((a, b) {
          double da = a['distance'] == null ? double.infinity : (a['distance'] as double);
          double db = b['distance'] == null ? double.infinity : (b['distance'] as double);
          return da.compareTo(db);
        });

        // After sorting, reset displayedRooms pagination (first page)
        _initDisplayedRoomsFromSortedMaster();

        print('Abhishek bhai, fetched ${roomsList.length} rooms with ${roomLocations.length} locations (MASTER)');
      } else {
        print('Abhishek bhai, no rooms found in database');
      }
    } catch (e) {
      print('Abhishek bhai, error in fetchRoomsAndLocations: $e');
      Get.snackbar('Error', 'Abhishek bhai, failed to fetch data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  bool _isInvalidAddress(String address) {
    RegExp invalidPattern = RegExp(r'^\d+[/-]\d+$');
    return invalidPattern.hasMatch(address.trim());
  }

  String _formatAddress(String address) {
    if (_isInvalidAddress(address)) {
      return "$address, Delhi, India";
    }
    return address;
  }

  // -------------------------------
  // Location & Live updates
  // -------------------------------
  Future<void> _getCurrentLocationAndListen() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      isLocationAvailable.value = false;
      roomLocations.forEach((location) => location['distance'] = null);
      roomLocations.refresh();
      print('Abhishek bhai, location service off hai, distances clear kar diya');
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.deniedForever) {
        isLocationAvailable.value = false;
        roomLocations.forEach((location) => location['distance'] = null);
        roomLocations.refresh();
        print('Abhishek bhai, permission permanently denied');
        return;
      }
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        isLocationAvailable.value = false;
        roomLocations.forEach((location) => location['distance'] = null);
        roomLocations.refresh();
        print('Abhishek bhai, permission denied');
        return;
      }
    }

    try {
      currentLocation.value = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      isLocationAvailable.value = true;
      _updateDistances();
      print('Abhishek bhai, initial location mil gayi: ${currentLocation.value}');
    } catch (e) {
      print('Abhishek bhai, location fetch error: $e');
      isLocationAvailable.value = false;
      roomLocations.forEach((location) => location['distance'] = null);
      roomLocations.refresh();
    }

    locationSubscription?.cancel();
    locationSubscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, distanceFilter: 10),
    ).listen((Position position) {
      currentLocation.value = position;
      isLocationAvailable.value = true;
      _updateDistances();
      print('Abhishek bhai, location updated real-time: $position');
    }, onError: (error) {
      print('Abhishek bhai, position stream error: $error');
      isLocationAvailable.value = false;
      roomLocations.forEach((location) => location['distance'] = null);
      roomLocations.refresh();
    });
  }

  void _updateDistances() {
    if (!isLocationAvailable.value || currentLocation.value == null) {
      for (var location in roomLocations) {
        location['distance'] = null;
      }
      roomLocations.refresh();
      // Clear displayed distances too
      distances.assignAll(List.generate(displayedRooms.length, (_) => null));
      distances.refresh();
      return;
    }

    for (var location in roomLocations) {
      if (location['latitude'] != null && location['longitude'] != null) {
        double distanceInMeters = Geolocator.distanceBetween(
          currentLocation.value!.latitude,
          currentLocation.value!.longitude,
          location['latitude'],
          location['longitude'],
        );
        location['distance'] = distanceInMeters / 1000; // store km
      } else {
        location['distance'] = null;
      }
    }
    roomLocations.refresh();

    // Update roomsList distances to reflect new location and resort
    for (var i = 0; i < roomsList.length; i++) {
      final rid = roomsList[i]['roomId'];
      final loc = roomLocations.firstWhere((l) => l['roomId'] == rid, orElse: () => {});
      if (loc.isNotEmpty && loc['distance'] != null) {
        roomsList[i]['distance'] = loc['distance'];
      } else {
        roomsList[i]['distance'] = null;
      }
    }

    // sort by distance again and rebuild displayed slice from start
    roomsList.sort((a, b) {
      double da = a['distance'] == null ? double.infinity : (a['distance'] as double);
      double db = b['distance'] == null ? double.infinity : (b['distance'] as double);
      return da.compareTo(db);
    });

    // Rebuild display from start so pagination shows nearest first
    _initDisplayedRoomsFromSortedMaster();
  }

  // -------------------------------
  // Auxiliary helpers
  // -------------------------------
  void _syncAuxListsForDisplayed() {
    // Ensure master aux lists are at least as long as roomsList (so indices match)
    if (currentIndexList.length < roomsList.length) {
      final toAdd = roomsList.length - currentIndexList.length;
      for (int i = 0; i < toAdd; i++) {
        currentIndexList.add(0.obs);
      }
    }
    if (isFavoriteList.length < roomsList.length) {
      final toAdd = roomsList.length - isFavoriteList.length;
      for (int i = 0; i < toAdd; i++) {
        isFavoriteList.add(false.obs);
      }
    }

    currentIndexList.refresh();
    isFavoriteList.refresh();
    displayedRooms.refresh();
  }

  // -------------------------------
  // The rest of your functions (unchanged)
  // -------------------------------
  Future<void> updateUserProfileImage() async {
    if (!_isActive.value) {
      Get.log('Abhishek bhai, skipping updateUserProfileImage as controller is paused');
      return;
    }

    try {
      if (_auth.currentUser == null) {
        print('Abhishek bhai, user not logged in, skipping profile image update');
        return;
      }

      final userId = _auth.currentUser!.uid;
      final profileImageUrl = _auth.currentUser!.photoURL;

      if (profileImageUrl != null) {
        await _usersRef.child(userId).child('profileImage').set(profileImageUrl);
        profileImages[userId] = profileImageUrl;
        print('Abhishek bhai, updated profile image for user $userId: $profileImageUrl');
      } else {
        print('Abhishek bhai, no profile image found in Google Auth for user $userId');
      }
    } catch (e) {
      print('Abhishek bhai, error updating profile image: $e');
    }
  }

  Future<String?> getUserContactNumber(String? userId) async {
    if (!_isActive.value) {
      Get.log('Abhishek bhai, skipping getUserContactNumber as controller is paused');
      return 'N/A';
    }

    try {
      if (userId == null || userId.isEmpty) {
        print('Abhishek bhai, userId null ya khali hai');
        return 'N/A';
      }

      DataSnapshot snapshot =
      await _usersRef.child(userId).child('contactNumber').get();
      if (snapshot.exists && snapshot.value != null) {
        String contactNumber = snapshot.value as String;
        print('Abhishek bhai, user $userId ka contact number: $contactNumber');
        return contactNumber;
      }
      print('Abhishek bhai, user $userId ka contact number nahi mila');
      return 'N/A';
    } catch (e) {
      print('Abhishek bhai, contact number fetch karne mein error: $e');
      return 'N/A';
    }
  }

  Future<String?> getUserName(String? userId) async {
    if (!_isActive.value) {
      Get.log('Abhishek bhai, skipping getUserName as controller is paused');
      return null;
    }

    try {
      if (userId == null || userId.isEmpty) {
        print('Abhishek bhai, userId null ya khali hai for getUserName');
        return null;
      }

      DataSnapshot snapshot =
      await _userProfileRef.child(userId).child('name').get();
      if (snapshot.exists && snapshot.value != null) {
        String name = snapshot.value as String;
        print('Abhishek bhai, user $userId ka name: $name');
        return name;
      }
      print('Abhishek bhai, user $userId ka name nahi mila');
      return null;
    } catch (e) {
      print('Abhishek bhai, error fetching name for user $userId: $e');
      return null;
    }
  }

  Future<void> fetchFavorites() async {
    if (!_isActive.value) {
      Get.log('Abhishek bhai, skipping fetchFavorites as controller is paused');
      return;
    }

    try {
      if (_auth.currentUser == null) return;

      final userId = _auth.currentUser!.uid;
      final favoritesRef = _usersRef.child(userId).child('favorites');
      DataSnapshot snapshot = await favoritesRef.get();

      if (snapshot.exists && snapshot.value != null) {
        Map<dynamic, dynamic> favorites = snapshot.value as Map<dynamic, dynamic>;
        for (int i = 0; i < roomsList.length; i++) {
          var roomId = roomsList[i]['roomId'];
          isFavoriteList[i].value = favorites.containsKey(roomId);
        }
      }
    } catch (e) {
      print('Abhishek bhai, error fetching favorites: $e');
      Get.snackbar('Error', 'Abhishek bhai, failed to fetch favorites: $e');
    }
  }

  Future<void> toggleFavorite(int index) async {
    if (!_isActive.value) {
      Get.log('Abhishek bhai, skipping toggleFavorite as controller is paused');
      return;
    }

    try {
      if (_auth.currentUser == null) {
        Get.toNamed(RMNavigation.loging);
        return;
      }

      // index here is index inside displayedRooms
      final masterIndex = roomsList.indexWhere((r) => r['roomId'] == displayedRooms[index]['roomId']);
      if (masterIndex == -1) return;

      final userId = _auth.currentUser!.uid;
      final roomId = roomsList[masterIndex]['roomId'];
      final favoritesRef = _usersRef.child(userId).child('favorites').child(roomId);

      if (isFavoriteList[masterIndex].value) {
        await favoritesRef.remove();
        isFavoriteList[masterIndex].value = false;
        print('Abhishek bhai, removed room $roomId from favorites');
      } else {
        await favoritesRef.set(true);
        isFavoriteList[masterIndex].value = true;
        print('Abhishek bhai, added room $roomId to favorites');
      }
    } catch (e) {
      print('Abhishek bhai, error toggling favorite: $e');
      Get.snackbar('Error', 'Abhishek bhai, failed to update favorite: $e');
    }
  }

  Future<Map<String, dynamic>> getRoomById(String roomId) async {
    if (!_isActive.value) {
      Get.log('Abhishek bhai, skipping getRoomById as controller is paused');
      return <String, dynamic>{};
    }

    try {
      var room = roomsList.firstWhere(
            (r) => r['roomId'] == roomId,
        orElse: () => <String, dynamic>{},
      );
      if (room.isNotEmpty) {
        print('Abhishek bhai, room $roomId found in roomsList: $room');
        return room;
      }

      DataSnapshot snapshot = await _database.child(roomId).get();
      if (snapshot.exists && snapshot.value != null) {
        Map<String, dynamic> roomData =
        Map<String, dynamic>.from(snapshot.value as Map);
        roomData['roomId'] = roomId;
        roomsList.add(roomData);
        isFavoriteList.add(false.obs);
        currentIndexList.add(0.obs);
        await fetchFavorites();
        print('Abhishek bhai, room $roomId fetched from Firebase: $roomData');
        return roomData;
      }
      print('Abhishek bhai, room $roomId not found in Firebase');
      return <String, dynamic>{};
    } catch (e) {
      print('Abhishek bhai, error fetching room $roomId: $e');
      return <String, dynamic>{};
    }
  }

  Future<String?> getUserProfileImage(String? userId) async {
    if (!_isActive.value) {
      Get.log('Abhishek bhai, skipping getUserProfileImage as controller is paused');
      return null;
    }

    try {
      if (userId == null || userId.isEmpty) {
        print('Abhishek bhai, userId is null or empty');
        return null;
      }

      if (profileImages.containsKey(userId)) {
        print('Abhishek bhai, returning cached profile image for user $userId');
        return profileImages[userId];
      }

      DataSnapshot snapshot =
      await _usersRef.child(userId).child('profileImage').get();
      if (snapshot.exists && snapshot.value != null) {
        String profileImage = snapshot.value as String;
        profileImages[userId] = profileImage;
        print('Abhishek bhai, profile image for user $userId: $profileImage');
        return profileImage;
      }
      print('Abhishek bhai, no profile image found for user $userId');
      return null;
    } catch (e) {
      print('Abhishek bhai, error fetching profile image for user $userId: $e');
      return null;
    }
  }

  Future<Map<String, double>> getLatLongFromAddress(String address) async {
    if (!_isActive.value) {
      Get.log('Abhishek bhai, skipping getLatLongFromAddress as controller is paused');
      return {'latitude': 0.0, 'longitude': 0.0};
    }

    try {
      print('Abhishek bhai, address se lat-long nikal raha hoon: $address');
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        double latitude = locations.first.latitude;
        double longitude = locations.first.longitude;
        print(
            'Abhishek bhai, lat-long mil gaya - Lat: $latitude, Long: $longitude');
        return {'latitude': latitude, 'longitude': longitude};
      } else {
        print('Abhishek bhai, address ke liye lat-long nahi mila: $address');
        return {'latitude': 0.0, 'longitude': 0.0};
      }
    } catch (e) {
      print('Abhishek bhai, lat-long fetch karne mein error: $e');
      return {'latitude': 0.0, 'longitude': 0.0};
    }
  }

  Future<void> openGoogleMapsRoute(
      double destinationLat, double destinationLng) async {
    if (!_isActive.value) {
      Get.log('Abhishek bhai, skipping openGoogleMapsRoute as controller is paused');
      return;
    }

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar("Error", "Location services are disabled.");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission != LocationPermission.whileInUse &&
            permission != LocationPermission.always) {
          Get.snackbar("Error", "Location permission denied.");
          return;
        }
      }

      Position currentLocation;
      try {
        currentLocation = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
      } catch (e) {
        Get.snackbar("Error", "Failed to get current location: $e");
        return;
      }

      final String googleMapsUrl =
          "google.navigation:q=$destinationLat,$destinationLng&mode=d";
      final Uri uri = Uri.parse(googleMapsUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        final String fallbackUrl =
            "https://www.google.com/maps/dir/?api=1&destination=$destinationLat,$destinationLng";
        final Uri fallbackUri = Uri.parse(fallbackUrl);
        if (await canLaunchUrl(fallbackUri)) {
          await launchUrl(fallbackUri);
        } else {
          print("Abhishek:- print lat long $destinationLat,$destinationLng");
          Get.snackbar("Error", "Could not open Google Maps.");
        }
      }
    } catch (e) {
      Get.snackbar("Error", "An error occurred: $e");
    }
  }

  Future<void> refreshData() async {
    await fetchRoomsAndLocations();
    print('Abhishek bhai, data refreshed on tab change or pull');
  }
}
