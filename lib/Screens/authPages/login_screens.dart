// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:get/get.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';
// import 'package:google_sign_in/google_sign_in.dart';
//
// ///  upar vala purana code hai niche vala sahi code hai
//
// import 'package:abhishek/utils/helper/assets.dart';
// import 'package:abhishek/utils/helper/country_code.dart';
// import 'package:abhishek/utils/helper/navigation.dart';
// import 'package:abhishek/utils/widgets/TextBatton_screen.dart';
// import 'package:abhishek/utils/widgets/TextFormFiled_screen.dart';
// import 'package:country_picker/country_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../constanc/play_update_checker.dart';
// import '../../controllers/login_controller.dart';
// import '../../utils/helper/roles_screen.dart';
//
// class LoginScreenTesting extends StatefulWidget {
//   const LoginScreenTesting({Key? key}) : super(key: key);
//
//   @override
//   State<LoginScreenTesting> createState() => _LoginScreenTestingState();
// }
//
// class _LoginScreenTestingState extends State<LoginScreenTesting> {
//   String? role;
//   late double height;
//   late double width;
//   final mobileNumberController = TextEditingController();
//   final AuthController authController = Get.find<AuthController>();
//
//   @override
//   void initState() {
//     super.initState();
//     RoleService.getUserRole().then((value) {
//       setState(() {
//         role = value;
//       });
//     });
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       await checkAppVersion(Get.context);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     height = MediaQuery.of(context).size.height;
//     width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 18.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header Image
//               Container(
//                 height: height * 0.4,
//                 width: width,
//                 decoration: const BoxDecoration(
//                   image: DecorationImage(
//                     image: AssetImage(RMAssets.splashlogo),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               const Text("Welcome aboard! Rental",
//                   style: TextStyle(fontSize: 22)),
//               //  role == 'owner' ? Text( "Welcome aboard! Owner", style: TextStyle(fontSize: 22)): SizedBox(),
//               const SizedBox(height: 10),
//               const Text("Zero brokerage charges!",
//                   style: TextStyle(fontSize: 28)),
//               const SizedBox(height: 10),
//               const Text("Book now!", style: TextStyle(fontSize: 28)),
//               const SizedBox(height: 20),
//
//               // Country Code Selector
//               Row(
//                 children: [
//                   SizedBox(
//                     height: width * 0.16,
//                     child: CountryCodeWidget(
//                       text: authController.selectedCountryCode,
//                       onTap: () {
//                         showCountryPicker(
//                           context: context,
//                           showPhoneCode: true,
//                           onSelect: (Country country) {
//                             authController.selectedCountryCode.value =
//                                 "+${country.phoneCode}";
//                             print('Selected country: ${country.displayName}');
//                           },
//                           countryListTheme: CountryListThemeData(
//                             backgroundColor: Colors.white,
//                             borderRadius: BorderRadius.only(
//                               topLeft: Radius.circular(16),
//                               topRight: Radius.circular(16),
//                             ),
//                             textStyle: TextStyle(
//                               color: Colors.black,
//                               fontSize: 16,
//                             ),
//                             inputDecoration: InputDecoration(
//                               contentPadding:
//                                   EdgeInsets.fromLTRB(15, 15, 15, 10),
//                               border: OutlineInputBorder(
//                                 borderSide: BorderSide(color: Colors.grey),
//                                 borderRadius: BorderRadius.circular(5),
//                               ),
//                               hintText: "Search country...",
//                               hintStyle: TextStyle(
//                                 color: Colors.grey,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                   Expanded(
//                     child: RMTextField(
//                       hint: "Mobile",
//                       controller: mobileNumberController,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//               // Google Sign-In Button
//               /* GestureDetector(
//                   onTap:  authController.isGoogleLoading.value
//                       ? null
//                       : () {
//                     authController.signInWithGoogle(); // Use AuthController for sign-in
//                   },
//                   child: Container(
//                     height: height * 0.06,
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(5),
//                         border: Border.all(color: Colors.grey)),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Image.asset(RMAssets.googlelogo),
//                         SizedBox(width: 10),
//                         Text(
//                           "Login With Google",
//                           style: TextStyle(color: Colors.grey),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),*/
//
//               Obx(() => GestureDetector(
//                     onTap: authController.isGoogleLoading.value
//                         ? null
//                         : () {
//                             authController.signInWithGoogle();
//                           },
//                     child: Container(
//                       height: height * 0.06,
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(5),
//                         border: Border.all(color: Colors.grey),
//                       ),
//                       child: Center(
//                         child: authController.isGoogleLoading.value
//                             ? SizedBox(
//                                 height: 25,
//                                 width: 25,
//                                 child:
//                                     CircularProgressIndicator(strokeWidth: 2),
//                               )
//                             : Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Image.asset(RMAssets.googlelogo),
//                                   SizedBox(width: 10),
//                                   Text(
//                                     "Login With Google",
//                                     style: TextStyle(color: Colors.grey),
//                                   ),
//                                 ],
//                               ),
//                       ),
//                     ),
//                   )),
//               SizedBox(height: height * 0.05),
//               // Submit Button
//               RMTextButton(
//                   hint: 'Submit',
//                   onPressed: () {
//                     Get.toNamed(RMNavigation.bottomBar);
//                   }),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
/*

import 'package:abhishek/utils/helper/assets.dart';
import 'package:abhishek/utils/helper/country_code.dart';
import 'package:abhishek/utils/helper/navigation.dart';
import 'package:abhishek/utils/widgets/TextBatton_screen.dart';
import 'package:abhishek/utils/widgets/TextFormFiled_screen.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../constanc/play_update_checker.dart';
import '../../controllers/login_controller.dart';
import '../../utils/helper/roles_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String? role;
  late double height;
  late double width;
  final TextEditingController phoneController = TextEditingController();
  final AuthController authController = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    RoleService.getUserRole().then((value) {
      setState(() {
        role = value;
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await checkAppVersion(Get.context);
    });
  }

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Image
              Container(
                height: height * 0.4,
                width: width,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(RMAssets.splashlogo),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text("Welcome aboard! Rental",
                  style: TextStyle(fontSize: 22)),
              const SizedBox(height: 10),
              const Text("Zero brokerage charges!",
                  style: TextStyle(fontSize: 28)),
              const SizedBox(height: 10),
              const Text("Book now!", style: TextStyle(fontSize: 28)),
              const SizedBox(height: 20),

              // Country Code Selector and Phone Input
              Row(
                children: [
                  SizedBox(
                    height: width * 0.16,
                    child: CountryCodeWidget(
                      text: authController.selectedCountryCode,
                      onTap: () {
                        showCountryPicker(
                          context: context,
                          showPhoneCode: true,
                          onSelect: (Country country) {
                            authController.selectedCountryCode.value =
                            "+${country.phoneCode}";
                            print('Selected country: ${country.displayName}');
                          },
                          countryListTheme: CountryListThemeData(
                            backgroundColor: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                            textStyle: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                            ),
                            inputDecoration: InputDecoration(
                              contentPadding:
                              EdgeInsets.fromLTRB(15, 15, 15, 10),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              hintText: "Search country...",
                              hintStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: RMTextField(
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly, // Sirf numbers allow
                        LengthLimitingTextInputFormatter(10),   // Max 10 digits
                      ],
                      hint: "Mobile",
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Google Sign-In Button
              Obx(() => GestureDetector(
                onTap: authController.isGoogleLoading.value
                    ? null
                    : () {
                  authController.signInWithGoogle();
                },
                child: Container(
                  height: height * 0.06,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Center(
                    child: authController.isGoogleLoading.value
                        ? SizedBox(
                      height: 25,
                      width: 25,
                      child:
                      CircularProgressIndicator(strokeWidth: 2),
                    )
                        : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(RMAssets.googlelogo),
                        SizedBox(width: 10),
                        Text(
                          "Login With Google",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              )),
              const SizedBox(height: 20),

              // Submit Button for OTP

              Obx(() => authController.isLoading.value
                  ? Center(
                child: CircularProgressIndicator(
                  color: Colors.teal, // Tumhare app ke theme ke hisaab se color set karo
                ),
              )
                  : RMTextButton(
                hint: 'Send OTP',
                onPressed: () {
                  String phoneNumber =
                      "${authController.selectedCountryCode.value}${phoneController.text.trim()}";
                  if (phoneNumber.isEmpty || !phoneNumber.startsWith('+')) {
                    Get.snackbar(
                      'Error',
                      'Please enter a valid phone number with country code',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.black,
                      colorText: Colors.white,
                    );
                    return;
                  }
                  // Additional validation for phone number length (example: 10 digits for India)
                  if (authController.selectedCountryCode.value == '+91' &&
                      phoneController.text.trim().length != 10) {
                    Get.snackbar(
                      'Error',
                      'Phone number must be 10 digits for India',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.black,
                      colorText: Colors.white,
                    );
                    return;
                  }
                  authController.signInWithPhoneNumber(phoneNumber, context);
                },
              )),

              const SizedBox(height: 20),

              // Navigation to Bottom Bar
              // RMTextButton(
              //   hint: 'Continue',
              //   onPressed: () {
              //     if (authController.isLoggedIn.value) {
              //       Get.toNamed(RMNavigation.bottomBar);
              //     } else {
              //       Get.snackbar(
              //         'Error',
              //         'Please login first',
              //         snackPosition: SnackPosition.BOTTOM,
              //         backgroundColor: Colors.black,
              //         colorText: Colors.white,
              //       );
              //     }
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}*/

