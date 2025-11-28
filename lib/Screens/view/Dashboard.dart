
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../constanc/play_update_checker.dart';
import '../../controllers/dashboard_controller.dart';
import '../../utils/widgets/AppBar.dart';
import 'Details_screens.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();

    Get.lazyPut<DashboardController>(() => DashboardController(), fenix: true);
    final dashbordController = Get.find<DashboardController>();
    dashbordController.fetchRoomsAndLocations();

    // Wait for first frame, then check version
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (Get.context != null) {
        checkAppVersion(Get.context!);
      } else {
        // Fallback: use widget's context if Get.context null
        checkAppVersion(context);
      }
    });
  }

  // ADD THESE AT TOP
  List<String> _safeStringList(dynamic data) {
    if (data is List) return data.whereType<String>().toList();
    if (data is String && data.isNotEmpty) return [data];
    return [];
  }

  String _formatRoomType(dynamic type) {
    if (type is List) return type.whereType<String>().join(', ');
    if (type is String) return type;
    return "Unknown";
  }


  @override
  Widget build(BuildContext context) {
    final dashbordController = Get.find<DashboardController>();
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: RMhomeAppbar(
        title: 'Rent Mee',
        ledin: false,
      ),
      body: Obx(() {
        if (dashbordController.isLoading.value &&
            dashbordController.displayedRooms.isEmpty) {
          return ListView.builder(
            itemCount: 6,
            itemBuilder: (_, i) => _buildShimmerCard(height, width),
          );
        }

        if (dashbordController.displayedRooms.isEmpty) {
          return Center(child: Text(""));
        }

        return RefreshIndicator(
          onRefresh: dashbordController.refreshData,
          child: ListView.builder(
            // ← direct ListView (no extra Obx, no Column)
            controller: dashbordController.scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            // ← ye zaroori hai RefreshIndicator ke liye
            // itemCount: 6,/*dashbordController.displayedRooms.length + (hasMore ? 1 : 0),*/
            itemCount: dashbordController.displayedRooms.length +
                (dashbordController.displayedRooms.length <
                        dashbordController.roomsList.length
                    ? 1
                    : 0),
            itemBuilder: (context, index) {
              if (index == dashbordController.displayedRooms.length) {
                return Padding(
                  padding: EdgeInsets.all(20),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              final room = dashbordController.displayedRooms[index];
              final roomId = room["roomId"];
              final imageList = List<String>.from(room["image_urls"] ?? []);

              // Map displayed → master index
              final masterIndex = dashbordController.roomsList
                  .indexWhere((element) => element["roomId"] == roomId);

              final roomlatelong = dashbordController.roomLocations.firstWhere(
                (e) => e["roomId"] == roomId,
                orElse: () => {
                  "distance": null,
                  "latitude": null,
                  "longitude": null,
                  "address": room["address"]
                },
              );

              return InkWell(
                onTap: () {
                  final int price = int.tryParse(room['monthly_rent']?.toString() ?? '0') ?? 0;
                  final String title = room['address']?.toString() ?? "Room";
                  final List<String> imageList = _safeStringList(room['image_urls']);
                  final String roomType = _formatRoomType(room['bedroom_type']);
                  final double? lat = (roomlatelong['latitude'] as num?)?.toDouble();
                  final double? lng = (roomlatelong['longitude'] as num?)?.toDouble();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(
                        price: price,
                        title: title,
                        profileImage: imageList,
                        roomType: roomType,
                        roomData: room,
                        roomImage: imageList,
                        latitude: lat,
                        longitude: lng,
                      ),
                    ),
                  );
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
                                      child: CachedNetworkImage(
                                        imageUrl: imageUrl,
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        height: height * 0.29,
                                        placeholder: (context, url) =>
                                            _buildShimmerImage(height, width),
                                        errorWidget: (context, url, error) =>
                                            _buildShimmerImage(height, width),
                                      ),
                                    );
                                  }).toList()
                                : [
                                    _buildShimmerImage(height, width),
                                  ],
                            options: CarouselOptions(
                              autoPlay: false,
                              aspectRatio: 16 / 13,
                              viewportFraction: 1.0,
                              onPageChanged: (carouselIndex, reason) {
                                if (index <
                                    dashbordController
                                        .currentIndexList.length) {
                                  dashbordController.currentIndexList[index]
                                      .value = carouselIndex;
                                }
                              },
                            ),
                          ),
                        ),
                        Positioned(
                          top: height * 0.26,
                          left: 0,
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: imageList.asMap().entries.map((entry) {
                              return GestureDetector(
                                onTap: () {
                                  if (index <
                                      dashbordController
                                          .currentIndexList.length) {
                                    dashbordController.currentIndexList[index]
                                        .value = entry.key;
                                  }
                                },
                                child: Obx(() => AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 300),
                                      width: index <
                                                  dashbordController
                                                      .currentIndexList
                                                      .length &&
                                              dashbordController
                                                      .currentIndexList[index]
                                                      .value ==
                                                  entry.key
                                          ? 17
                                          : 7,
                                      height: 10.0,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 4.0),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: index <
                                                    dashbordController
                                                        .currentIndexList
                                                        .length &&
                                                dashbordController
                                                        .currentIndexList[index]
                                                        .value ==
                                                    entry.key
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
                          child: Obx(() => CircleAvatar(
                                backgroundColor: Colors.white60,
                                child: Container(
                                  child: IconButton(
                                    icon: Icon(
                                      index <
                                                  dashbordController
                                                      .isFavoriteList.length &&
                                              dashbordController
                                                  .isFavoriteList[index].value
                                          ? Icons.favorite
                                          : Icons.favorite_border_outlined,
                                      color: index <
                                                  dashbordController
                                                      .isFavoriteList.length &&
                                              dashbordController
                                                  .isFavoriteList[index].value
                                          ? Colors.red
                                          : Colors.black,
                                    ),
                                    onPressed: () {
                                      print(
                                          "Abhishek bhai, favorite button dabaya gaya!");
                                      // dashbordController.toggleFavorite(index);
                                      dashbordController.toggleFavorite(
                                          index); // ab index visible wala hai
                                    },
                                  ),
                                ),
                              )),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 10,
                          child: FutureBuilder<String?>(
                            future: dashbordController
                                .getUserProfileImage(room['userId']),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return _buildShimmerProfileAvatar();
                              }
                              return CircleAvatar(
                                radius: 35,
                                backgroundImage: snapshot.hasData &&
                                        snapshot.data != null
                                    ? CachedNetworkImageProvider(snapshot.data!)
                                    : const AssetImage(
                                        "assets/Images/no_profile_image.png"),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Text(
                          //   "${room['bedroom_type']?.toUpperCase() ?? 'ROOM'} - ${room['bathroom_count'] ?? '1'} BATHROOM",
                          //   style: const TextStyle(fontSize: 11),
                          // ),
                          Text("${room['bedroom_type']?.toString().toUpperCase() ?? 'ROOM'} - ${room['bathroom_count'] ?? '1'} BATH",
                              style: TextStyle(fontSize: 11)),
                          Text(
                            room['address'] ?? "Unknown Address",
                            style: const TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w500),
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
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "DISTANCE",
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Obx(() => Text(
                                        dashbordController.isLoading.value
                                            ? 'Loading...'
                                            : dashbordController
                                                        .isLocationAvailable
                                                        .value &&
                                                    roomlatelong['distance'] !=
                                                        null
                                                ? "${roomlatelong['distance'].toStringAsFixed(2)} km"
                                                : (dashbordController
                                                        .isLocationAvailable
                                                        .value
                                                    ? 'Unknown distance'
                                                    : 'Please enable location'),
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12),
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
          ),
          // )                    ]
        );
      }),
      // )
    );
  }

  // ),
  //   );
  // }

  Widget _buildShimmerCard(double height, double width) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        period: const Duration(milliseconds: 1000),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: height * 0.29,
              width: width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            SizedBox(height: height * 0.02),
            Container(
              height: 16,
              width: width * 0.6,
              color: Colors.white,
            ),
            SizedBox(height: height * 0.01),
            Container(
              height: 20,
              width: width * 0.8,
              color: Colors.white,
            ),
            SizedBox(height: height * 0.01),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 12,
                      width: 60,
                      color: Colors.white,
                    ),
                    SizedBox(height: height * 0.005),
                    Container(
                      height: 16,
                      width: 80,
                      color: Colors.white,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 12,
                      width: 60,
                      color: Colors.white,
                    ),
                    SizedBox(height: height * 0.005),
                    Container(
                      height: 16,
                      width: 80,
                      color: Colors.white,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: height * 0.01),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerImage(double height, double width) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      period: const Duration(milliseconds: 1000),
      child: Container(
        height: height * 0.29,
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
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
