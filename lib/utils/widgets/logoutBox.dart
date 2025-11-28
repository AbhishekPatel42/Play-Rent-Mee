// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// //
// // class RENTmeDialog {
// //   static void showConfirmationDialog({
// //     required String title,
// //     required String message,
// //     required VoidCallback onConfirm,
// //   }) {
// //     Get.defaultDialog(
// //       title: title,
// //       middleText: message,
// //       textConfirm: "Yes",
// //       textCancel: "No",
// //       confirmTextColor: Colors.white,
// //       backgroundColor: Colors.white,
// //       buttonColor: Colors.teal,
// //       onConfirm: onConfirm,
// //       onCancel: () {},
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
//
// class RENTmeDialog {
//   static void showConfirmationDialog({
//     required BuildContext context,
//     required String title,
//     required String message,
//     required VoidCallback onConfirm,
//   }) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text(title),
//           content: Text(message),
//           backgroundColor: Colors.white,
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop(); // Close the dialog
//               },
//               child: const Text("No"),
//             ),
//             TextButton(
//               onPressed: onConfirm,
//               style: TextButton.styleFrom(
//                 foregroundColor: Colors.white,
//                 backgroundColor: Colors.teal,
//               ),
//               child: const Text("Yes"),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../colors_screen.dart';

class RENTmeDialog {
  static void showConfirmationDialog({
    required BuildContext context,
    required String title,
    required String message,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false, // Bahar tap karne se band na ho
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top icon
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.teal.withOpacity(0.1),
                  ),
                  child: const Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.teal,
                    size: 40,
                  ),
                ),
                const SizedBox(height: 15),

                // Title
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 10),

                // Message
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Cancel button
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // Close the dialog
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.teal),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("No"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Confirm button
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // Close the dialog first
                          onConfirm(); // Run confirm action
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text("Yes",style: TextStyle(color: Colors.white),),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
