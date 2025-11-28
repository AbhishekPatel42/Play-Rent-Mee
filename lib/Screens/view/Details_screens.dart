
import 'dart:convert';
import 'package:abhishek/utils/colors_screen.dart';
import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shimmer/shimmer.dart';
import '../../controllers/dashboard_controller.dart';
import '../../utils/widgets/showImage.dart';
import 'package:abhishek/utils/widgets/text_screen.dart';
import 'package:abhishek/utils/widgets/TextBatton_screen.dart';
import '../../utils/widgets/viewImageScreen.dart';

class DetailScreen extends StatefulWidget {
  final List<String>? roomImage;
  final int price;
  final String roomType; // Already a String (joined list)
  final String title;
  final String? distance;
  final List<String>? profileImage;
  final Map<String, dynamic> roomData;
  final double? latitude;
  final double? longitude;
  final dynamic hide;

  const DetailScreen({
    this.hide,
    super.key,
    this.roomImage = const [],
    required this.price,
    required this.title,
    this.distance,
    this.profileImage = const [],
    required this.roomType,
    required this.roomData,
    this.latitude,
    this.longitude,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final CarouselSliderController _carouselController = CarouselSliderController();
  RxInt currentIndex = 0.obs;
  final DashboardController dashboardController = Get.find<DashboardController>();
  static final Location _location = Location();
  late Razorpay _razorpay;
  RxBool isPaymentValid = false.obs;
  RxString paymentMessage = ''.obs;
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);

    print('DetailScreen init with roomData: ${jsonEncode(widget.roomData)}');
    print('Room Type (joined): ${widget.roomType}');
  }

  Future<List<Map<String, dynamic>>> getUserPaymentHistory() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return [];
      final snapshot = await _database.child('payments').child(user.uid).get();
      if (snapshot.exists) {
        final data = Map<String, dynamic>.from(snapshot.value as Map);
        return data.entries.map((e) => Map<String, dynamic>.from(e.value)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching payment history: $e');
      return [];
    }
  }

