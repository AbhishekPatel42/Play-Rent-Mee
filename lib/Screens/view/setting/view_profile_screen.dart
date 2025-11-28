import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../controllers/login_controller.dart';
import '../../../controllers/view_profiel_controller.dart';

class ViewProfileScreen extends StatefulWidget {
  const ViewProfileScreen({Key? key}) : super(key: key);

  @override
  State<ViewProfileScreen> createState() => _ViewProfileScreenState();
}

class _ViewProfileScreenState extends State<ViewProfileScreen> {
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final AuthController authController = Get.put(AuthController());
  final ViewProfileController viewProfileController =
      Get.put(ViewProfileController());

  @override
  void initState() {
    super.initState();
    // User data ko initialize karne ke liye
    viewProfileController.initUser();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: GestureDetector(
        onTap: () {
          // Keyboard hide karne ke liye
          FocusManager.instance.primaryFocus?.unfocus();
        },
        behavior: HitTestBehavior.opaque,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              height: height,
              child: Stack(
                children: [
                  // Background Image
                  Image.asset(
                    "assets/setting/backgroundImage.jpg",
                    height: height * 0.3,
                    width: width,
                    fit: BoxFit.cover,
                  ),

                  // App Bar Title
                  Positioned(
                    top: height * 0.02,
                    left: height * 0.02,
                    child: Text(
                      'My Profile',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  // Profile Picture
                  Positioned(
                    top: height * 0.2,
                    left: width * 0.28,
                    child: Obx(() => Stack(
                          children: [
                            CircleAvatar(
                              radius: 60,
                              backgroundColor: Colors.white,
                              child: ClipOval(
                                child: viewProfileController
                                        .userProfileImage.value.isEmpty
                                    ? Image.asset(
                                        "assets/images/user.png",
                                        width: 120,
                                        height: 120,
                                        fit: BoxFit.cover,
                                      )
                                    : CachedNetworkImage(
                                        imageUrl: viewProfileController
                                            .userProfileImage.value,
                                        width: 120,
                                        height: 120,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                            CircularProgressIndicator(),
                                        errorWidget: (context, url, error) =>
                                            Image.asset(
                                          "assets/images/user.png",
                                          width: 120,
                                          height: 120,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: InkWell(
                                onTap: () {
                                  // Image pick aur upload karne ke liye
                                  viewProfileController.pickAndUploadImage();
                                },
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.teal,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.3),
                                        blurRadius: 3,
                                        offset: Offset(2, 2),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.add_a_photo,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )),
                  ),

                  // Form Fields
                  Positioned(
                    top: height * 0.35,
                    left: 20,
                    right: 20,
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Name Field (Editable)
                          Text(
                            "Name",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10),
                          TextField(
                            controller: viewProfileController.nameController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              hintText: 'Enter your name',
                            ),
                            onChanged: (value) {
                              // Name update karne ke liye
                              viewProfileController.updateUserName(value);
                            },
                          ),
                          SizedBox(height: 20),

                          // Email Field (Non-Editable)
                          Text(
                            "Email",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10),
                          TextField(
                            controller: viewProfileController.emailController,
                            enabled: false, // Non-editable
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                          ),
                          SizedBox(height: 20),

                          // Phone Number Field
                          Text(
                            "Phone Number",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10),
                          viewProfileController.userNumber.value ==
                                  'Not provide'
                              ? TextField(
                            maxLength: 10,
                                  controller:
                                      viewProfileController.phoneController,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    hintText: 'Enter your phone number',
                                  ),
                                  keyboardType: TextInputType.phone,
                                  onChanged: (value) {
                                    // Phone number update karne ke liye
                                    viewProfileController
                                        .updatePhoneNumber(value);
                                  },
                                )
                              : TextField(
                                  controller:
                                      viewProfileController.phoneController,
                                  enabled: false, // Non-editable after adding
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey[200],
                                  ),
                                ),
                          SizedBox(height: 30),

                          // Submit Button
                          Center(
                            child: Obx(() => Container(
                                  width: width * 0.5,
                                  child: ElevatedButton(
                                    onPressed: viewProfileController
                                            .isLoading.value
                                        ? null // Disable button during loading
                                        : () {
                                            // Profile save karne ke liye
                                            viewProfileController.saveProfile();
                                          },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.teal,
                                      padding:
                                          EdgeInsets.symmetric(vertical: 15),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: viewProfileController.isLoading.value
                                        ? SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : Text(
                                            "Update Profile",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                  ),
                                )),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';
// import 'package:firebase_storage/firebase_storage.dart';
//
// import '../../controllers/view_profiel_controller.dart';
// // import 'view_profile_controller.dart'; // Apna controller import karo
//
// class ProfilePage extends StatelessWidget {
//   final ViewProfileController controller = Get.put(ViewProfileController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Profile'),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: Obx(() => Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             // Profile Photo
//             GestureDetector(
//               onTap: () {
//                 controller.pickAndUploadImage();
//               },
//               child: CircleAvatar(
//                 radius: 50,
//                 backgroundImage: controller.userProfileImage != null
//                     ? NetworkImage(controller.userProfileImage!.value)
//                     : AssetImage('assets/default_profile.png') as ImageProvider,
//                 child: controller.userProfileImage == null
//                     ? Icon(Icons.person, size: 50, color: Colors.grey)
//                     : null,
//               ),
//             ),
//             SizedBox(height: 10),
//             Text(
//               'Tap to change photo',
//               style: TextStyle(color: Colors.blue, fontSize: 16),
//             ),
//             SizedBox(height: 20),
//             // Name Field
//             TextField(
//               controller: controller.nameController,
//               decoration: InputDecoration(
//                 labelText: 'Name',
//                 border: OutlineInputBorder(),
//               ),
//               onChanged: (value) {
//                 controller.updateUserName(value);
//               },
//             ),
//             SizedBox(height: 20),
//             // Email Field (Read-only)
//             TextField(
//               controller: controller.emailController,
//               decoration: InputDecoration(
//                 labelText: 'Email',
//                 border: OutlineInputBorder(),
//               ),
//               enabled: false,
//             ),
//             SizedBox(height: 20),
//             // Save Button
//             ElevatedButton(
//               onPressed: () {
//                 controller.saveProfile();
//                 Get.snackbar('Success', 'Profile updated successfully!');
//               },
//               child: Text('Save Profile'),
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//                 textStyle: TextStyle(fontSize: 16),
//               ),
//             ),
//           ],
//         ),
//       )),
//     );
//   }
// }