import 'package:abhishek/utils/helper/assets.dart';
import 'package:abhishek/utils/helper/country_code.dart';
import 'package:abhishek/utils/helper/navigation.dart';
import 'package:abhishek/utils/widgets/TextBatton_screen.dart';
import 'package:abhishek/utils/widgets/TextFormFiled_screen.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../constanc/play_update_checker.dart';
import '../../controllers/login_controller.dart';
import '../../utils/helper/roles_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String? role;
  late double height;
  late double width;
  final TextEditingController phoneController = TextEditingController();
  final AuthController authController = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    RoleService.getUserRole().then((value) {
      setState(() {
        role = value;
      });
      print("Abhi:- get user role : ${role}");
    });
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //   await checkAppVersion(Get.context);
    // });
  }

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Image
              Container(
                height: height * 0.38,
                width: width,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(RMAssets.splashlogo,),scale: 02,
                    // fit: BoxFit.cover,
                  ),
                ),
              ),
               SizedBox(height: height*0.0),
              const Text("Welcome aboard! Rental",
                  style: TextStyle(fontSize: 22)),
              const SizedBox(height: 10),
              const Text("Zero brokerage charges!",
                  style: TextStyle(fontSize: 28)),
              const SizedBox(height: 10),
              const Text("Book now!", style: TextStyle(fontSize: 28)),
              const SizedBox(height: 25),

              // Google Sign-In Button
              Obx(() => GestureDetector(
                onTap: authController.isGoogleLoading.value
                    ? null
                    : () {
                  authController.signInWithGoogle();
                },
                child: Container(
                  height: height * 0.06,
                  // width: true,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Center(
                    child: authController.isGoogleLoading.value
                        ? SizedBox(
                      height: 25,
                      width: 25,
                      child:
                      CircularProgressIndicator(strokeWidth: 2),
                    )
                        : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(RMAssets.googlelogo),
                        SizedBox(width: 10),
                        Text(
                          "Login With Google",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              )),
              const SizedBox(height: 20),
              // Country Code Selector and Phone Input
              Row(
                children: [
                  SizedBox(
                    height: width * 0.16,
                    child: CountryCodeWidget(
                      text: authController.selectedCountryCode,
                      onTap: () {
                        showCountryPicker(
                          context: context,
                          showPhoneCode: true,
                          onSelect: (Country country) {
                            authController.selectedCountryCode.value =
                            "+${country.phoneCode}";
                            print('Selected country: ${country.displayName}');
                          },
                          countryListTheme: CountryListThemeData(
                            backgroundColor: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                            textStyle: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                            ),
                            inputDecoration: InputDecoration(
                              contentPadding:
                              EdgeInsets.fromLTRB(15, 15, 15, 10),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              hintText: "Search country...",
                              hintStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: RMTextField(
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly, // Sirf numbers allow
                        LengthLimitingTextInputFormatter(10),   // Max 10 digits
                      ],
                      hint: "Mobile",
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),


              Obx(() => authController.isLoading.value
                  ? Center(
                child: CircularProgressIndicator(
                  color: Colors.teal,
                ),
              )
                  : RMTextButton(
                hint: 'Send OTP',
                onPressed: () {
                  print("Send OTP button clicked");
                  String phoneNumber =
                      "${authController.selectedCountryCode.value}${phoneController.text.trim()}";

                  print("Phone number entered: ${phoneController.text.trim()}");

                  // Validation for empty phone number
                  if (phoneController.text.trim().isEmpty) {
                    print("Empty phone number detected");
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Please enter a phone number'),
                        backgroundColor: Colors.black,
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 3),
                      ),
                    );
                    return;
                  }

                  // Validation for phone number length
                  if (phoneController.text.trim().length < 10) {
                    print("Phone number less than 10 digits");
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Phone number must be exactly 10 digits'),
                        backgroundColor: Colors.black,
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 3),
                      ),
                    );
                    return;
                  }

                  // Existing validation for country code
                  if (phoneNumber.isEmpty || !phoneNumber.startsWith('+')) {
                    print("Invalid country code");
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Please select a valid country code'),
                        backgroundColor: Colors.black,
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 3),
                      ),
                    );
                    return;
                  }

                  // Existing validation for India phone number
                  if (authController.selectedCountryCode.value == '+91' &&
                      phoneController.text.trim().length != 10) {
                    print("India phone number not 10 digits");
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Phone number must be 10 digits for India'),
                        backgroundColor: Colors.black,
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 3),
                      ),
                    );
                    return;
                  }

                  print("Proceeding with phone number: $phoneNumber");
                  authController.signInWithPhoneNumber(phoneNumber, context);
                },
              )),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}