  String formatTimestamp(int timestamp) {
    try {
      final date = DateTime.fromMillisecondsSinceEpoch(timestamp);
      return DateFormat('dd/MM/yyyy, HH:mm').format(date);
    } catch (e) {
      return 'Invalid Date';
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      final prefs = await SharedPreferences.getInstance();
      String? userData = prefs.getString('user_data');
      String name = 'Unknown', email = 'unknown@example.com';
      if (userData != null) {
        var jsonMap = jsonDecode(userData);
        name = jsonMap['user']['full_name'] ?? 'Unknown';
        email = jsonMap['user']['email'] ?? 'unknown@example.com';
      }
      final paymentData = {
        'userId': user.uid,
        'amount': 50,
        'name': name,
        'email': email,
        'paymentId': response.paymentId,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      };
      await _database.child('payments').child(user.uid).push().set(paymentData);
      isPaymentValid.value = true;
      paymentMessage.value = '';
      Get.snackbar('Success', 'Payment successful!', backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      print('Error handling payment: $e');
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Get.snackbar('Error', 'Payment failed: ${response.message}', backgroundColor: Colors.red, colorText: Colors.white);
  }

  void _handleExternalWallet(ExternalWalletResponse response) {}

  void _openRazorpayCheckout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? userData = prefs.getString('user_data');
      String contact = '1234567890', email = 'user@example.com';
      if (userData != null) {
        var jsonMap = jsonDecode(userData);
        contact = jsonMap['user']['phone'] ?? contact;
        email = jsonMap['user']['email'] ?? email;
      }
      var options = {
        'key': 'rzp_test_yds44ayQjStCiB',
        'amount': 5000,
        'name': 'Room Booking App',
        'description': '1 Month Access to Contact and Directions',
        'prefill': {'contact': contact, 'email': email},
        'theme': {'color': '#528FF0'},
      };
      _razorpay.open(options);
    } catch (e) {
      Get.snackbar('Error', 'Failed to initiate payment', backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  int _getRoomIndex() {
    String roomId = widget.roomData['roomId']?.toString() ?? '';
    if (roomId.isEmpty) return -1;
    return dashboardController.roomsList.indexWhere((room) => room['roomId']?.toString() == roomId);
  }

  Future<void> openGoogleMapsRoute() async {
    try {
      if (widget.latitude == null || widget.longitude == null) {
        Get.snackbar('Error', 'Location not available', backgroundColor: Colors.red, colorText: Colors.white);
        return;
      }

      bool serviceEnabled = await _location.serviceEnabled();
      if (!serviceEnabled) serviceEnabled = await _location.requestService();
      if (!serviceEnabled) return;

      PermissionStatus permission = await _location.hasPermission();
      if (permission == PermissionStatus.denied) {
        permission = await _location.requestPermission();
        if (permission != PermissionStatus.granted) return;
      }

      LocationData currentLocation = await _location.getLocation();
      if (currentLocation.latitude == null || currentLocation.longitude == null) {
        Get.snackbar('Error', 'Unable to get current location', backgroundColor: Colors.red, colorText: Colors.white);
        return;
      }

      final String googleMapsUrl = 'google.navigation:q=${widget.latitude},${widget.longitude}&mode=d';
      final Uri mapsUri = Uri.parse(googleMapsUrl);
      if (await canLaunchUrl(mapsUri)) {
        await launchUrl(mapsUri, mode: LaunchMode.externalApplication);
      } else {
        final String webUrl = 'https://www.google.com/maps/dir/?api=1&destination=${widget.latitude},${widget.longitude}';
        if (await canLaunchUrl(Uri.parse(webUrl))) {
          await launchUrl(Uri.parse(webUrl), mode: LaunchMode.externalApplication);
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to open maps', backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    if (phoneNumber.isEmpty || phoneNumber == 'No contact') {
      Get.snackbar('Error', 'No contact number', backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    }
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  Widget _buildSliverAppBar() {
    List<String> imageList = widget.roomImage?.isNotEmpty == true
        ? widget.roomImage!
        : ['assets/Images/placeholder.jpg'];

    final height = MediaQuery.of(context).size.height;

    return SliverAppBar(
      expandedHeight: height * 0.41,
      floating: false,
      pinned: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      stretch: true,
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.blurBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            CarouselSlider(
              items: imageList.map((imagePath) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Showimage(
                          imageList: imageList,
                          initialIndex: imageList.indexOf(imagePath),
                        ),
                      ),
                    );
                  },
                  child: CachedNetworkImage(
                    imageUrl: imagePath,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(color: Colors.grey[200]),
                    ),
                    errorWidget: (_, __, ___) => Image.asset('assets/Images/placeholder.jpg', fit: BoxFit.cover),
                  ),
                );
              }).toList(),
              carouselController: _carouselController,
              options: CarouselOptions(
                height: height * 0.48,
                viewportFraction: 1.0,
                enlargeCenterPage: false,
                padEnds: false,
                scrollPhysics: const ClampingScrollPhysics(),
                autoPlay: false,
                onPageChanged: (index, _) => currentIndex.value = index,
              ),
            ),

            // Dots
            Positioned(
              bottom: height * 0.02,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: imageList.asMap().entries.map((entry) {
                  return Obx(() => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: currentIndex.value == entry.key ? 24 : 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: currentIndex.value == entry.key ? Colors.teal : Colors.white.withOpacity(0.6),
                    ),
                  ));
                }).toList(),
              ),
            ),

