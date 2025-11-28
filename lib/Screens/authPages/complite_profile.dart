import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:shimmer/shimmer.dart';
import '../../constanc/notification_services.dart';
import '../../controllers/login_controller.dart';
import '../../utils/helper/navigation.dart';

class CompliteProfileScreen extends StatefulWidget {
  final bool isFirstTime;
  const CompliteProfileScreen({Key? key, this.isFirstTime = false}) : super(key: key);

  @override
  State<CompliteProfileScreen> createState() => _CompliteProfileScreenState();
}

class _CompliteProfileScreenState extends State<CompliteProfileScreen> {
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final AuthController authController = Get.put(AuthController());
  final CompliteProfileController viewProfileController =
  Get.put(CompliteProfileController());

  @override
  void initState() {
    super.initState();
    viewProfileController.initUser();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async {
        if (widget.isFirstTime) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Please complete your profile to proceed'),
              backgroundColor: Colors.orange,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 3),
            ),
          );
          return false;
        }
        return true;
      },
      child: Scaffold(
        body: GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          behavior: HitTestBehavior.opaque,
          child: SafeArea(
            child: SingleChildScrollView(
              child: Container(
                height: height,
                child: Stack(
                  children: [
                    Image.asset(
                      "assets/setting/backgroundImage.jpg",
                      height: height * 0.2,
                      width: width,
                      fit: BoxFit.cover,
                    ),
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
                    Positioned(
                      top: height * 0.12,
                      left: width * 0.28,
                      child: Obx(() {
                        if (viewProfileController.isDataLoading.value || viewProfileController.isImageUploading.value) {
                          return Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: CircleAvatar(
                              radius: 60,
                              backgroundColor: Colors.white,
                            ),
                          );
                        }
                        return Stack(
                          children: [
                            CircleAvatar(
                              radius: 60,
                              backgroundColor: Colors.white,
                              child: ClipOval(
                                child: viewProfileController.userProfileImage.value.isEmpty
                                    ? Image.asset(
                                  "assets/setting/profileIcons.png",
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                )
                                    : CachedNetworkImage(
                                  imageUrl: viewProfileController.userProfileImage.value,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Shimmer.fromColors(
                                    baseColor: Colors.grey[300]!,
                                    highlightColor: Colors.grey[100]!,
                                    child: Container(
                                      width: 120,
                                      height: 120,
                                      color: Colors.white,
                                    ),
                                  ),
                                  errorWidget: (context, url, error) => Image.asset(
                                    "assets/setting/profileIcons.png",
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
                                  viewProfileController.pickAndUploadImage(context);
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
                        );
                      }),
                    ),
                    Positioned(
                      top: height * 0.3,
                      left: 20,
                      right: 20,
                      child: Obx(() {
                        if (viewProfileController.isDataLoading.value) {
                          return Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: List.generate(6, (index) => Padding(
                                  padding: EdgeInsets.only(bottom: 20),
                                  child: Container(
                                    height: 40,
                                    width: double.infinity,
                                    color: Colors.white,
                                  ),
                                )),
                              ),
                            ),
                          );
                        }
                        return Container(
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Name",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: height * 0.01),
                              Obx(() => TextField(
                                controller: viewProfileController.nameController,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  hintText: 'Enter your name',
                                  contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                                  errorText: viewProfileController.nameError.value.isEmpty
                                      ? null
                                      : viewProfileController.nameError.value,
                                ),
                                onChanged: (value) {
                                  viewProfileController.updateUserName(value);
                                },
                              )),
                              SizedBox(height: height * 0.01),
                              Text(
                                "Email",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: height * 0.01),
                              Obx(() {
                                bool isGoogleAuth = viewProfileController.isGoogleAuth.value;
                                return TextField(
                                  controller: viewProfileController.emailController,
                                  enabled: !isGoogleAuth,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    hintText: isGoogleAuth ? '' : 'Enter your email',
                                    contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                                    filled: isGoogleAuth,
                                    fillColor: isGoogleAuth ? Colors.grey[200] : null,
                                    errorText: viewProfileController.emailError.value.isEmpty
                                        ? null
                                        : viewProfileController.emailError.value,
                                  ),
                                  onChanged: (value) {
                                    if (!isGoogleAuth) viewProfileController.updateEmail(value);
                                  },
                                );
                              }),
                              SizedBox(height: height * 0.01),
                              Text(
                                "Phone Number",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: height * 0.01),
                              Obx(() {
                                bool isPhoneAuth = viewProfileController.isPhoneAuth.value;
                                return TextField(
                                  controller: viewProfileController.phoneController,
                                  enabled: !isPhoneAuth,
                                  maxLength: 10,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    hintText: isPhoneAuth ? '' : 'Enter your phone number',
                                    contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                                    filled: isPhoneAuth,
                                    fillColor: isPhoneAuth ? Colors.grey[200] : null,
                                    errorText: viewProfileController.phoneError.value.isEmpty
                                        ? null
                                        : viewProfileController.phoneError.value,
                                  ),
                                  keyboardType: TextInputType.phone,
                                  onChanged: (value) {
                                    if (!isPhoneAuth) viewProfileController.updatePhoneNumber(value);
                                  },
                                );
                              }),
                              SizedBox(height: height * 0.01),
                              Text(
                                "Location",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: height * 0.01),
                              Obx(() => TextField(
                                controller: viewProfileController.locationController,
                                readOnly: true,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                  hintText: 'Tap to get location',
                                  contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                                  errorText: viewProfileController.locationError.value.isEmpty
                                      ? null
                                      : viewProfileController.locationError.value,
                                  suffixIcon: viewProfileController.isLocationLoading.value
                                      ? Padding(
                                    padding: EdgeInsets.all(10),
                                    child: SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.teal,
                                      ),
                                    ),
                                  )
                                      : null,
                                ),
                                onTap: () {
                                  viewProfileController.getCurrentLocation(context);
                                },
                              )),
                              SizedBox(height: height * 0.01),
                              Text(
                                "Gender",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: height * 0.01),
                              Obx(() => Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Row(
                                        children: [
                                          Radio<String>(
                                            value: 'Male',
                                            groupValue: viewProfileController.gender.value,
                                            onChanged: (value) {
                                              viewProfileController.gender.value = value!;
                                              viewProfileController.genderError.value = '';
                                            },
                                          ),
                                          Text('Male'),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Radio<String>(
                                            value: 'Female',
                                            groupValue: viewProfileController.gender.value,
                                            onChanged: (value) {
                                              viewProfileController.gender.value = value!;
                                              viewProfileController.genderError.value = '';
                                            },
                                          ),
                                          Text('Female'),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Radio<String>(
                                            value: 'Other',
                                            groupValue: viewProfileController.gender.value,
                                            onChanged: (value) {
                                              viewProfileController.gender.value = value!;
                                              viewProfileController.genderError.value = '';
                                            },
                                          ),
                                          Text('Other'),
                                        ],
                                      ),
                                    ],
                                  ),
                                  if (viewProfileController.genderError.value.isNotEmpty)
                                    Padding(
                                      padding: EdgeInsets.only(left: 10, top: 5),
                                      child: Text(
                                        viewProfileController.genderError.value,
                                        style: TextStyle(color: Colors.red, fontSize: 12),
                                      ),
                                    ),
                                ],
                              )),
                              SizedBox(height: height * 0.01),
                              Center(
                                child: Obx(() => Container(
                                  width: width * 0.5,
                                  child: ElevatedButton(
                                    onPressed: viewProfileController.isLoading.value
                                        ? null
                                        : () {
                                      viewProfileController.saveProfile(widget.isFirstTime,context);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.teal,
                                      padding: EdgeInsets.symmetric(vertical: 15),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: viewProfileController.isLoading.value
                                        ? Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: Container(color: Colors.white),
                                      ),
                                    )
                                        : Text(
                                      widget.isFirstTime ? "Complete Profile" : "Update Profile",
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
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class CompliteProfileController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final DatabaseReference _database = FirebaseDatabase.instance.ref();
  final AuthController authController = Get.put(AuthController());

  var userId = ''.obs;
  var userName = 'User'.obs;
  var userNumber = ''.obs;
  var userEmail = ''.obs;
  var userProfileImage = ''.obs;
  var userAddress = 'Tap to get location'.obs;
  var userLatLong = ''.obs;
  var gender = ''.obs;
  var isLoading = false.obs;
  var isDataLoading = true.obs;
  var isLocationLoading = false.obs;
  var isImageUploading = false.obs;
  var isGoogleAuth = false.obs;
  var isPhoneAuth = false.obs;
  var nameError = ''.obs;
  var emailError = ''.obs;
  var phoneError = ''.obs;
  var locationError = ''.obs;
  var genderError = ''.obs;

  @override
  void onInit() {
    super.onInit();
    initUser();
  }

  void initUser() async {
    final user = _auth.currentUser;
    userId.value = user?.uid ?? '';
    String provider = user?.providerData.first.providerId ?? '';
    isGoogleAuth.value = provider == 'google.com';
    isPhoneAuth.value = provider == 'phone';
    if (isGoogleAuth.value) {
      userName.value = user?.displayName ?? 'User';
      userEmail.value = user?.email ?? '';
      userProfileImage.value = user?.photoURL ?? '';
      userNumber.value = '';
    } else if (isPhoneAuth.value) {
      userNumber.value = user?.phoneNumber ?? '';
      userEmail.value = '';
      userName.value = 'User';
      userProfileImage.value = '';
    } else {
      userName.value = 'User';
      userEmail.value = '';
      userNumber.value = '';
      userProfileImage.value = '';
    }
    DatabaseReference ref = _database.child('userprofile').child(userId.value);
    DataSnapshot snapshot = await ref.get();
    if (snapshot.exists) {
      Map data = snapshot.value as Map;
      userName.value = data['name'] ?? userName.value;
      userEmail.value = data['email'] ?? userEmail.value;
      userNumber.value = data['phoneNumber'] ?? userNumber.value;
      userProfileImage.value = data['profileImage'] ?? userProfileImage.value;
      userAddress.value = data['locationAddress'] ?? 'Tap to get location';
      userLatLong.value = data['latLong'] ?? '';
      gender.value = data['gender'] ?? '';
    }
    nameController.text = userName.value;
    emailController.text = userEmail.value;
    phoneController.text = userNumber.value;
    locationController.text = userAddress.value;
    isDataLoading.value = false;
  }

  Future<void> pickAndUploadImage(BuildContext context) async {
    isImageUploading.value = true;
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      File imageFile = File(pickedFile.path);
      try {
        String filePath = 'profile_images/${userId.value}.jpg';
        UploadTask uploadTask = _storage.ref(filePath).putFile(imageFile);
        TaskSnapshot snapshot = await uploadTask;
        String downloadUrl = await snapshot.ref.getDownloadURL();
        await _auth.currentUser?.updatePhotoURL(downloadUrl);
        await _database.child('userprofile').child(userId.value).update({
          'profileImage': downloadUrl,
        });
        userProfileImage.value = downloadUrl;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Profile photo updated!'),
            backgroundColor: Colors.green.shade700,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 3),
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to upload image: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
    isImageUploading.value = false;
  }

  Future<void> getCurrentLocation(BuildContext context) async {
    isLocationLoading.value = true;
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      isLocationLoading.value = false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Location services are disabled. Please enable them.'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        isLocationLoading.value = false;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Location permissions denied. Please allow access.'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 3),
          ),
        );
        return;
      } else if (permission == LocationPermission.deniedForever) {
        isLocationLoading.value = false;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Location permissions denied forever. Please enable in settings.'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 3),
          ),
        );
        return;
      }
    }
    try {
      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      userLatLong.value = 'Lat: ${position.latitude}, Long: ${position.longitude}';
      List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);
      Placemark place = placemarks[0];
      userAddress.value = '${place.name ?? ''}, ${place.subLocality ?? ''}, ${place.locality ?? ''}, ${place.postalCode ?? ''}, ${place.country ?? ''}'.trim();
      if (userAddress.value.isEmpty) userAddress.value = 'Location not found';
      locationController.text = userAddress.value;
      locationError.value = '';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Location fetched successfully!'),
          backgroundColor: Colors.green.shade700,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to get location: $e'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
        ),
      );
    } finally {
      isLocationLoading.value = false;
    }
  }

  void updateUserName(String name) {
    userName.value = name;
    if (name.length < 2) {
      nameError.value = 'Name must be at least 2 characters';
    } else {
      nameError.value = '';
    }
  }

  void updateEmail(String email) {
    userEmail.value = email;
    if (email.isEmpty || email == '') {
      emailError.value = 'Email is required';
    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      emailError.value = 'Enter a valid email';
    } else {
      emailError.value = '';
    }
  }

  void updatePhoneNumber(String phone) {
    userNumber.value = phone;
    if (phone.length != 10 || !RegExp(r'^\d{10}$').hasMatch(phone)) {
      phoneError.value = 'Phone number must be 10 digits';
    } else {
      phoneError.value = '';
    }
  }

  bool validateForm() {
    bool isValid = true;

    if (userName.value.isEmpty || userName.value == 'User') {
      nameError.value = 'Name is required';
      isValid = false;
    } else if (userName.value.length < 2) {
      nameError.value = 'Name must be at least 2 characters';
      isValid = false;
    } else {
      nameError.value = '';
    }

    if (!isGoogleAuth.value) {
      if (userEmail.value.isEmpty || userEmail.value == 'Not Provided') {
        emailError.value = 'Email is required';
        isValid = false;
      } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(userEmail.value)) {
        emailError.value = 'Enter a valid email';
        isValid = false;
      } else {
        emailError.value = '';
      }
    }

    if (!isPhoneAuth.value) {
      if (userNumber.value.isEmpty || userNumber.value == 'Not Provided') {
        phoneError.value = 'Phone number is required';
        isValid = false;
      } else if (userNumber.value.length != 10 || !RegExp(r'^\d{10}$').hasMatch(userNumber.value)) {
        phoneError.value = 'Phone number must be 10 digits';
        isValid = false;
      } else {
        phoneError.value = '';
      }
    }

    if (userAddress.value.isEmpty || userAddress.value == 'Tap to get location' || userAddress.value == 'Location not found') {
      locationError.value = 'Location is required';
      isValid = false;
    } else {
      locationError.value = '';
    }

    if (gender.value.isEmpty) {
      genderError.value = 'Gender is required';
      isValid = false;
    } else {
      genderError.value = '';
    }

    if (!isValid) {
      ScaffoldMessenger.of(Get.context!).showSnackBar(
        SnackBar(
          content: Text('Please fill all required fields correctly'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
        ),
      );
    }

    return isValid;
  }

  Future<void> saveProfile(bool isFirstTime, BuildContext context) async {
    if (!validateForm()) {
      return;
    }

    isLoading.value = true;
    try {
      await _auth.currentUser?.updateDisplayName(userName.value);
      await _database.child('userprofile').child(userId.value).set({
        'name': userName.value,
        'email': userEmail.value,
        'phoneNumber': userNumber.value,
        'locationAddress': userAddress.value,
        'latLong': userLatLong.value,
        'profileImage': userProfileImage.value,
        'gender': gender.value,
      });

      // Trigger welcome notification only for first-time profile completion
      // if (isFirstTime) {
      //   await NotificationService.sendWelcomeNotification(_auth.currentUser!);
      // }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Profile updated successfully!'),
          backgroundColor: Colors.green.shade700,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
        ),
      );
      if (isFirstTime) {
        Get.offAllNamed(RMNavigation.bottomBar);
      }
    } catch (e) {
      print("Failed to update profile: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update profile: $e'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
        ),
      );
    }
    isLoading.value = false;
  }
}
