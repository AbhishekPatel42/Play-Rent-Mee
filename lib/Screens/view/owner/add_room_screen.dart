import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AddRoomsScreens extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final AddRoomsController controller = Get.put(AddRoomsController(), permanent: true); // Permanent flag to prevent premature disposal

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true, // YE LINE ADD KARO
        appBar: AppBar(
          title: Text(
            "Add Rooms",
            style: TextStyle(color: Colors.black, fontSize: 19),
          ),
          centerTitle: true,
          automaticallyImplyLeading: false,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom, // YE LINE ADD KARO
          ),
          child: Column(
            children: [
              AddRooms(height, width, _formKey),
            ],
          ),
        ),
      ),
    );
  }
}

Widget AddRooms(double height, double width, GlobalKey<FormState> formKey) {
  final AddRoomsController controller = Get.find<AddRoomsController>(); // Use Get.find instead of Get.put
  Get.log('isLoading changed: ${controller.isLoading.value}');
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Form for adding rooms
        Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Address", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              SizedBox(height: height * 0.01),
              CustomTextFieldTesting(
                controller: controller.addressController,
                hint: 'Enter your address',
                validator: (value) {
                  return null; // Validation moved to submit button
                },
              ),
              SizedBox(height: height * 0.01),
              Align(
                alignment: Alignment.topRight,
                child: Obx(() => GestureDetector(
                  onTap: controller.isFetchingLocation.value
                      ? null
                      : () {
                    controller.getCurrentLocation(isForAddressField: true);
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      controller.isFetchingLocation.value
                          ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.teal,
                        ),
                      )
                          : Icon(Icons.near_me, color: Colors.teal),
                      SizedBox(width: 8),
                      Text(
                        "Search current location",
                        style: TextStyle(color: Colors.black, fontSize: 14),
                      ),
                    ],
                  ),
                )),
              ),
              SizedBox(height: height * 0.01),
              Text("Contact Number", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              SizedBox(height: height * 0.01),
              CustomTextFieldTesting(
                maxLength: 10,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                controller: controller.contactNumberController,
                hint: 'Enter contact number',
                keyboardType: TextInputType.number,
                validator: (value) {
                  return null; // Validation moved to submit button
                },
              ),
              SizedBox(height: height * 0.01),
              Text("Room size", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              SizedBox(height: height * 0.01),
              CustomTextFieldTesting(
                maxLength: 5,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                controller: controller.roomSizeController,
                hint: 'Enter your room size (in sq ft)',
                keyboardType: TextInputType.number,
                validator: (value) {
                  return null; // Validation moved to submit button
                },
              ),
              SizedBox(height: height * 0.01),
              Text("Current Address", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              SizedBox(height: height * 0.01),
              CustomTextFieldTesting(
                controller: controller.currentAddressController,
                hint: 'Tap to fetch current address',
                readOnly: true,
                onTap: () {
                  controller.getCurrentLocation(isForAddressField: false);
                },
                validator: (value) {
                  return null; // Validation moved to submit button
                },
              ),
              SizedBox(height: height * 0.04),
              Text("Is there a lift?", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              Obx(() => CustomRadioButton(
                label: "Yes",
                value: "yes",
                groupValue: controller.selectedValue.value,
                onChanged: (val) => controller.updateSelectedValue(val),
                activeColor: Colors.teal,
                textStyle: TextStyle(color: Colors.black, fontSize: 15),
              )),
              Obx(() => CustomRadioButton(
                label: "No",
                value: "no",
                groupValue: controller.selectedValue.value,
                onChanged: (val) => controller.updateSelectedValue(val),
                activeColor: Colors.teal,
                textStyle: TextStyle(color: Colors.black, fontSize: 15),
              )),
              SizedBox(height: height * 0.03),
              Text("Is kitchen available?", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              Obx(() => CustomRadioButton(
                label: "Yes",
                value: "yes",
                groupValue: controller.kitchenValue.value,
                onChanged: (val) => controller.updateKitchenValue(val),
                activeColor: Colors.teal,
                textStyle: TextStyle(color: Colors.black, fontSize: 15),
              )),
              Obx(() => CustomRadioButton(
                label: "No",
                value: "no",
                groupValue: controller.kitchenValue.value,
                onChanged: (val) => controller.updateKitchenValue(val),
                activeColor: Colors.teal,
                textStyle: TextStyle(color: Colors.black, fontSize: 15),
              )),
              SizedBox(height: height * 0.03),
              Text("Is parking available?", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              Obx(() => CustomRadioButton(
                label: "Yes",
                value: "yes",
                groupValue: controller.parkingValue.value,
                onChanged: (val) => controller.updateParkingValue(val),
                activeColor: Colors.teal,
                textStyle: TextStyle(color: Colors.black, fontSize: 15),
              )),
              Obx(() => CustomRadioButton(
                label: "No",
                value: "no",
                groupValue: controller.parkingValue.value,
                onChanged: (val) => controller.updateParkingValue(val),
                activeColor: Colors.teal,
                textStyle: TextStyle(color: Colors.black, fontSize: 15),
              )),
              SizedBox(height: height * 0.03),
              Text("Room type?", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              beadRoomSelection(),
              SizedBox(height: height * 0.03),
              Text("How many bathrooms?", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              bathRoomSelectionWidth(width),
              SizedBox(height: height * 0.03),
              Text("To whom do you want to give the room?", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              CheckBoxForGender(),
              SizedBox(height: height * 0.02),
              Text("Minimum stay (in months)", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              SizedBox(height: height * 0.01),
              CustomTextFieldTesting(
                maxLength: 3,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                controller: controller.minStayController,
                hint: 'Enter minimum stay duration',
                keyboardType: TextInputType.number,
                validator: (value) {
                  return null; // Validation moved to submit button
                },
              ),
              SizedBox(height: height * 0.02),
              Text("What's the monthly rent?", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              SizedBox(height: height * 0.01),
              CustomTextFieldTesting(
                maxLength: 7,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                controller: controller.rentController,
                hint: 'Enter amount',
                keyboardType: TextInputType.number,
                validator: (value) {
                  return null; // Validation moved to submit button
                },
              ),
              Obx(() => GestureDetector(
                onTap: () => controller.electricitybilSelection(!controller.electricitybill.value),
                child: CheckboxListTile(
                  title: Text(
                    "Electricity bill include room rent",
                    style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700),
                  ),
                  value: controller.electricitybill.value,
                  onChanged: (value) {
                    controller.electricitybilSelection(value!);
                  },
                  activeColor: Colors.teal,
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                ),
              )),
              SizedBox(height: height * 0.02),
              Text("What is deposit amount?", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              SizedBox(height: height * 0.01),
              CustomTextFieldTesting(
                maxLength: 7,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                controller: controller.depositController,
                hint: 'Enter amount',
                keyboardType: TextInputType.number,
                validator: (value) {
                  return null; // Validation moved to submit button
                },
              ),
              SizedBox(height: height * 0.03),
              Text("Add remark", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              SizedBox(height: height * 0.01),
              CustomTextFieldTesting(
                maxLength: 1000,
                controller: controller.remarkController,
                hint: 'Enter any additional remarks',
                validator: (value) {
                  return null; // Validation moved to submit button
                },
              ),
              SizedBox(height: height * 0.03),
              Text("Upload Room Images (Max 5)", style: TextStyle(color: Colors.black, fontSize: 14,fontWeight: FontWeight.w700)),
              SizedBox(height: height * 0.01),
              uploadRoomImages(controller),
              SizedBox(height: height * 0.03),
              Center(
                child: Obx(() => Container(
                  width: width * 0.65,
                  decoration: BoxDecoration(),
                  child: TextButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () {
                      controller.validateAndSubmit();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    child: controller.isLoading.value
                        ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.teal,
                        strokeWidth: 2,
                      ),
                    )
                        : Text(
                      "Submit",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                )),
              ),
              SizedBox(height: height * 0.05),
            ],
          ),
        ),
        SizedBox(height: height * 0.03),
      ],
    ),
  );
}

class AddRoomsController extends GetxController {
  var selectedValue = "".obs; // Lift availability
  var singleroomValue = "".obs; // Bedroom type
  var bathRoomValue = "".obs; // Bathroom count
  var kitchenValue = "".obs; // Kitchen availability
  var parkingValue = "".obs; // Parking availability
  var isFamilySelected = false.obs;
  var isOnlyGirlsSelected = false.obs;
  var isBoysSelected = false.obs;
  var electricitybill = false.obs;
  var uploadedImages = <File>[].obs; // List of selected image files
  var isLoading = false.obs;
  var isFetchingLocation = false.obs; // Loader for location fetching
  var latitude = 0.0.obs; // Store latitude
  var longitude = 0.0.obs; // Store longitude

  // Text controllers for input fields
  final addressController = TextEditingController();
  final roomSizeController = TextEditingController();
  final rentController = TextEditingController();
  final depositController = TextEditingController();
  final remarkController = TextEditingController();
  final contactNumberController = TextEditingController();
  final minStayController = TextEditingController();
  final currentAddressController = TextEditingController(); // Controller for current address
  var selectedRoomTypes = <String>[].obs; // List of selected room types
  // Firebase instances
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final DatabaseReference _database = FirebaseDatabase.instance.ref().child('rooms');
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Image picker
  final ImagePicker _picker = ImagePicker();

  void updateSelectedValue(String value) {
    selectedValue.value = value;
  }

  void roomSelection(String value) {
    singleroomValue.value = value;
  }

  void bathroomSelection(String value) {
    bathRoomValue.value = value;
  }

  void updateKitchenValue(String value) {
    kitchenValue.value = value;
  }

  void updateParkingValue(String value) {
    parkingValue.value = value;
  }

  void updateFamilySelection(bool? value) {
    if (value != null) isFamilySelected.value = value;
  }

  void updateOnlyGirlsSelection(bool? value) {
    if (value != null) isOnlyGirlsSelected.value = value;
  }

  void updateBoysSelection(bool? value) {
    if (value != null) isBoysSelected.value = value;
  }

  void electricitybilSelection(bool? value) {
    if (value != null) electricitybill.value = value;
  }

  void toggleRoomType(String type) {
    if (selectedRoomTypes.contains(type)) {
      selectedRoomTypes.remove(type);
    } else {
      selectedRoomTypes.add(type);
    }
  }

  // Show bottom sheet for selecting image source
  void showImageSourceOptions() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Camera'),
              onTap: () {
                Get.back(); // Close bottom sheet
                pickFromCamera();
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library),
              title: Text('Gallery'),
              onTap: () {
                Get.back(); // Close bottom sheet
                pickFromGallery();
              },
            ),
          ],
        ),
      ),
      backgroundColor: Colors.transparent,
    );
  }

  // Pick single image from camera
  Future<void> pickFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null && uploadedImages.length < 5) {
        uploadedImages.add(File(image.path));
      } else if (uploadedImages.length >= 5) {
        Fluttertoast.showToast(
          msg: 'Maximum 5 images allowed',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to pick image from camera: $e',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }

  // Pick multiple images from gallery
  Future<void> pickFromGallery() async {
    try {
      final int remainingSlots = 5 - uploadedImages.length;
      if (remainingSlots <= 0) {
        Fluttertoast.showToast(
          msg: 'Maximum 5 images allowed',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
        return;
      }

      final List<XFile> images = await _picker.pickMultiImage(limit: remainingSlots);
      if (images.isNotEmpty) {
        for (var image in images) {
          if (uploadedImages.length < 5) {
            uploadedImages.add(File(image.path));
          }
        }
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to pick images from gallery: $e',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }

  // Compress image before upload
  Future<File> compressImage(File imageFile) async {
    try {
      final tempDir = await Directory.systemTemp.createTemp();
      final targetPath = '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';

      var compressedBytes = await FlutterImageCompress.compressWithFile(
        imageFile.absolute.path,
        minWidth: 1024,
        minHeight: 1024,
        quality: 80,
        format: CompressFormat.jpeg,
      );

      if (compressedBytes != null) {
        final compressedFile = File(targetPath)..writeAsBytesSync(compressedBytes);
        print("Image compressed: Original size ${imageFile.lengthSync()} -> Compressed size ${compressedFile.lengthSync()}");
        return compressedFile;
      } else {
        print("Compression failed, using original image");
        return imageFile;
      }
    } catch (e) {
      print("Error compressing image: $e");
      return imageFile;
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < uploadedImages.length) {
      uploadedImages.removeAt(index);
    }
  }

  Future<void> getCurrentLocation({required bool isForAddressField}) async {
    try {
      isFetchingLocation.value = true; // Show loader
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        isFetchingLocation.value = false;
        Fluttertoast.showToast(
          msg: 'Please enable your location services.',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          isFetchingLocation.value = false;
          Fluttertoast.showToast(
            msg: 'Location permissions are denied.',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        isFetchingLocation.value = false;
        Fluttertoast.showToast(
          msg: 'Location permissions are permanently denied.',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Store latitude and longitude
      latitude.value = position.latitude;
      longitude.value = position.longitude;

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks.first;
        String streetNumber = placemark.street ?? '';
        String locality = placemark.locality ?? '';
        String city = placemark.administrativeArea ?? '';
        String pincode = placemark.postalCode ?? '';
        String colonyName = placemark.subLocality ?? '';
        String country = placemark.country ?? '';

        String formattedAddress = [
          streetNumber.isNotEmpty ? '$streetNumber' : '',
          colonyName.isNotEmpty ? '$colonyName' : '',
          locality.isNotEmpty ? '$locality' : '',
          pincode.isNotEmpty ? '$pincode' : '',
          city.isNotEmpty ? '$city' : '',
          country.isNotEmpty ? '$country' : '',
        ].where((e) => e.isNotEmpty).join(', ');

        // Update the appropriate controller based on the parameter
        if (isForAddressField) {
          addressController.text = formattedAddress;
        } else {
          currentAddressController.text = formattedAddress;
        }

        Fluttertoast.showToast(
          msg: 'Please fill in Plot Number and Flat Number if applicable.',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green.shade700,
          textColor: Colors.white,
        );
      } else {
        Fluttertoast.showToast(
          msg: 'Could not retrieve address.',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to get location: $e',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
      isFetchingLocation.value = false; // Hide loader
    }
  }

  Future<List<String>> uploadImagesToStorage(String roomId) async {
    List<String> downloadUrls = [];
    try {
      for (int i = 0; i < uploadedImages.length; i++) {
        // Compress image before upload
        File compressedImage = await compressImage(uploadedImages[i]);

        String fileName = 'rooms/$roomId/image_$i.jpg';
        Reference storageRef = _storage.ref().child(fileName);
        UploadTask uploadTask = storageRef.putFile(compressedImage, SettableMetadata(contentType: 'image/jpeg'));
        TaskSnapshot snapshot = await uploadTask;
        String downloadUrl = await snapshot.ref.getDownloadURL();
        downloadUrls.add(downloadUrl);
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to upload images: $e',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
    return downloadUrls;
  }

  void validateAndSubmit() {
    // Address validation
    if (addressController.text.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter the address!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }
    if (addressController.text.length < 5) {
      Fluttertoast.showToast(
        msg: 'Address must be at least 5 characters long!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Current Address validation
    if (currentAddressController.text.isEmpty || latitude.value == 0.0 || longitude.value == 0.0) {
      Fluttertoast.showToast(
        msg: 'Please fetch your current address!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Contact number validation
    if (contactNumberController.text.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter the contact number!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }
    if (!RegExp(r'^\d{10}$').hasMatch(contactNumberController.text)) {
      Fluttertoast.showToast(
        msg: 'Please enter a valid 10-digit contact number!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Room size validation
    if (roomSizeController.text.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter the room size!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }
    if (int.tryParse(roomSizeController.text) == null || int.parse(roomSizeController.text) <= 0) {
      Fluttertoast.showToast(
        msg: 'Please enter a valid room size (greater than 0)!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Lift availability validation
    if (selectedValue.value.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please select lift availability!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Kitchen availability validation
    if (kitchenValue.value.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please select kitchen availability!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Parking availability validation
    if (parkingValue.value.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please select parking availability!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Bedroom type validation
    // if (singleroomValue.value.isEmpty) {
    //   Fluttertoast.showToast(
    //     msg: 'Please select bedroom type!',
    //     toastLength: Toast.LENGTH_SHORT,
    //     gravity: ToastGravity.BOTTOM,
    //     backgroundColor: Colors.red,
    //     textColor: Colors.white,
    //   );
    //   return;
    // }

    // Replace old bedroom validation
    if (selectedRoomTypes.isEmpty) {
      Fluttertoast.showToast(msg: 'Please select at least one room type!');
      return;
    }

    // Bathroom count validation
    if (bathRoomValue.value.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please select bathroom count!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Target audience validation
    if (!isFamilySelected.value && !isOnlyGirlsSelected.value && !isBoysSelected.value) {
      Fluttertoast.showToast(
        msg: 'Please select at least one target audience!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Minimum stay validation
    if (minStayController.text.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter the minimum stay duration!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }
    if (int.tryParse(minStayController.text) == null || int.parse(minStayController.text) <= 0) {
      Fluttertoast.showToast(
        msg: 'Please enter a valid minimum stay duration (greater than 0)!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Monthly rent validation
    if (rentController.text.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter the monthly rent!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }
    if (int.tryParse(rentController.text) == null || int.parse(rentController.text) <= 0) {
      Fluttertoast.showToast(
        msg: 'Please enter a valid monthly rent (greater than 0)!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Deposit amount validation
    if (depositController.text.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter the deposit amount!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }
    if (int.tryParse(depositController.text) == null || int.parse(depositController.text) <= 0) {
      Fluttertoast.showToast(
        msg: 'Please enter a valid deposit amount (greater than 0)!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Remark validation
    if (remarkController.text.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter a remark!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }
    if (remarkController.text.length < 10) {
      Fluttertoast.showToast(
        msg: 'Remark must be at least 10 characters long!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Image validation
    if (uploadedImages.isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please upload at least one image!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    submitRoomData();
  }

  Future<void> submitRoomData() async {
    try {
      isLoading.value = true;
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        Fluttertoast.showToast(
          msg: 'Please log in to add a room',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
        Get.toNamed('/login');
        return;
      }

      String roomId = _database.push().key!;
      List<String> imageUrls = await uploadImagesToStorage(roomId);

      Map<String, dynamic> roomData = {
        'userId': currentUser.uid,
        'address': addressController.text,
        'current_address': currentAddressController.text,
        'contact_number': contactNumberController.text,
        'room_size': roomSizeController.text,
        'has_lift': selectedValue.value,
        'has_kitchen': kitchenValue.value,
        'has_parking': parkingValue.value,
        'bedroom_type': singleroomValue.value,
        'bathroom_count': bathRoomValue.value,
        'target_audience': {
          'family': isFamilySelected.value,
          'only_girls': isOnlyGirlsSelected.value,
          'boys': isBoysSelected.value,
        },
        'minimum_stay': minStayController.text,
        'monthly_rent': rentController.text,
        'electricity_bill_included': electricitybill.value,
        'deposit_amount': depositController.text,
        'remarks': remarkController.text,
        'image_urls': imageUrls,
        'latitude': latitude.value,
        'longitude': longitude.value,
        'timestamp': DateTime.now().toIso8601String(),
        'isActive': true,  // YE LINE ADD KAR DE
        'bedroom_type': selectedRoomTypes, // List of strings
      };

      await _database.child(roomId).set(roomData);

      Fluttertoast.showToast(
        msg: 'Room data saved successfully',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.green,
        textColor: Colors.white,
      );

      addressController.clear();
      currentAddressController.clear();
      contactNumberController.clear();
      roomSizeController.clear();
      rentController.clear();
      depositController.clear();
      remarkController.clear();
      minStayController.clear();
      selectedValue.value = "";
      singleroomValue.value = "";
      bathRoomValue.value = "";
      kitchenValue.value = "";
      parkingValue.value = "";
      isFamilySelected.value = false;
      isOnlyGirlsSelected.value = false;
      isBoysSelected.value = false;
      electricitybill.value = false;
      uploadedImages.clear();
      latitude.value = 0.0;
      longitude.value = 0.0;
      selectedRoomTypes.clear();

      // Navigate back or to another screen after submission
      Get.back(); // Or use Get.offAllNamed('/home') to clear the navigation stack
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to save data: $e',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    Get.log('Disposing AddRoomsController'); // Debugging log
    addressController.dispose();
    roomSizeController.dispose();
    rentController.dispose();
    depositController.dispose();
    remarkController.dispose();
    contactNumberController.dispose();
    minStayController.dispose();
    currentAddressController.dispose();
    super.onClose();
  }
}

class CustomRadioButton extends StatelessWidget {
  final String label;
  final dynamic value;
  final dynamic groupValue;
  final ValueChanged<dynamic> onChanged;
  final Color activeColor;
  final TextStyle textStyle;

  const CustomRadioButton({
    Key? key,
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.activeColor = Colors.blue,
    this.textStyle = const TextStyle(color: Colors.black, fontSize: 14),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onChanged(value);
      },
      child: Container(
        color: Colors.transparent,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Radio(
              value: value,
              groupValue: groupValue,
              onChanged: onChanged,
              activeColor: activeColor,
            ),
            Text(label, style: textStyle),
          ],
        ),
      ),
    );
  }
}

class CustomTextFieldTesting extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final bool readOnly;
  final VoidCallback? onTap;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextFieldTesting({
    Key? key,
    this.controller,
    required this.hint,
    this.keyboardType,
    this.validator,
    this.focusNode,
    this.readOnly = false,
    this.onTap,
    this.maxLength,
    this.inputFormatters,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      controller: controller,
      keyboardType: keyboardType,
      readOnly: readOnly,
      onTap: onTap,
      maxLength: maxLength,
      inputFormatters: inputFormatters ?? [
        FilteringTextInputFormatter.allow(RegExp(r'.*')),
      ],
      decoration: InputDecoration(
        counterText: "",
        contentPadding: const EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.grey, width: 2),
        ),
      ),
      validator: validator,
    );
  }
}

/*Widget beadRoomSelection() {
  final AddRoomsController controller = Get.find<AddRoomsController>(); // Changed to Get.find
  return Column(
    children: [
      Obx(() => CustomRadioButton(
        label: "Single room",
        value: "single",
        groupValue: controller.singleroomValue.value,
        onChanged: (val) => controller.roomSelection(val),
        activeColor: Colors.teal,
        textStyle: TextStyle(color: Colors.black, fontSize: 15),
      )),
      Obx(() => CustomRadioButton(
        label: "Double room",
        value: "double",
        groupValue: controller.singleroomValue.value,
        onChanged: (val) => controller.roomSelection(val),
        activeColor: Colors.teal,
        textStyle: TextStyle(color: Colors.black, fontSize: 15),
      )),
    ],
  );
}*/
Widget beadRoomSelection() {
  final AddRoomsController controller = Get.find<AddRoomsController>();
  final List<String> roomTypes = ["Single Room", "1RK", "1BHK", "2BHK", "3BHK", "4BHK"];

  return Column(
    children: roomTypes.map((type) {
      return Obx(() => GestureDetector(
        onTap: () => controller.toggleRoomType(type),
        child: CheckboxListTile(
          title: Text(type, style: TextStyle(fontSize: 15, color: Colors.black)),
          value: controller.selectedRoomTypes.contains(type),
          onChanged: (val) => controller.toggleRoomType(type),
          activeColor: Colors.teal,
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
          dense: true,
        ),
      ));
    }).toList(),
  );
}

Widget uploadRoomImages(AddRoomsController controller) {
  return Obx(() {
    final imageWidgets = controller.uploadedImages.asMap().entries.map((entry) {
      int index = entry.key;
      File imageFile = entry.value;
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Stack(
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
              ),
              child: Image.file(
                imageFile,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () => controller.removeImage(index),
              ),
            ),
          ],
        ),
      );
    }).toList();

    final addImageWidget = controller.uploadedImages.length < 5
        ? GestureDetector(
      onTap: () => controller.showImageSourceOptions(),
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.blue[100],
          border: Border.all(color: Colors.blue),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Center(
          child: Icon(
            Icons.add,
            color: Colors.blue,
            size: 40,
          ),
        ),
      ),
    )
        : SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ...imageWidgets,
          addImageWidget,
        ],
      ),
    );
  });
}

Widget bathRoomSelectionWidth(double width) {
  final AddRoomsController controller = Get.find<AddRoomsController>(); // Changed to Get.find
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Obx(() => CustomRadioButton(
        label: "1",
        value: "1",
        groupValue: controller.bathRoomValue.value,
        onChanged: (val) => controller.bathroomSelection(val),
        activeColor: Colors.teal,
        textStyle: TextStyle(color: Colors.black, fontSize: 15),
      )),
      Obx(() => CustomRadioButton(
        label: "2",
        value: "2",
        groupValue: controller.bathRoomValue.value,
        onChanged: (val) => controller.bathroomSelection(val),
        activeColor: Colors.teal,
        textStyle: TextStyle(color: Colors.black, fontSize: 15),
      )),
      Obx(() => CustomRadioButton(
        label: "3",
        value: "3",
        groupValue: controller.bathRoomValue.value,
        onChanged: (val) => controller.bathroomSelection(val),
        activeColor: Colors.teal,
        textStyle: TextStyle(color: Colors.black, fontSize: 15),
      )),
      Obx(() => CustomRadioButton(
        label: "4",
        value: "4",
        groupValue: controller.bathRoomValue.value,
        onChanged: (val) => controller.bathroomSelection(val),
        activeColor: Colors.teal,
        textStyle: TextStyle(color: Colors.black, fontSize: 15),
      )),
    ],
  );
}

Widget CheckBoxForGender() {
  final AddRoomsController controller = Get.find<AddRoomsController>(); // Changed to Get.find
  return Column(
    children: [
      Obx(() => GestureDetector(
        onTap: () => controller.updateFamilySelection(!controller.isFamilySelected.value),
        child: CheckboxListTile(
          title: Text("Family"),
          value: controller.isFamilySelected.value,
          onChanged: (value) => controller.updateFamilySelection(value),
          activeColor: Colors.teal,
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
        ),
      )),
      Obx(() => GestureDetector(
        onTap: () => controller.updateOnlyGirlsSelection(!controller.isOnlyGirlsSelected.value),
        child: CheckboxListTile(
          title: Text("Only Girls"),
          value: controller.isOnlyGirlsSelected.value,
          onChanged: (value) => controller.updateOnlyGirlsSelection(value),
          activeColor: Colors.teal,
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
        ),
      )),
      Obx(() => GestureDetector(
        onTap: () => controller.updateBoysSelection(!controller.isBoysSelected.value),
        child: CheckboxListTile(
          title: Text("Boys"),
          value: controller.isBoysSelected.value,
          onChanged: (value) => controller.updateBoysSelection(value),
          activeColor: Colors.teal,
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
        ),
      )),
    ],
  );
}