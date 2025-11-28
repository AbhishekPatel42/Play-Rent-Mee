// // import 'package:abhishek/Screens/view/Dashboard.dart';
// // import 'package:abhishek/utils/widgets/AppBar.dart';
// // import 'package:flutter/cupertino.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/widgets.dart';
// //
// // class HomePage extends StatefulWidget {
// //   const HomePage({super.key});
// //
// //   @override
// //   State<HomePage> createState() => _HomePageState();
// // }
// //
// // class _HomePageState extends State<HomePage> {
// //   String searchText = "";
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final height = MediaQuery.of(context).size.height;
// //     final width = MediaQuery.of(context).size.width;
// //
// //     return Scaffold(
// //         appBar: RMhomeAppbar(
// //           title: 'Rent Me',
// //           ledin: false,
// //         ),
// //         body: Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 0),
// //           child: SingleChildScrollView(
// //             child: Column(
// //               children: [
// //                 // SizedBox(
// //                 //   height: height * 0.04,
// //                 // ),
// //
// //                 SizedBox(height: height * 0.02),
// //                 DashboardPage(),
// //               ],
// //             ),
// //           ),
// //         ));
// //   }
// // }
//
// import 'package:abhishek/Screens/view/Dashboard.dart';
// import 'package:abhishek/utils/widgets/AppBar.dart';
// import 'package:flutter/material.dart';
//
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   String searchText = "";
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       appBar: RMhomeAppbar(
//         title: 'Rent Me',
//         ledin: false,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 0),
//         child: Column(
//             children: [
//               SizedBox(height: height * 0.02),
//               Expanded(
//                  // height: 2000,
//                   child: DashboardPage()),
//             ],
//           ),
//       ),
//     );
//   }
// }