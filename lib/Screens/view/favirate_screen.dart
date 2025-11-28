import 'package:abhishek/utils/colors_screen.dart';
import 'package:abhishek/utils/widgets/text_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shimmer/shimmer.dart';
import '../../controllers/dashboard_controller.dart';
import '../../utils/widgets/AppBar.dart';
import 'Details_screens.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final DashboardController controller = Get.find<DashboardController>();
    final FirebaseAuth _auth = FirebaseAuth.instance;
    final DatabaseReference _usersRef = FirebaseDatabase.instance.ref().child('users');

    return Scaffold(
      appBar: RMhomeAppbar(
        title: 'Favorite Rooms',
        ledin: false,
      ),
      body: StreamBuilder(
        stream: _auth.currentUser != null
            ? _usersRef.child(_auth.currentUser!.uid).child('favorites').onValue
            : null,
        builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
          if (_auth.currentUser == null) {
            return const Center(child: Text("Please log in to view favorites"));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildShimmerList(height, width);
          }

          if (!snapshot.hasData || snapshot.data!.snapshot.value == null) {
            return const Center(child: Text("No favorite rooms found!"));
          }

          Map<dynamic, dynamic> favorites = snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
          var favoriteRoomIds = favorites.keys.toList();

          return SingleChildScrollView(
            child: ListView.builder(
              itemCount: favoriteRoomIds.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                var room = controller.roomsList[index];
                var roomId = favoriteRoomIds[index];
                // var room = controller.roomsList[index];
                // String roomId = room['roomId'];

                var roomlatelong = controller.roomLocations.firstWhere(
                      (element) => element['roomId'] == roomId,
                  orElse: () => {
                    'latitude': 0.0,
                    'longitude': 0.0,
                    'address': room['address'] ?? 'Unknown',
                    'distance': null,
                  },
                );

                return FutureBuilder<Map<String, dynamic>>(
                  future: controller.getRoomById(roomId),
                  builder: (context, AsyncSnapshot<Map<String, dynamic>> roomSnapshot) {
                    if (roomSnapshot.connectionState == ConnectionState.waiting) {
                      return _buildShimmerCard(height, width);
                    }

                    if (!roomSnapshot.hasData || roomSnapshot.data!.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    var room = roomSnapshot.data!;
                    List<String> imageList = List<String>.from(room['image_urls'] ?? []);

                    return InkWell(
                      onTap: () {
                        print("Tapped: ${room['address']}");
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          print("Navigating to DetailScreen...");
                          try {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailScreen(
                                  price: int.parse(room['monthly_rent'] ?? '0'),
                                  title: room['address'] ?? "Room",
                                  profileImage: imageList,
                                  roomType: room['bedroom_type'] ?? "Unknown",
                                  roomData: room,
                                  roomImage: imageList,
                                ),
                              ),
                            );
                          } catch (e) {
                            print("Navigation error: $e");
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Error navigating: $e")),
                            );
                          }
                        });
                      },
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              SizedBox(
                                height: height * 0.29,
                                width: width,
                                child: CarouselSlider(
                                  items: imageList.isNotEmpty
                                      ? imageList.map((imageUrl) {
                                    return ClipRRect(
                                      borderRadius: BorderRadius.circular(5),
                                      child: Image.network(
                                        imageUrl,
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        height: height * 0.29,
                                        loadingBuilder: (context, child, loadingProgress) {
                                          if (loadingProgress == null) return child;
                                          return _buildShimmerImage(height, width);
                                        },
                                        errorBuilder: (context, error, stackTrace) => Container(
                                          color: Colors.grey.shade200,
                                          child: const Center(
                                            child: Icon(
                                              Icons.broken_image,
                                              size: 50,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList()
                                      : [
                                    Container(
                                      color: Colors.grey.shade200,
                                      child: const Center(
                                        child: Icon(
                                          Icons.broken_image,
                                          size: 50,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    )
                                  ],
                                  options: CarouselOptions(
                                    autoPlay: false,
                                    aspectRatio: 16 / 13,
                                    viewportFraction: 1.0,
                                    onPageChanged: (carouselIndex, reason) {
                                      if (index < controller.currentIndexList.length) {
                                        controller.currentIndexList[index].value = carouselIndex;
                                      }
                                    },
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 200,
                                left: 0,
                                right: 0,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: imageList.asMap().entries.map((entry) {
                                    return GestureDetector(
                                      onTap: () {
                                        if (index < controller.currentIndexList.length) {
                                          controller.currentIndexList[index].value = entry.key;
                                        }
                                      },
                                      child: Obx(() => AnimatedContainer(
                                        duration: const Duration(milliseconds: 300),
                                        width: index < controller.currentIndexList.length &&
                                            controller.currentIndexList[index].value == entry.key
                                            ? 17
                                            : 7,
                                        height: 10.0,
                                        margin: const EdgeInsets.symmetric(horizontal: 4.0),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: index < controller.currentIndexList.length &&
                                              controller.currentIndexList[index].value == entry.key
                                              ? Colors.blue
                                              : Colors.grey,
                                        ),
                                      )),
                                    );
                                  }).toList(),
                                ),
                              ),
                              Positioned(
                                top: 10,
                                right: 10,
                                child: Obx(() {
                                  int roomIndex = controller.roomsList.indexWhere((r) => r['roomId'] == roomId);
                                  if (roomIndex == -1) return const SizedBox.shrink();
                                  return Container(
                                    // decoration: BoxDecoration(
                                    //   color: Colors.white,
                                    //   borderRadius: BorderRadius.circular(4),
                                    // ),
                                    child: IconButton(
                                      icon: Icon(
                                        controller.isFavoriteList[roomIndex].value
                                            ? Icons.favorite
                                            : Icons.favorite_border_outlined,
                                        color: controller.isFavoriteList[roomIndex].value
                                            ? Colors.red
                                            : Colors.black,
                                      ),
                                      onPressed: () {
                                        print("Abhishek bhai, favorite button dabaya gaya!");
                                        controller.toggleFavorite(roomIndex);
                                      },
                                    ),
                                  );
                                }),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 10,
                                child:  FutureBuilder<String?>(
                                  future: controller.getUserProfileImage(room['userId']),
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState == ConnectionState.waiting) {
                                      return _buildShimmerProfileAvatar();
                                    }
                                    return CircleAvatar(
                                      radius: 35,
                                      backgroundImage: snapshot.hasData && snapshot.data != null
                                          ? CachedNetworkImageProvider(snapshot.data!)
                                          : const AssetImage("assets/Images/no_profile_image.png"),
                                    );
                                  },
                                ), /*Container(
                                  width: 70,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.grey.shade200,
                                  ),
                                  child: ClipOval(
                                    child: StreamBuilder(
                                      stream: _auth.currentUser != null
                                          ? _usersRef.child(_auth.currentUser!.uid).child('profileImage').onValue
                                          : null,
                                      builder: (context, AsyncSnapshot<DatabaseEvent> profileSnapshot) {
                                        if (profileSnapshot.connectionState == ConnectionState.waiting) {
                                          print("Loading profile image...");
                                          return _buildShimmerCircle();
                                        }
                                        if (!profileSnapshot.hasData || profileSnapshot.data!.snapshot.value == null) {
                                          print("No profile image found in Firebase for UID: ${_auth.currentUser?.uid}");
                                          return Image.asset(
                                            "assets/Images/no_profile_image.png",
                                            fit: BoxFit.cover,
                                            width: 70,
                                            height: 70,
                                            errorBuilder: (context, error, stackTrace) {
                                              print("Error loading asset image: $error");
                                              return _buildShimmerCircle();
                                            },
                                          );
                                        }

                                        String profileImageUrl = profileSnapshot.data!.snapshot.value as String;
                                        print("Profile image URL: $profileImageUrl");
                                        return Image.network(
                                          profileImageUrl,
                                          fit: BoxFit.cover,
                                          width: 70,
                                          height: 70,
                                          loadingBuilder: (context, child, loadingProgress) {
                                            if (loadingProgress == null) return child;
                                            return _buildShimmerCircle();
                                          },
                                          errorBuilder: (context, error, stackTrace) {
                                            print("Error loading profile image from URL: $error");
                                            return Image.asset(
                                              "assets/Images/no_profile_image.png",
                                              fit: BoxFit.cover,
                                              width: 70,
                                              height: 70,
                                              errorBuilder: (context, error, stackTrace) {
                                                print("Error loading fallback asset image: $error");
                                                return _buildShimmerCircle();
                                              },
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ),*/
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${room['bedroom_type']?.toUpperCase() ?? 'ROOM'} - ${room['bathroom_count'] ?? '1'} BATHROOM",
                                  style: const TextStyle(fontSize: 11),
                                ),
                                Text(
                                  room['address'] ?? "Unknown Address",
                                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          "PRICE",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          "Rs.${room['monthly_rent'] ?? '0'}",
                                          style: const TextStyle(fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                     Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "DISTANCE",
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.grey,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Obx(() => Text(
                                          controller.isLoading.value
                                              ? 'Loading...' // Jab data load ho raha ho
                                              : controller.isLocationAvailable.value && roomlatelong['distance'] != null
                                              ? "${roomlatelong['distance'].toStringAsFixed(2)} km"
                                              : (controller.isLocationAvailable.value ? 'Unknown distance' : 'Please enable location'),
                                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                                        )),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: height * 0.01),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }

  // Professional Shimmer Widget for List
  Widget _buildShimmerList(double height, double width) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: SingleChildScrollView(
        child: Column(
          children: List.generate(
            3,
                (index) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
              child: _buildShimmerCard(height, width),
            ),
          ),
        ),
      ),
    );
  }

  // Professional Shimmer Widget for Individual Card
  Widget _buildShimmerCard(double height, double width) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: height * 0.29,
          width: width,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: width * 0.4,
                height: 12,
                color: Colors.grey.shade300,
              ),
              const SizedBox(height: 8),
              Container(
                width: width * 0.6,
                height: 16,
                color: Colors.grey.shade300,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: width * 0.2,
                        height: 10,
                        color: Colors.grey.shade300,
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: width * 0.3,
                        height: 14,
                        color: Colors.grey.shade300,
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: width * 0.2,
                        height: 10,
                        color: Colors.grey.shade300,
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: width * 0.3,
                        height: 14,
                        color: Colors.grey.shade300,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: height * 0.01),
      ],
    );
  }

  // Professional Shimmer Widget for Image
  Widget _buildShimmerImage(double height, double width) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height * 0.29,
        width: width,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(5),
        ),
      ),
    );
  }

  // Professional Shimmer Widget for Profile Image
  Widget _buildShimmerCircle() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.shade300,
        ),
      ),
    );
  }
  Widget _buildShimmerProfileAvatar() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      period: const Duration(milliseconds: 1000),
      child: Container(
        width: 70,
        height: 70,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
        ),
      ),
    );
  }
}