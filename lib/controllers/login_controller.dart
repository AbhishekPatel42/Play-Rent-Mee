import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Screens/authPages/complite_profile.dart';
import '../Screens/authPages/otp_screen.dart';
import '../constanc/notification_services.dart';
import '../utils/helper/navigation.dart';

class AuthController extends GetxController {
  var selectedCountryCode = "+91".obs;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final DatabaseReference _database = FirebaseDatabase.instance.ref();
  var isLoggedIn = false.obs;
  var isLoading = false.obs;
  User? user;
  var isGoogleLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    NotificationService.initialize();
    _auth.authStateChanges().listen((User? firebaseUser) async {
      user = firebaseUser;
      if (user != null) {
        isLoggedIn.value = true;
        await _saveLoginState(true);
        await _storeUserData();
        // NotificationService.sendWelcomeNotification(user!);
        // await _checkFirstTimeUser();
      } else {
        isLoggedIn.value = false;
        await _saveLoginState(false);
      }
    });
  }

  Future<void> _checkFirstTimeUser() async {
    if (user == null) return;
    try {
      DatabaseReference ref = _database.child('userprofile').child(user!.uid);
      DataSnapshot snapshot = await ref.get();
      if (!snapshot.exists) {
        Get.offAll(() => CompliteProfileScreen(isFirstTime: true));
      } else {
        Get.offAllNamed(RMNavigation.bottomBar);
      }
    } catch (e) {
      print("Error checking first time user: $e");
      Get.snackbar(
        "Error",
        "Failed to check profile status: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      Get.offAllNamed(RMNavigation.welcome);
    }
  }

  Future<void> _saveLoginState(bool isLoggedIn) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', isLoggedIn);
  }

  Future<void> _storeUserData({String? phoneNumber}) async {
    if (user == null) return;
    try {
      String? fcmToken = await _firebaseMessaging.getToken();
      Map<String, dynamic> userData = {
        'uid': user!.uid,
        'email': user!.email,
        'displayName': user!.displayName,
        'fcmToken': fcmToken,
        'lastLogin': DateTime.now().toIso8601String(),
      };
      if (phoneNumber != null) {
        userData['phoneNumber'] = phoneNumber;
      } else if (user!.phoneNumber != null) {
        userData['phoneNumber'] = user!.phoneNumber;
      }
      await _database.child('userFCMtoken').child(user!.uid).set(userData);
    } catch (e) {
      print("Error storing user data: $e");
      Get.snackbar(
        "Error",
        "Failed to store user data: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<bool> isUserLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    bool? storedLoginState = prefs.getBool('isLoggedIn');
    User? firebaseUser = _auth.currentUser;
    GoogleSignInAccount? googleUser = _googleSignIn.currentUser;
    if (googleUser == null) {
      googleUser = await _googleSignIn.signInSilently();
    }
    bool loggedIn = (firebaseUser != null || googleUser != null || storedLoginState == true);
    isLoggedIn.value = loggedIn;

    // Navigation ko SplashScreen ke Timer pe chhodo
    return loggedIn;
  }

  Future<void> signInWithGoogle() async {
    try {
      isGoogleLoading.value = true;
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        isGoogleLoading.value = false;
        return;
      }
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final UserCredential userCredential = await _auth.signInWithCredential(credential);
      user = userCredential.user;
      if (user != null) {
        isLoggedIn.value = true;
        await _saveLoginState(true);
        await _storeUserData();
        // NotificationService.sendWelcomeNotification(user!);
        await _checkFirstTimeUser();
      }
    } catch (e) {
      print("Error in Google Sign-In: $e");
      Get.snackbar(
        "Error",
        "Failed to sign in with Google: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isGoogleLoading.value = false;
    }
  }

  Future<void> signInWithPhoneNumber(String phoneNumber, BuildContext context) async {
    try {
      isLoading.value = true;
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
          await _storeUserData(phoneNumber: phoneNumber);
          // NotificationService.sendWelcomeNotification(user!);
          await _checkFirstTimeUser();
          isLoading.value = false;
        },
        verificationFailed: (FirebaseAuthException e) {
          isLoading.value = false;
          Get.snackbar(
            "Error",
            "Phone verification failed: ${e.message}",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        },
        codeSent: (String verificationId, int? resendToken) {
          isLoading.value = false;
          Get.to(OtpVerificationScreen(
            phoneNumber: phoneNumber,
            verificationId: verificationId,
          ));
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          isLoading.value = false;
        },
      );
    } catch (e) {
      isLoading.value = false;
      print("Error in Phone Sign-In: $e");
      Get.snackbar(
        "Error",
        "Failed to sign in with phone: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> verifyOTP(String verificationId, String smsCode, String phoneNumber) async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      await _auth.signInWithCredential(credential);
      await _storeUserData(phoneNumber: phoneNumber);
      // NotificationService.sendWelcomeNotification(user!);
      await _checkFirstTimeUser();
    } catch (e) {
      print("Error verifying OTP: $e");
      Get.snackbar(
        "Error",
        "Failed to verify OTP. Please try again.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
      await _googleSignIn.signOut();
      await _saveLoginState(false);
      isLoggedIn.value = false;
      user = null;
      Get.offAllNamed(RMNavigation.welcome); // Splash screen pe redirect karo
    } catch (e) {
      print("Error signing out: $e");
      Get.snackbar(
        "Error",
        "Failed to sign out: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}