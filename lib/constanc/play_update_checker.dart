// // import 'package:new_version_plus/new_version_plus.dart';
// //
// // Future<void> checkAppVersion(context) async {
// //   final newVersion = NewVersionPlus(
// //     androidId: "com.rentmee.app",
// //   );
// //
// //   final status = await newVersion.getVersionStatus();
// //
// //   if (status != null && status.canUpdate) {
// //     newVersion.showUpdateDialog(
// //       context: context,
// //       versionStatus: status,
// //       dialogTitle: 'Update Available',
// //       dismissButtonText: 'Later',
// //       updateButtonText: 'Update Now',
// //     );
// //   }
// // }
//
// import 'package:flutter/cupertino.dart';
// import 'package:new_version_plus/new_version_plus.dart';
//
// Future<void> checkAppVersion(BuildContext context) async {
//   try {
//     final newVersion = NewVersionPlus(
//       androidId: "com.rentmee.app",
//       // iOSId: "your.ios.bundle.id", // agar iOS bhi support kar rahe ho
//     );
//
//     final status = await newVersion.getVersionStatus();
//
//     if (status != null) {
//       print("Local version: ${status.localVersion}");
//       print("Store version: ${status.storeVersion}");
//       print("Can update: ${status.canUpdate}");
//
//       if (status.canUpdate) {
//         newVersion.showUpdateDialog(
//           context: context,
//           versionStatus: status,
//           dialogTitle: 'Update Available',
//           dialogText: 'A new version is available! Please update to continue.',
//           dismissButtonText: 'Later',
//           updateButtonText: 'Update Now',
//           // launchMode: LaunchMode.external, // optional: direct Play Store
//         );
//       } else {
//         print("App is up to date!");
//       }
//     } else {
//       print("Failed to get version status.");
//     }
//   } catch (e) {
//     print("Error checking version: $e");
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:new_version_plus/new_version_plus.dart';

Future<void> checkAppVersion(BuildContext context) async {
  try {
    final newVersion = NewVersionPlus(
      androidId: "com.rentmee.app",
    );

    final status = await newVersion.getVersionStatus();

    print("=== VERSION CHECK DEBUG ===");
    print("Local version: ${status?.localVersion ?? 'NULL'}");
    print("Store version: ${status?.storeVersion ?? 'NULL'}");
    // print("Local version code: ${status?.localVersionCode ?? 'NULL'}");
    // print("Store version code: ${status?.storeVersionCode ?? 'NULL'}");
    print("Can update: ${status?.canUpdate ?? 'false'}");
    print("==========================");

    if (status != null && status.canUpdate) {
      print("UPDATE DIALOG SHOWING!");
      newVersion.showUpdateDialog(
        context: context,
        versionStatus: status,
        dialogTitle: 'Update Available!',
        dialogText: 'New version ${status.storeVersion} is available.',
        dismissButtonText: 'Later',
        updateButtonText: 'Update Now',
      );
    } else {
      print("No update available or failed to fetch.");
    }
  } catch (e) {
    print("Version check error: $e");
  }
}