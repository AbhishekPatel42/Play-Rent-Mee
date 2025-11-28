// import 'dart:async';
// import 'package:abhishek/utils/helper/assets.dart';
// import 'package:abhishek/utils/helper/navigation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_database/firebase_database.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import '../../controllers/login_controller.dart';
// import '../../main.dart';
// import '../authPages/complite_profile.dart';
// import 'package:abhishek/constanc/notification_services.dart'; // Import
//
// class SplashScreen extends StatefulWidget {
//   @override
//   _SplashScreenState createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen> {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final DatabaseReference _database = FirebaseDatabase.instance.ref();
//
//   @override
//   void initState() {
//     super.initState();
//     // Get.put(AuthController());
//
//     Timer(Duration(seconds: 3), () async {
//       await _handleInitialNotification(); // Pehle notification
//       await _handleAuthFlow();            // Phir login
//     });
//   }
//
//   Future<void> _handleInitialNotification() async {
//     try {
//       final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
//       if (initialMessage != null && initialMessage.data['roomId'] != null) {
//         final roomId = initialMessage.data['roomId'] as String;
//
//         // Wait for context
//         await Future.doWhile(() async {
//           await Future.delayed(const Duration(milliseconds: 100));
//           final ctx = bwGlobalContext.currentContext;
//           return ctx == null || !ctx.mounted;
//         });
//
//         // Public method call
//         await NotificationService.navigateToDetailScreen(roomId);
//         return; // Stop further navigation
//       }
//     } catch (e) {
//       print("Initial message error: $e");
//     }
//   }
//
//   // Step 2: Normal auth flow
//   Future<void> _handleAuthFlow() async {
//     try {
//       final authController = Get.find<AuthController>();
//       final isLoggedIn = await authController.isUserLoggedIn();
//
//       if (isLoggedIn && _auth.currentUser != null) {
//         final snapshot = await _database
//             .child('userprofile')
//             .child(_auth.currentUser!.uid)
//             .get();
//
//         if (snapshot.exists) {
//           Get.offAllNamed(RMNavigation.bottomBar);
//         } else {
//           Get.offAll(() => CompliteProfileScreen(isFirstTime: true));
//         }
//       } else {
//         Get.offAllNamed(RMNavigation.welcome);
//       }
//     } catch (e) {
//       Get.offAllNamed(RMNavigation.welcome);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: const SystemUiOverlayStyle(
//         statusBarColor: Colors.white,
//         statusBarIconBrightness: Brightness.dark,
//         systemNavigationBarColor: Colors.white,
//       ),
//       child: Scaffold(
//         body: Center(
//           child: Image.asset(
//             RMAssets.splashlogo,
//             width: width * 0.43,
//             height: height * 0.43,
//             fit: BoxFit.contain,
//           ),
//         ),
//       ),
//     );
//   }
// }

// splash_screen.dart

/*

import 'dart:async';
import 'package:abhishek/utils/helper/assets.dart';
import 'package:abhishek/utils/helper/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../../controllers/login_controller.dart';
import '../../main.dart';
import '../../utils/helper/no_internate_checker.dart';
import '../authPages/complite_profile.dart';
import 'package:abhishek/constanc/notification_services.dart';
// import 'package:abhishek/utils/app_state.dart'; // ← YE ADD KARO

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  @override
  void initState() {
    super.initState();

    // ← YE LINE ADD KARO: Splash ke time banner hide
    AppState.showInternetBanner = false;

    Timer(Duration(seconds: 3), () async {
      await _handleInitialNotification();
      await _handleAuthFlow();
    });
  }

  Future<void> _handleInitialNotification() async {
    try {
      final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
      if (initialMessage != null && initialMessage.data['roomId'] != null) {
        final roomId = initialMessage.data['roomId'] as String;

        await Future.doWhile(() async {
          await Future.delayed(const Duration(milliseconds: 100));
          final ctx = bwGlobalContext.currentContext;
          return ctx == null || !ctx.mounted;
        });

        await NotificationService.navigateToDetailScreen(roomId);
        return;
      }
    } catch (e) {
      print("Initial message error: $e");
    }
  }

  Future<void> _handleAuthFlow() async {
    try {
      final authController = Get.find<AuthController>();
      final isLoggedIn = await authController.isUserLoggedIn();

      // ← YE LINE ADD KARO: Navigation se pehle banner dikhao
      AppState.showInternetBanner = true;

      if (isLoggedIn && _auth.currentUser != null) {
        final snapshot = await _database
            .child('userprofile')
            .child(_auth.currentUser!.uid)
            .get();

        if (snapshot.exists) {
          Get.offAllNamed(RMNavigation.bottomBar);
        } else {
          Get.offAll(() => CompliteProfileScreen(isFirstTime: true));
        }
      } else {
        Get.offAllNamed(RMNavigation.welcome);
      }
    } catch (e) {
      AppState.showInternetBanner = true; // ← Yahan bhi
      Get.offAllNamed(RMNavigation.welcome);
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        body: Center(
          child: Image.asset(
            RMAssets.splashlogo,
            width: width * 0.43,
            height: height * 0.43,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}*/

// upar vala code puri tara se sai hai

import 'dart:async';
import 'package:abhishek/utils/helper/assets.dart';
import 'package:abhishek/utils/helper/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import '../../controllers/login_controller.dart';
import '../../main.dart';
import '../../utils/helper/no_internate_checker.dart';
import '../authPages/complite_profile.dart';
import 'package:abhishek/constanc/notification_services.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  @override
  void initState() {
    super.initState();

    // Internet banner hide karo
    AppState.showInternetBanner = false;

    // 3 second baad flow start
    Timer(const Duration(seconds: 3), () async {
      await _handleInitialNotification();
      await _handleAuthFlow();
    });
  }

  // Step 1: Terminated state notification
  Future<void> _handleInitialNotification() async {
    try {
      await NotificationService.checkInitialMessage();
    } catch (e) {
      print("Initial notification error: $e");
    }
  }

  // Step 2: Auth + Normal Flow
  Future<void> _handleAuthFlow() async {
    try {
      final authController = Get.find<AuthController>();
      final isLoggedIn = await authController.isUserLoggedIn();

      // Internet banner dikhao
      AppState.showInternetBanner = true;

      if (isLoggedIn && _auth.currentUser != null) {
        final snapshot = await _database
            .child('userprofile')
            .child(_auth.currentUser!.uid)
            .get();

        if (snapshot.exists) {
          Get.offAllNamed(RMNavigation.bottomBar);
        } else {
          Get.offAll(() => CompliteProfileScreen(isFirstTime: true));
        }
      } else {
        Get.offAllNamed(RMNavigation.welcome);
      }
    } catch (e) {
      print("Auth error: $e");
      AppState.showInternetBanner = true;
      Get.offAllNamed(RMNavigation.welcome);
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        body: Center(
          child: Image.asset(
            RMAssets.splashlogo,
            width: width * 0.43,
            height: height * 0.43,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}