            // Counter
            Positioned(
              top: 40,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Obx(() => Text(
                  '${currentIndex.value + 1}/${imageList.length}',
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                )),
              ),
            ),
          ],
        ),
      ),

      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      actions: [
        if (widget.hide != "hide")
          Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Obx(() {
              int roomIndex = _getRoomIndex();
              if (roomIndex == -1 || roomIndex >= dashboardController.isFavoriteList.length) {
                return IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {});
              }
              return IconButton(
                icon: Icon(
                  dashboardController.isFavoriteList[roomIndex].value ? Icons.favorite : Icons.favorite_border,
                  color: dashboardController.isFavoriteList[roomIndex].value ? Colors.red : Colors.black,
                ),
                onPressed: () => dashboardController.toggleFavorite(roomIndex),
              );
            }),
          ),
        const SizedBox(width: 58),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      extendBodyBehindAppBar: true,
      // backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            FloatingActionButton.extended(
              heroTag: "callBtn",
              backgroundColor: ColorsClass.primaryColor,
              onPressed: () => _makePhoneCall(widget.roomData['contact_number']?.toString() ?? ''),
              icon: const Icon(Icons.call, color: Colors.white, size: 20),
              label: const Text("Contact Owner", style: TextStyle(color: Colors.white, fontSize: 14)),
            ),
            const SizedBox(width: 12),
            FloatingActionButton.extended(
              heroTag: "directionBtn",
              backgroundColor: ColorsClass.primaryColor,
              onPressed: openGoogleMapsRoute,
              icon: const Icon(Icons.directions, color: Colors.white, size: 20),
              label: const Text("Get Directions", style: TextStyle(color: Colors.white, fontSize: 14)),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + Price
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [Colors.white, Colors.grey[50]!], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RMText(widget.title, fontSize: 20, fontWeight: FontWeight.w800),
                      const SizedBox(height: 8),
                      RMText("₹${widget.price}/month", fontSize: 19, fontWeight: FontWeight.w700, color: ColorsClass.primaryColor),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // Owner Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))],
                    ),
                    child: Row(
                      children: [
                        FutureBuilder<String?>(
                          future: dashboardController.getUserProfileImage(widget.roomData['userId']),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) return _buildShimmerProfileAvatar();
                            return GestureDetector(
                              onTap: () => snapshot.data != null
                                  ? Navigator.push(context, MaterialPageRoute(builder: (_) => Viewimagescreen(imageUrl: snapshot.data!)))
                                  : null,
                              child: Container(
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(colors: [Colors.teal, Colors.teal[300]!]),
                                ),
                                child: CircleAvatar(
                                  radius: 32,
                                  backgroundImage: snapshot.data != null
                                      ? CachedNetworkImageProvider(snapshot.data!)
                                      : const AssetImage("assets/profileImage.png") as ImageProvider,
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Householder", style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                              const SizedBox(height: 4),
                              FutureBuilder<String?>(
                                future: dashboardController.getUserName(widget.roomData['userId']),
                                builder: (context, snapshot) => Text(
                                  snapshot.data ?? "Unknown User",
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Facilities
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber[700], size: 24),
                          const SizedBox(width: 8),
                          const RMText("Room Facilities", fontSize: 22, fontWeight: FontWeight.w800),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Room Type (Joined String)
                      _buildFacilityCard(
                        icon: Icons.roofing_outlined,
                        title: 'Room Type',
                        value: widget.roomType, // Already joined
                        color: Colors.purple,
                      ),
                      const SizedBox(height: 12),
                      _buildFacilityCard(icon: Icons.bathroom, title: 'Bathrooms', value: widget.roomData['bathroom_count']?.toString() ?? 'N/A', color: Colors.blue),
                      const SizedBox(height: 12),
                      _buildFacilityCard(icon: Icons.electric_bolt, title: 'Electricity Bill', value: widget.roomData['electricity_bill_included'] == true ? 'Included' : 'Not Included', color: Colors.orange),
                      const SizedBox(height: 12),
                      _buildFacilityCard(icon: Icons.money, title: 'Deposit Amount', value: '₹${widget.roomData['deposit_amount'] ?? 'N/A'}', color: Colors.green),
                      const SizedBox(height: 12),
                      _buildFacilityCard(icon: Icons.home, title: 'Kitchen', value: widget.roomData['has_kitchen'] == true ? 'Attached Kitchen' : 'No Kitchen', color: Colors.red),
                      const SizedBox(height: 12),
                      _buildFacilityCard(icon: Icons.height, title: 'Room Size', value: '${widget.roomData['room_size'] ?? 'N/A'} sq.ft', color: Colors.teal),
                      const SizedBox(height: 12),
                      _buildFacilityCard(icon: Icons.calendar_today, title: 'Minimum Stay', value: '${widget.roomData['minimum_stay'] ?? 0} months', color: Colors.indigo),
                      const SizedBox(height: 12),
                      _buildFacilityCard(icon: Icons.local_parking, title: 'Parking', value: widget.roomData['has_parking'] == true ? 'Available' : 'Not Available', color: Colors.cyan),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Rules
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [Colors.teal[50]!, Colors.white]),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.teal[100]!, width: 2),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.rule, color: Colors.teal[700], size: 24),
                            const SizedBox(width: 8),
                            const RMText("Room Rules", fontSize: 22, fontWeight: FontWeight.w800, color: ColorsClass.primaryColor),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text("Please check with the householder for specific rules.", style: TextStyle(color: Colors.grey[700], fontSize: 14)),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFacilityCard({required IconData icon, required String title, required String value, required MaterialColor color}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color[100]!, width: 1.5),
        boxShadow: [BoxShadow(color: color.withOpacity(0.08), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color[50], borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color[700], size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 13, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerProfileAvatar() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(width: 70, height: 70, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white)),
    );
  }
}