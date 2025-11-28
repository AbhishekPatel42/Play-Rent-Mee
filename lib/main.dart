
// import 'dart:async';
// import 'package:abhishek/testingfile.dart';
// import 'package:abhishek/utils/colors_screen.dart';
// import 'package:abhishek/utils/helper/navigation.dart';
// import 'package:abhishek/utils/helper/no_internate_checker.dart';
// import 'package:abhishek/utils/widgets/bottomBar.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
// import 'constanc/notification_services.dart';
// import 'controllers/dashboard_controller.dart';
// import 'controllers/login_controller.dart';
//
// final GlobalKey<NavigatorState> bwGlobalContext = GlobalKey<NavigatorState>();
//
// bool isBwGlobalContextMounted() {
//   return bwGlobalContext.currentContext != null &&
//       bwGlobalContext.currentContext!.mounted;
// }
//
// BuildContext? getBwGlobalContext() {
//   final context = bwGlobalContext.currentContext;
//   if (context != null && context.mounted) {
//     return context;
//   }
//   return null;
// }
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//
//   // Initialize FCM & Local Notifications
//   await NotificationService.initialize();
//
//   // Controllers
//   Get.put(DashboardController());
//   Get.put(AuthController());
//   Get.lazyPut(() => AuthController());
//
//   runApp(const MyApp());
// }
//
// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
//   late final StreamSubscription<InternetStatus> listener;
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       print('Starting network listener after first frame');
//       AutomaticNoConnectionDialog.startListening();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       navigatorKey: bwGlobalContext,
//       debugShowCheckedModeBanner: false,
//       initialRoute: RMNavigation.splash,
//       getPages: RMNavigation.routes,
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         useMaterial3: true,
//         primaryColor: ColorsClass.primaryColor,
//         colorScheme: ColorScheme.fromSeed(seedColor: ColorsClass.primaryColor),
//       ),
//       // home: PropertyDetailPage(property: {},),
//     );
//   }
//
//   @override
//   Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
//     switch (state) {
//       case AppLifecycleState.resumed:
//         if (getBwGlobalContext() != null) {
//           AutomaticNoConnectionDialog.startListening();
//         } else {
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             AutomaticNoConnectionDialog.startListening();
//           });
//         }
//         break;
//       case AppLifecycleState.paused:
//       case AppLifecycleState.detached:
//         AutomaticNoConnectionDialog.dispose();
//         break;
//       default:
//         break;
//     }
//   }
//
//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     AutomaticNoConnectionDialog.dispose();
//     super.dispose();
//   }
// }
/*

import 'dart:async';
import 'package:abhishek/testingfile.dart';
import 'package:abhishek/utils/colors_screen.dart';
import 'package:abhishek/utils/helper/navigation.dart';
// import 'package:abhishek/utils/helper/internet_status_banner.dart';
import 'package:abhishek/utils/helper/no_internate_checker.dart';
import 'package:abhishek/utils/widgets/bottomBar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'constanc/notification_services.dart';
import 'controllers/dashboard_controller.dart';
import 'controllers/login_controller.dart';

// Global Navigator Key
final GlobalKey<NavigatorState> bwGlobalContext = GlobalKey<NavigatorState>();

bool isBwGlobalContextMounted() {
  return bwGlobalContext.currentContext != null &&
      bwGlobalContext.currentContext!.mounted;
}

BuildContext? getBwGlobalContext() {
  final context = bwGlobalContext.currentContext;
  if (context != null && context.mounted) {
    return context;
  }
  return null;
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await NotificationService.initialize();

  // Controllers
  Get.put(DashboardController());
  Get.put(AuthController());
  Get.lazyPut(() => AuthController());

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: bwGlobalContext,
      debugShowCheckedModeBanner: false,
      initialRoute: RMNavigation.splash,
      getPages: RMNavigation.routes,
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: ColorsClass.primaryColor,
        colorScheme: ColorScheme.fromSeed(seedColor: ColorsClass.primaryColor),
      ),

      // builder: (context, child) {
      //   return InternetStatusBanner(child: child!);
      // },
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            viewInsets: MediaQuery.of(context).viewInsets, // keyboard safe
          ),
          child: InternetStatusBanner(child: child!), // No Scaffold wrap
        );
      },

    );
  }


  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
*/
//
// import 'dart:async';
// import 'package:abhishek/testingfile.dart';
// import 'package:abhishek/utils/colors_screen.dart';
// import 'package:abhishek/utils/helper/navigation.dart';
// import 'package:abhishek/utils/helper/no_internate_checker.dart';
// import 'package:abhishek/utils/widgets/bottomBar.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
// import 'constanc/notification_services.dart';
// import 'controllers/dashboard_controller.dart';
// import 'controllers/login_controller.dart';
//
// final GlobalKey<NavigatorState> bwGlobalContext = GlobalKey<NavigatorState>();
//
// bool isBwGlobalContextMounted() {
//   return bwGlobalContext.currentContext != null &&
//       bwGlobalContext.currentContext!.mounted;
// }
//
// BuildContext? getBwGlobalContext() {
//   final context = bwGlobalContext.currentContext;
//   if (context != null && context.mounted) {
//     return context;
//   }
//   return null;
// }
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//
//   // Initialize FCM & Local Notifications
//   await NotificationService.initialize();
//
//   // Controllers
//   Get.put(DashboardController());
//   Get.put(AuthController());
//   Get.lazyPut(() => AuthController());
//
//   runApp(const MyApp());
// }
//
// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
//   late final StreamSubscription<InternetStatus> listener;
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   print('Starting network listener after first frame');
//     //   AutomaticNoConnectionDialog.startListening();
//     // });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       navigatorKey: bwGlobalContext,
//       debugShowCheckedModeBanner: false,
//       initialRoute: RMNavigation.splash,
//       getPages: RMNavigation.routes,
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         useMaterial3: true,
//         primaryColor: ColorsClass.primaryColor,
//         colorScheme: ColorScheme.fromSeed(seedColor: ColorsClass.primaryColor),
//       ),
//       // home: PropertyDetailPage(property: {},),
//     );
//   }
// }
//
//   /*@override
//   Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
//     switch (state) {
//       case AppLifecycleState.resumed:
//         if (getBwGlobalContext() != null) {
//           AutomaticNoConnectionDialog.startListening();
//         } else {
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             AutomaticNoConnectionDialog.startListening();
//           });
//         }
//         break;
//       case AppLifecycleState.paused:
//       case AppLifecycleState.detached:
//         AutomaticNoConnectionDialog.dispose();
//         break;
//       default:
//         break;
//     }
//   }
//
//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     AutomaticNoConnectionDialog.dispose();
//     super.dispose();
//   }
// }*/


