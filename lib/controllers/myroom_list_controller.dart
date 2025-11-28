import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/helper/navigation.dart';

class MyListController extends GetxController {
  var roomsList = <Map<String, dynamic>>[].obs;
  var isLoading = true.obs;
  var currentIndexList = <RxInt>[].obs;

  final DatabaseReference _database = FirebaseDatabase.instance.ref().child('rooms');
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void onInit() {
    super.onInit();
    fetchRooms();
  }

  // FETCH ROOMS (Only for current user - including disabled)
  Future<void> fetchRooms() async {
    try {
      isLoading.value = true;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        Get.toNamed(RMNavigation.loging);
        return;
      }

      print('Fetching rooms for user: ${currentUser.uid}');
      Query userRoomsRef = _database.orderByChild('userId').equalTo(currentUser.uid);
      DataSnapshot snapshot = await userRoomsRef.get();

      roomsList.clear();
      currentIndexList.clear();

      if (snapshot.exists && snapshot.value != null) {
        Map<dynamic, dynamic> rooms = snapshot.value as Map<dynamic, dynamic>;
        roomsList.assignAll(rooms.entries.map((entry) {
          Map<String, dynamic> roomData = Map<String, dynamic>.from(entry.value);
          roomData['roomId'] = entry.key;
          roomData['isActive'] = roomData['isActive'] ?? true; // default true
          return roomData;
        }).toList());

        currentIndexList.assignAll(List.generate(roomsList.length, (_) => 0.obs));
        print('Fetched ${roomsList.length} rooms');
      }
    } catch (e) {
      // Get.snackbar('Error', 'Failed to fetch rooms: $e');
      print('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // TOGGLE ROOM STATUS
  Future<void> toggleRoomStatus(String roomId, bool currentStatus) async {
    try {
      isLoading.value = true;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        Get.toNamed(RMNavigation.loging);
        return;
      }

      bool newStatus = !currentStatus;
      await _database.child(roomId).update({'isActive': newStatus});

      // Update local list
      int index = roomsList.indexWhere((r) => r['roomId'] == roomId);
      if (index != -1) {
        roomsList[index]['isActive'] = newStatus;
        roomsList.refresh();
      }

      Get.snackbar(

        'Success',
        newStatus ? 'Room Enabled' : 'Room Disabled',
        backgroundColor: newStatus ? Colors.green : Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      // Get.snackbar('Error', 'Failed to update: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // DELETE ROOM
  Future<void> deleteRoom(String roomId) async {
    try {
      isLoading.value = true;
      await _database.child(roomId).remove();

      int index = roomsList.indexWhere((r) => r['roomId'] == roomId);
      if (index != -1) {
        roomsList.removeAt(index);
        currentIndexList.removeAt(index);
      }

      Get.snackbar('Success', 'Room deleted', backgroundColor: Colors.green, colorText: Colors.white,snackPosition: SnackPosition.BOTTOM,);
    } catch (e) {
      // Get.snackbar('Error', 'Delete failed: $e');
    // } finally {
      isLoading.value = false;
    }
  }

  void updateCarouselIndex(int roomIndex, int pageIndex) {
    if (roomIndex < currentIndexList.length) {
      currentIndexList[roomIndex].value = pageIndex;
    }
  }
}