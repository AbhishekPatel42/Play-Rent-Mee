// import 'dart:async';
// import 'package:abhishek/utils/helper/assets.dart';
// import 'package:abhishek/utils/helper/navigation.dart';
// import 'package:abhishek/utils/widgets/text_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter/widgets.dart';
// import 'package:get/get.dart';
//
// import '../../utils/helper/roles_screen.dart';
//
// class WelcomePage extends StatefulWidget {
//   @override
//   _WelcomePageState createState() => _WelcomePageState();
// }
//
// class _WelcomePageState extends State<WelcomePage> {
//   @override
//   void initState() {
//     super.initState();
//     //Timer(Duration(seconds: 3), () => Get.toNamed(RMNavigation.welcome));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return AnnotatedRegion<SystemUiOverlayStyle>(
//         value: const SystemUiOverlayStyle(
//           statusBarColor: Color.fromARGB(255, 212, 244, 241),
//           statusBarIconBrightness: Brightness.dark,
//           systemNavigationBarIconBrightness: Brightness.dark,
//           systemNavigationBarColor: Colors.white,
//         ),
//         child: Scaffold(
//           // backgroundColor:  Color(0xFF4E4E4E),
//           // backgroundColor: ColorsClass.splashColor,
//           body: Column(
//             children: [
//               Container(
//                 height: height * 0.35,
//                 // color: Colors.teal,
//                 decoration: BoxDecoration(
//                   color: Color.fromARGB(255, 212, 244, 241),
//                   // color: Color.fromARGB(255, 244, 233, 212),
//                   borderRadius: BorderRadius.only(
//                       bottomLeft: Radius.circular(88),
//                       bottomRight: Radius.circular(88)),
//                 ),
//                 child: Center(
//                   child: Container(child: Image.asset(RMAssets.splashlogo), width: width * 0.43,
//                     height: height * 0.43,),
//                 ),
//               ),
//               SizedBox(
//                 height: height * 0.03,
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(15.0),
//                 child: Column(
//                   children: [
//                     RMText(
//                       "Welcome To Rent Me",
//                       fontSize: 24,
//                       fontWeight: FontWeight.w500,
//                       color: Color.fromARGB(255, 10, 90, 155),
//                     ),
//                     RMText(
//                       "Select your role to get started:\n         Householder,Rental",
//                       fontSize: 18,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.black,
//                       // color: Color.fromARGB(255, 10, 90, 155),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: height * 0.04,
//               ),
//               InkWell(
//                 onTap: () async {
//                   await RoleService.saveUserRole('owner');
//                   Get.toNamed(RMNavigation.loging);},
//                 child: SizedBox(
//                   height: height * 0.15,
//                   width: double.infinity,
//                   child: Card(
//                     color: Colors.white,
//                     clipBehavior: Clip.hardEdge,
//                     elevation: 4,
//                     child: Row(
//                       children: [
//                         Image.asset(RMAssets.oanar),
//                         Padding(
//                           padding: const EdgeInsets.all(13.0),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               RMText(
//                                 "Owner",
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                               Row(
//                                 children: [
//                                   // RMText(
//                                   //   "Give you your room rent for\n best rental",
//                                   //   fontSize: 13,
//                                   //   maxLines: 2,
//                                   //   textOverflow: TextOverflow.clip,
//                                   // ),
//                                   Text("Give you your room rent\nfor vest rental",textAlign: TextAlign.start,maxLines: 2,),
//                                   SizedBox(
//                                     width: width * 0.05,
//                                   ),
//                                   Icon(
//                                     Icons.arrow_forward_ios_rounded,
//                                     color: Color.fromARGB(255, 10, 90, 155),
//                                   )
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 height: height * 0.003,
//               ),
//               InkWell(
//                 onTap: ()  async {
//                   await RoleService.saveUserRole('rental');
//                   Get.toNamed(RMNavigation.loging);} ,
//                 child: SizedBox(
//                   height: height * 0.15,
//                   width: double.infinity,
//                   child: Card(
//                     color: Colors.white,
//                     clipBehavior: Clip.hardEdge,
//                     elevation: 4,
//                     child: Row(
//                       children: [
//                         Image.asset(
//                           RMAssets.rental,
//                           width: 110,
//                         ),
//                         SizedBox(
//                           height: height * 0.02,
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(13.0),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               RMText(
//                                 "Rental",
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                               Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   RMText(
//                                     // "Find your best room for your\n near by",
//                                     "Find your best room for\nyour nearby",
//                                     fontSize: 13,
//                                     maxLines: 2,
//                                     textOverflow: TextOverflow.clip,
//                                   ),
//                                   // SizedBox(
//                                   //   width: width * 0.02,
//                                   // ),
//                                   Icon(
//                                     Icons.arrow_forward_ios_rounded,
//                                     color: Color.fromARGB(255, 10, 90, 155),
//                                   )
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ));
//   }
// }

import 'dart:async';
import 'package:abhishek/utils/helper/assets.dart';
import 'package:abhishek/utils/helper/navigation.dart';
import 'package:abhishek/utils/widgets/text_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../utils/helper/roles_screen.dart';

class WelcomePage extends StatefulWidget {
  @override
  _WelcomePageState createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  void initState() {
    super.initState();
    //Timer(Duration(seconds: 3), () => Get.toNamed(RMNavigation.welcome));
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color.fromARGB(255, 212, 244, 241),
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        body: Column(
          children: [
            Container(
              height: height * 0.35,
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 212, 244, 241),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(88),
                  bottomRight: Radius.circular(88),
                ),
              ),
              child: Center(
                child: Container(
                  child: Image.asset(RMAssets.splashlogo),
                  width: width * 0.43,
                  height: height * 0.43,
                ),
              ),
            ),
            SizedBox(height: height * 0.03),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  RMText(
                    // "Welcome To Rent Mee",
                    "Welcome aboard! Find your rental today.",
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 10, 90, 155),
                  ),
                  RMText(
                    "Select your role to get started:\n         House Owner, Renter",
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.04),

            // Owner Card
            InkWell(
              onTap: () async {
                await RoleService.saveUserRole('owner');
                Get.toNamed(RMNavigation.loging);
              },
              child: SizedBox(
                height: height * 0.15,
                width: double.infinity,
                child: Card(
                  color: Colors.white,
                  clipBehavior: Clip.hardEdge,
                  elevation: 4,
                  child: Row(
                    children: [
                      Image.asset(RMAssets.oanar),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(13.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RMText(
                                "Owner",
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(height: 4),
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      "List your room for rent\nat the best price",
                                      style: TextStyle(fontSize: 13),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: Color.fromARGB(255, 10, 90, 155),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: height * 0.01),

            // Rental Card
            InkWell(
              onTap: () async {
                await RoleService.saveUserRole('rental');
                Get.toNamed(RMNavigation.loging);
              },
              child: SizedBox(
                height: height * 0.15,
                width: double.infinity,
                child: Card(
                  color: Colors.white,
                  clipBehavior: Clip.hardEdge,
                  elevation: 4,
                  child: Row(
                    children: [
                      Image.asset(
                        RMAssets.rental,
                        width: 110,
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(13.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RMText(
                                // "Renter",
                                "Tenant",
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(height: 4),
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: RMText(
                                      "Find the best rooms\nnear you",
                                      fontSize: 13,
                                      maxLines: 2,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: Color.fromARGB(255, 10, 90, 155),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