import 'dart:async';
import 'package:abhishek/testingfile.dart';
import 'package:abhishek/utils/colors_screen.dart';
import 'package:abhishek/utils/helper/navigation.dart';
// import 'package:abhishek/utils/helper/internet_status_banner.dart';
import 'package:abhishek/utils/helper/no_internate_checker.dart';
import 'package:abhishek/utils/widgets/bottomBar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'constanc/notification_services.dart';
import 'controllers/dashboard_controller.dart';
import 'controllers/login_controller.dart';

// Global Navigator Key
final GlobalKey<NavigatorState> bwGlobalContext = GlobalKey<NavigatorState>();

bool isBwGlobalContextMounted() {
  return bwGlobalContext.currentContext != null &&
      bwGlobalContext.currentContext!.mounted;
}

BuildContext? getBwGlobalContext() {
  final context = bwGlobalContext.currentContext;
  if (context != null && context.mounted) {
    return context;
  }
  return null;
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await NotificationService.initialize();

  // Controllers
  Get.put(DashboardController());
  Get.put(AuthController());
  Get.lazyPut(() => AuthController());

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: bwGlobalContext,
      debugShowCheckedModeBanner: false,
      initialRoute: RMNavigation.splash,
      getPages: RMNavigation.routes,
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: ColorsClass.primaryColor,
        colorScheme: ColorScheme.fromSeed(seedColor: ColorsClass.primaryColor),
      ),

      // builder: (context, child) {
      //   return InternetStatusBanner(child: child!);
      // },
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            viewInsets: MediaQuery.of(context).viewInsets, // keyboard safe
          ),
          child: InternetStatusBanner(child: child!), // No Scaffold wrap
        );
      },

    );
  }


  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
