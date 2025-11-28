import 'package:abhishek/Screens/view/payment_histrory.dart';
import 'package:abhishek/Screens/view/setting/about_us_screen.dart';
import 'package:abhishek/Screens/view/setting/contact_us_screen.dart';
import 'package:abhishek/Screens/view/setting/faq_screen.dart';
import 'package:abhishek/Screens/view/setting/privacy_policy_screen.dart';
import 'package:abhishek/Screens/view/setting/view_profile_screen.dart';
import 'package:abhishek/utils/colors_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../controllers/login_controller.dart';
import '../../utils/widgets/logoutBox.dart';
import '../authPages/complite_profile.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);
    final FirebaseAuth _auth = FirebaseAuth.instance;
    final AuthController authController = Get.put(AuthController());
    String? userId = _auth.currentUser?.uid;
    String userName = _auth.currentUser?.displayName ?? 'User';
    String userEmail = _auth.currentUser?.email ?? 'User';
    String userNumber = _auth.currentUser?.phoneNumber ?? 'User';
    String? userProfileImage = _auth.currentUser?.photoURL;

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.01),
                  Text(
                    "Settings",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                  ),
                  Container(
                    height: 75,
                    child: Stack(
                      children: [
                        Positioned(
                          top: 15,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 50,
                            color: ColorsClass.primaryColor,
                          ),
                        ),
                        Positioned(
                          top: 4,
                          left: 15,
                          child: CircleAvatar(
                            radius: 35,
                            backgroundColor: Colors.grey[200],
                            backgroundImage: userProfileImage != null
                                ? CachedNetworkImageProvider(userProfileImage)
                                : null,
                            child: userProfileImage == null
                                ? const Icon(
                              Icons.person,
                              size: 50,
                              color: Colors.black,
                            )
                                : null,
                          ),
                        ),
                        Positioned(
                          top: 27,
                          left: 90,
                          child: Row(
                            children: [
                              SizedBox(width: 13),
                              Text(
                                "Hi, $userName",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      color: Color(0xFFF6F8FA),
                      elevation: 4,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12.0, vertical: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _infoContainer(width, " Personal Info",
                                "assets/setting/information.png", () {
                                  // Get.to(ViewProfileScreen());
                                  Get.to(CompliteProfileScreen());
                                }),
                            // SizedBox(height: width * 0.0),
                            // _infoContainer(width, " Payment History",
                            //     "assets/setting/payment.png", () {
                            //       Get.to(PaymentHistoryScreen());
                            //     }),
                            SizedBox(height: width * 0.0),
                            _infoContainer(width, " FAQ",
                                "assets/setting/faq.png", () {
                                  Get.to(FAQScreen());
                                }),
                            SizedBox(height: width * 0.0),
                            _infoContainer(width, " Contact Us",
                                "assets/setting/contact-us.png", () {
                                  Get.to(ContactUsScreen());
                                }),
                            SizedBox(height: width * 0.0),
                            _infoContainer(width, "About Us",
                                "assets/setting/aboutus.png", () {
                                  Get.to(AboutUsScreen());
                                }),
                            SizedBox(height: width * 0.0),
                            _infoContainer(width, "Terms & Conditions",
                                "assets/setting/terms-and-conditions.png", () {
                                  Get.to(TermsAndConditionsScreen());
                                }),
                            SizedBox(height: width * 0.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      RENTmeDialog.showConfirmationDialog(
                        title: "Log Out ?",
                        message: "Sure want to log out ?",
                        onConfirm: () async {
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.clear();
                          authController.signOut();
                          print("LogOut");
                        }, context: context,
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Card(
                        color: Color(0xFFF6F8FA),
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12.0, vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _infoContainer(width, " Logout",
                                  "assets/setting/logout.png", () async {
                                    RENTmeDialog.showConfirmationDialog(
                                      title: "Log Out ?",
                                      message: "Sure want to log out ?",
                                      onConfirm: () async {
                                        final prefs =
                                        await SharedPreferences.getInstance();
                                        await prefs.clear();
                                        authController.signOut();
                                        print("LogOut");
                                      }, context: context,
                                    );
                                  }),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _infoContainer(double width, String hint, String image, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.grey.withOpacity(0.2), // Tap effect
      child: Container(
        width: double.infinity,  // ✅ Pure row ko clickable banaya
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              child: Image.asset(
                image,
                height: 22,
              ),
            ),
            SizedBox(width: width * 0.05),
            Text(
              hint,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
            Spacer(),
            Icon(Icons.arrow_forward_ios, size: 18),
          ],
        ),
      ),
    );
  }

}
