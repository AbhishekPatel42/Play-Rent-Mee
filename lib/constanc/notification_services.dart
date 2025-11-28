// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:firebase_database/firebase_database.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
//
// import '../Screens/view/Details_screens.dart';
// import '../main.dart';
//
// class NotificationService {
//   static final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//   static final DatabaseReference _database = FirebaseDatabase.instance.ref();
//   static final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//
//   // Initialize local notifications
//   static Future<void> initializeLocalNotifications() async {
//     const AndroidInitializationSettings androidSettings =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     const InitializationSettings initSettings =
//     InitializationSettings(android: androidSettings);
//
//     await _localNotificationsPlugin.initialize(
//       initSettings,
//       /* onDidReceiveNotificationResponse: (response) {
//         if (response.payload != null) {
//           _handleNotificationTap(response.payload);
//         }
//       },*/
//       onDidReceiveNotificationResponse: (response) {
//         if (response.payload != null) {
//           NotificationService._navigateToDetailScreen(response.payload!);
//         }
//       },
//     );
//   }
//
//   // Show local notification
//   static Future<void> showLocalNotification(
//       String title,
//       String body, {
//         String? payload,
//       }) async {
//     const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
//       'channel_id',
//       'channel_name',
//       importance: Importance.max,
//       priority: Priority.high,
//     );
//
//     const NotificationDetails platformDetails =
//     NotificationDetails(android: androidDetails);
//
//     await _localNotificationsPlugin.show(
//       0,
//       title,
//       body,
//       platformDetails,
//       payload: payload,
//     );
//   }
//
//   // Main initialize
//   static Future<void> initialize() async {
//     await initializeLocalNotifications();
//
//     // Request permission
//     final settings = await _firebaseMessaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//     print(settings.authorizationStatus == AuthorizationStatus.authorized
//         ? "Notification permission granted"
//         : "Notification permission denied");
//
//     // Foreground
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print('Foreground message: ${message.notification?.title}');
//       showLocalNotification(
//         message.notification?.title ?? 'Notification',
//         message.notification?.body ?? 'New message',
//         payload: message.data['roomId'],
//       );
//     });
//
//     // Background (app opened from background)
//     // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//     //   _handleNotificationTap(message.data['roomId']);
//     // });
//
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       final roomId = message.data['roomId'] as String?;
//       if (roomId != null) {
//         NotificationService._navigateToDetailScreen(roomId);
//       }
//     });
//
//     // Background handler (data-only)
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//
//     // Save FCM token
//     final user = FirebaseAuth.instance.currentUser;
//     if (user != null) {
//       final token = await _firebaseMessaging.getToken();
//       if (token != null) {
//         await _database.child('userFCMtoken').child(user.uid).set({
//           'fcmToken': token,
//           'uid': user.uid,
//           'lastLogin': DateTime.now().toIso8601String(),
//         });
//       }
//     }
//   }
//
//   // Background handler
//   static Future<void> _firebaseMessagingBackgroundHandler(
//       RemoteMessage message) async {
//     print('Background message: ${message.messageId}');
//   }
//
//   static Future<void> _navigateToDetailScreen(String roomId) async {
//     // Wait for context
//     await Future.doWhile(() async {
//       await Future.delayed(const Duration(milliseconds: 100));
//       final ctx = bwGlobalContext.currentContext;
//       return ctx == null || !ctx.mounted;
//     });
//
//     final context = bwGlobalContext.currentContext!;
//     if (!context.mounted) return;
//
//     try {
//       final snapshot = await _database.child('rooms').child(roomId).get();
//       if (!snapshot.exists) {
//         Get.snackbar('Error', 'Room not found');
//         Get.toNamed('/notification');
//         return;
//       }
//
//       final roomData = Map<String, dynamic>.from(snapshot.value as Map);
//       final price = int.tryParse(roomData['monthly_rent']?.toString() ?? '0') ?? 0;
//       final title = roomData['address']?.toString() ?? 'Room';
//       final roomType = roomData['bedroom_type']?.toString() ?? 'Unknown';
//       final roomImage = roomData['image_urls'] != null
//           ? List<String>.from(roomData['image_urls'])
//           : ['assets/Images/placeholder.jpg'];
//       final latitude = roomData['latitude']?.toDouble() ?? 0.0;
//       final longitude = roomData['longitude']?.toDouble() ?? 0.0;
//
//      /* Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(
//           builder: (_) => DetailScreen(
//             price: price,
//             title: title,
//             roomType: roomType,
//             roomData: roomData,
//             roomImage: roomImage,
//             latitude: latitude,
//             longitude: longitude,
//             hide: "hide",
//           ),
//         ),
//             (route) => false,
//       );*/
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => DetailScreen(
//             price: price,
//             title: title,
//             roomType: roomType,
//             roomData: roomData,
//             roomImage: roomImage,
//             latitude: latitude,
//             longitude: longitude,
//             hide: "hide",
//           ),
//         ),
//       );
//
//
//     } catch (e) {
//       print("Navigation error: $e");
//       Get.snackbar('Error', 'Failed to load room');
//     }
//   }
//
//   // PUBLIC METHOD — SplashScreen yahan se call karega
//   static Future<void> navigateToDetailScreen(String roomId) async {
//     await _navigateToDetailScreen(roomId);
//   }
//
//   // Handle tap (for foreground & background)
//   static void _handleNotificationTap(String? roomId) {
//     if (roomId != null && roomId.isNotEmpty) {
//       navigateToDetailScreen(roomId); // Public method use karo
//     } else {
//       Get.toNamed('/notification');
//     }
//   }
//
//   static Future<void> navigateFromInitialMessage(String roomId) async {
//     await _navigateToDetailScreen(roomId);
//   }
// }
//

import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../Screens/view/Details_screens.dart';
import '../main.dart'; // bwGlobalContext ke liye

class NotificationService {
  static final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  static final DatabaseReference _database = FirebaseDatabase.instance.ref();
  static final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  // ====================== NAVIGATION TO DETAIL SCREEN ======================
  static Future<void> _navigateToDetailScreen(String roomId) async {
    try {
      final snapshot = await _database.child('rooms').child(roomId).get();
      if (!snapshot.exists) {
        Get.snackbar('Error', 'Room not found');
        Get.toNamed('/notification');
        return;
      }

      final roomData = Map<String, dynamic>.from(snapshot.value as Map);
      final price = int.tryParse(roomData['monthly_rent']?.toString() ?? '0') ?? 0;
      final title = roomData['address']?.toString() ?? 'Room';
      final roomType = roomData['bedroom_type']?.toString() ?? 'Unknown';
      final roomImage = roomData['image_urls'] != null
          ? List<String>.from(roomData['image_urls'])
          : ['assets/Images/placeholder.jpg'];
      final latitude = roomData['latitude']?.toDouble() ?? 0.0;
      final longitude = roomData['longitude']?.toDouble() ?? 0.0;

      Get.to(() => DetailScreen(
        price: price,
        title: title,
        roomType: roomType,
        roomData: roomData,
        roomImage: roomImage,
        latitude: latitude,
        longitude: longitude,
        hide: "hide",
      ));
    } catch (e) {
      print("Navigation error: $e");
      Get.snackbar('Error', 'Failed to load room');
    }
  }

  // Handle payload (roomId)
  static void _handleNavigation(Map<String, dynamic> data) {
    final roomId = data['roomId'] as String?;
    if (roomId != null && roomId.isNotEmpty) {
      _navigateToDetailScreen(roomId);
    } else {
      Get.toNamed('/notification');
    }
  }

  // ====================== INITIALIZE ======================
  static Future<void> initialize() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);

    await _localNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (response) async {
        if (response.payload != null) {
          final data = jsonDecode(response.payload!);
          _handleNavigation(data);
        }
      },
    );

    final settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("Notification permission granted");

      // Foreground
      FirebaseMessaging.onMessage.listen((message) async {
        await _showLocalNotification(message);
        await _storeNotificationLocally(message);
      });

      // Background tap
      FirebaseMessaging.onMessageOpenedApp.listen((message) {
        _handleNavigation(message.data);
      });

      // Background handler
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

      // Save token
      await _fetchAndSaveToken();
      _firebaseMessaging.onTokenRefresh.listen(_saveTokenToPrefs);
    }
  }

  // ====================== TERMINATED STATE (SPLASH ME CALL) ======================
  static Future<bool> checkInitialMessage() async {
    final initialMessage = await _firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      print("App terminated se khula: ${initialMessage.data}");

      // GetX ready hone do
      await Future.delayed(const Duration(milliseconds: 600));

      final roomId = initialMessage.data['roomId'] as String?;
      if (roomId != null && roomId.isNotEmpty) {
        _navigateToDetailScreen(roomId);
      } else {
        Get.offAllNamed('/notification');
      }
      return true;
    }
    return false;
  }

  // ====================== SHOW LOCAL NOTIFICATION ======================
  static Future<void> _showLocalNotification(RemoteMessage message) async {
    const androidDetails = AndroidNotificationDetails(
      'room_channel',
      'Room Alerts',
      channelDescription: 'Room booking notifications',
      importance: Importance.max,
      priority: Priority.high,
    );

    final payload = jsonEncode({'roomId': message.data['roomId']});

    await _localNotificationsPlugin.show(
      DateTime.now().hashCode,
      message.notification?.title ?? 'New Room',
      message.notification?.body ?? 'Tap to view',
      const NotificationDetails(android: androidDetails),
      payload: payload,
    );
  }

  // ====================== STORE LOCALLY ======================
  static Future<void> _storeNotificationLocally(RemoteMessage message) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList("local_notifications") ?? [];
    final entry =
        "${message.notification?.title}|${message.notification?.body}|${DateTime.now().toIso8601String()}|${message.data['roomId']}";
    list.add(entry);
    if (list.length > 50) list.removeAt(0);
    await prefs.setStringList("local_notifications", list);
  }

  // ====================== FCM TOKEN ======================
  static Future<String?> _fetchAndSaveToken({int retries = 3}) async {
    for (int i = 0; i < retries; i++) {
      try {
        final token = await _firebaseMessaging.getToken();
        if (token != null) {
          await _saveTokenToPrefs(token);

          final user = FirebaseAuth.instance.currentUser;
          if (user != null) {
            await _database.child('userFCMtoken').child(user.uid).set({
              'fcmToken': token,
              'uid': user.uid,
              'lastLogin': DateTime.now().toIso8601String(),
            });
          }
          print("FCM Token: $token");
          return token;
        }
      } catch (e) {
        print("Token error: $e");
      }
      await Future.delayed(const Duration(seconds: 2));
    }
    return null;
  }

  static Future<void> _saveTokenToPrefs(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("fcmtoken", token);
  }

  // ====================== PUBLIC METHOD ======================
  static Future<void> navigateToDetailScreen(String roomId) async {
    await _navigateToDetailScreen(roomId);
  }
}

// ====================== BACKGROUND HANDLER ======================
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Background message: ${message.messageId}");
  await NotificationService._showLocalNotification(message);
  await NotificationService._storeNotificationLocally(message);
}