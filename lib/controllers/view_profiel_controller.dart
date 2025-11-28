
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'login_controller.dart'; // Assuming AuthController is here
class ViewProfileController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final AuthController authController = Get.put(AuthController());

  var userId = ''.obs;
  var userName = 'User'.obs;
  var userNumber = 'Not Provided'.obs;
  var userEmail = 'User'.obs;
  var userProfileImage = ''.obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // User data ko initialize karo
    initUser();
    nameController.text = userName.value;
    emailController.text = userEmail.value;
    phoneController.text = userNumber.value;
  }

  void initUser() {
    final user = _auth.currentUser;
    userId.value = user?.uid ?? '';
    userName.value = user?.displayName ?? 'User';
    userEmail.value = user?.email ?? 'User';
    userNumber.value = user?.phoneNumber ?? 'Not Provided';
    userProfileImage.value = user?.photoURL ?? '';
  }

  // Image pick aur upload karne ka function
  Future<void> pickAndUploadImage() async {
    isLoading.value = true;
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      File imageFile = File(pickedFile.path);
      try {
        // Firebase Storage me image upload karo
        String filePath = 'profile_images/${userId.value}.jpg';
        UploadTask uploadTask = _storage.ref(filePath).putFile(imageFile);
        TaskSnapshot snapshot = await uploadTask;
        String downloadUrl = await snapshot.ref.getDownloadURL();

        // Firebase Auth profile update karo
        await _auth.currentUser?.updatePhotoURL(downloadUrl);

        // Firestore me profile image update karo
        await _firestore.collection('users').doc(userId.value).set({
          'profileImage': downloadUrl,
        }, SetOptions(merge: true));

        userProfileImage.value = downloadUrl;
        Get.snackbar('Success', 'Profile photo updated!');
      } catch (e) {
        Get.snackbar('Error', 'Failed to upload image: $e');
      }
    }
    isLoading.value = false;
  }

  // User name update karne ka function
  void updateUserName(String name) {
    userName.value = name;
  }

  // Phone number update karne ka function
  void updatePhoneNumber(String phone) {
    userNumber.value = phone;
  }

  // Profile save karne ka function
  Future<void> saveProfile() async {
    isLoading.value = true;
    try {
      // Firebase Auth me name update karo
      await _auth.currentUser?.updateDisplayName(userName.value);

      // Firestore me user data update karo
      await _firestore.collection('users').doc(userId.value).set({
        'name': userName.value,
        'email': userEmail.value,
        'phoneNumber': userNumber.value,
      }, SetOptions(merge: true));

      Get.snackbar('Success', 'Profile updated successfully!');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update profile: $e');
    }
    isLoading.value = false;
  }
}