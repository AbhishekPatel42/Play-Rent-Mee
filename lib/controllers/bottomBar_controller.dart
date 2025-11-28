// // // import 'package:get/get.dart';
// // // import 'package:get/get_core/src/get_main.dart';
// // // import 'dashboard_controller.dart';
// // //
// // // class BottomNavbarController extends GetxController {
// // //   var selectedIndex = 0.obs;
// // //   var role = ''.obs; // Role ko yahan store karenge
// // //
// // //   // Role set karne ka function
// // //   void setRole(String? newRole) {
// // //     role.value = newRole ?? '';
// // //   }
// // //
// // //   void changeTabIndex(int index) {
// // //     selectedIndex.value = index;
// // //     triggerDataFetch(index); // Tab change pe data fetch kar
// // //   }
// // //
// // //   void triggerDataFetch(int index) {
// // //     // Maan liya ek DashboardController hai jo rooms fetch karta hai
// // //     final roomController = Get.find<DashboardController>();
// // //     if (index == 0) {
// // //       // Home tab (DashboardPage) ke liye
// // //       roomController.fetchRooms();
// // //     } else if (role.value == 'owner' && index == 2) {
// // //       // My rooms tab ke liye, sirf owner ke case mein
// // //       roomController.fetchRooms();
// // //     }
// // //     // Aur baki tabs ke liye agar koi data fetch chahiye, yahan add kar
// // //   }
// // // }
// // import 'package:get/get.dart';
// // import 'dashboard_controller.dart';
// //
// // class BottomNavbarController extends GetxController {
// //   var selectedIndex = 0.obs;
// //   var role = ''.obs;
// //   bool _hasFetchedRooms = false;
// //
// //   void setRole(String? newRole) {
// //     if (role.value != newRole) {
// //       role.value = newRole ?? '';
// //       Get.log('Role changed: $newRole');
// //     }
// //   }
// //
// //   void changeTabIndex(int index) {
// //     if (selectedIndex.value != index) {
// //       selectedIndex.value = index;
// //       Get.log('Tab changed to index: $index');
// //       triggerDataFetch(index);
// //     }
// //   }
// //
// //   void triggerDataFetch(int index) {
// //     if (_hasFetchedRooms) return;
// //     final roomController = Get.put(DashboardController(), permanent: true);
// //     // Fetch rooms only for Dashboard (index 0) and MyRoomListPage (index 3 for owner)
// //     if (index == 0 || (role.value == 'owner' && index == 3)) {
// //       roomController.fetchRooms();
// //       _hasFetchedRooms = true;
// //       Get.log('Rooms fetched for index: $index');
// //     }
// //   }
// // }
//
// import 'package:get/get.dart';
// import 'dashboard_controller.dart';
//
// class BottomNavbarController extends GetxController {
//   var selectedIndex = 0.obs;
//   var role = ''.obs;
//   bool _hasFetchedRooms = false;
//
//   void setRole(String? newRole) {
//     if (role.value != newRole) {
//       role.value = newRole ?? '';
//       Get.log('Role changed: $newRole');
//     }
//   }
//
//   void changeTabIndex(int index) {
//     if (selectedIndex.value != index) {
//       // Pause DashboardController operations when switching to AddRoomScreens (index 2)
//       DashboardController? dashboardController;
//       try {
//         dashboardController = Get.find<DashboardController>(tag: 'DashboardController');
//       } catch (e) {
//         Get.log('Abhishek bhai, DashboardController not found: $e');
//         dashboardController = null;
//       }
//
//       if (dashboardController != null) {
//         if (index == 2) {
//           dashboardController.pauseOperations();
//         } else {
//           dashboardController.resumeOperations();
//         }
//       } else {
//         Get.log('Abhishek bhai, DashboardController is null, skipping pause/resume');
//       }
//
//       selectedIndex.value = index;
//       Get.log('Tab changed to index: $index');
//       triggerDataFetch(index);
//     }
//   }
//
//   void triggerDataFetch(int index) {
//     if (_hasFetchedRooms) return;
//     // Initialize DashboardController only if needed
//     final roomController = Get.put(DashboardController(), permanent: true, tag: 'DashboardController');
//     // Fetch rooms only for Dashboard (index 0) and MyRoomListPage (index 3 for owner)
//     if (index == 0 || (role.value == 'owner' && index == 3)) {
//       roomController.fetchRooms();
//       _hasFetchedRooms = true;
//       Get.log('Rooms fetched for index: $index');
//     } else {
//       Get.log('Skipping fetchRooms for index: $index');
//     }
//   }
// }