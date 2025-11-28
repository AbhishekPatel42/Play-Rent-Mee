import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../controllers/myroom_list_controller.dart';
import '../Details_screens.dart';

class MyRoomListPage extends StatefulWidget {
  final hide;
  const MyRoomListPage({super.key, this.hide});

  @override
  State<MyRoomListPage> createState() => _MyRoomListPageState();
}

class _MyRoomListPageState extends State<MyRoomListPage> {
  final MyListController controller = Get.put(MyListController());
  final FirebaseAuth _auth = FirebaseAuth.instance;
  // ADD YE 2 FUNCTIONS (top of file, after imports)
  String _toString(dynamic value) {
    if (value is List) {
      return value.whereType<String>().join(', ');
    } else if (value is String) {
      return value;
    }
    return "Unknown";
  }

  List<String> _toStringList(dynamic value) {
    if (value is List) {
      return value.whereType<String>().toList();
    } else if (value is String && value.isNotEmpty) {
      return [value];
    }
    return [];
  }

  @override
  void initState() {
    super.initState();
    controller.fetchRooms();
  }

 /* void _showOptions(String roomId, bool isActive) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Icon(Icons.delete, color: Colors.red),
            title: Text("Delete Room"),
            onTap: () {
              Navigator.pop(ctx);
              _confirmDelete(roomId);
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(
              isActive ? Icons.visibility_off : Icons.visibility,
              color: isActive ? Colors.orange : Colors.green,
            ),
            title: Text(isActive ? "Disable Room" : "Enable Room"),
            onTap: () {
              Navigator.pop(ctx);
              controller.toggleRoomStatus(roomId, isActive);
            },
          ),
        ],
      ),
    );
  }*/

  void _showOptions(String roomId, bool isActive) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              /// HEADER ICON
              Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive ? Colors.orange.withOpacity(0.2) : Colors.green.withOpacity(0.2),
                ),
                child: Icon(
                  isActive ? Icons.visibility_off : Icons.visibility,
                  color: isActive ? Colors.orange : Colors.green,
                  size: 30,
                ),
              ),

              SizedBox(height: 16),

              /// TITLE
              Text(
                isActive ? "Disable Room?" : "Enable Room?",
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
              ),

              SizedBox(height: 8),

              /// SUBTEXT
              Text(
                "Do you want to ${isActive ? 'disable' : 'enable'} this room for users?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),

              SizedBox(height: 22),

              /// ACTION BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  /// CANCEL
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      child: Text("Cancel", style: TextStyle(fontSize: 15, color: Colors.grey[600])),
                    ),
                  ),

                  SizedBox(width: 10),

                  /// ENABLE / DISABLE BUTTON
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isActive ? Colors.orange : Colors.green,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: EdgeInsets.symmetric(vertical: 12),
                        elevation: 1,
                      ),
                      onPressed: () {
                        Get.back();
                        controller.toggleRoomStatus(roomId, isActive);
                      },
                      child: Text(
                        isActive ? "Disable" : "Enable",
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }


  void _confirmDelete(String roomId) {
    Get.dialog(
      AlertDialog(
        title: Text("Delete?"),
        content: Text("Sure want to delete this room?"),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text("Cancel")),
          TextButton(
            onPressed: () {
              Get.back();
              controller.deleteRoom(roomId);
            },
            child: Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("My Rooms", style: TextStyle(color: Colors.black, fontSize: 19)),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return SingleChildScrollView(
            child: Column(children: List.generate(3, (_) => _shimmerCard(height, width))),
          );
        }

        if (controller.roomsList.isEmpty) {
          return Center(child: Text("No rooms found"));
        }

        return ListView.builder(
          itemCount: controller.roomsList.length,
          itemBuilder: (context, index) {
            var room = controller.roomsList[index];
            List<String> images = List<String>.from(room['image_urls'] ?? []);
            if (images.isEmpty) images = ['assets/Images/placeholder.jpg'];

            bool isActive = room['isActive'] ?? true;
            String roomId = room['roomId'] ?? '';
            /*onTap: () {
                Get.to(() => DetailScreen(
                  hide: "hide",
                  price: int.tryParse(room['monthly_rent']?.toString() ?? '0') ?? 0,
                  title: room['address'] ?? "Room",
                  profileImage: images,
                  roomType: room['bedroom_type'] ?? "Unknown",
                  roomData: room,
                  roomImage: images,
                  latitude: double.tryParse(room['latitude'].toString()),
                  longitude: double.tryParse(room['longitude'].toString()),
                ));
              },*/

            return InkWell(
              onTap: () {
                final imageList = _toStringList(room["image_urls"]);
                final roomType = _toString(room['bedroom_type']);
                final price = int.tryParse(room['monthly_rent']?.toString() ?? '0') ?? 0;
                final title = room['address']?.toString() ?? "Room";
                // final lat = (double.tryParse['latitude'] as num?)?.toDouble();
                // final lng = (roomlatelong['longitude'] as num?)?.toDouble();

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
                      latitude: double.tryParse(room['latitude'].toString()),
                      longitude: double.tryParse(room['longitude'].toString()),
                    ),
                  ),
                );
              },
              child: Column(
                children: [
                  Stack(
                    children: [
                      CarouselSlider(
                        items: images.map((url) => ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CachedNetworkImage(
                            imageUrl: url,
                            fit: BoxFit.cover,
                            width: width,
                            height: height * 0.29,
                            placeholder: (_, __) => _shimmerImage(height, width),
                            errorWidget: (_, __, ___) => Image.asset('assets/Images/placeholder.jpg', fit: BoxFit.cover),
                          ),
                        )).toList(),
                        options: CarouselOptions(
                          height: height * 0.29,
                          viewportFraction: 1.0,
                          onPageChanged: (i, _) => controller.updateCarouselIndex(index, i),
                        ),
                      ),

                      // More Button
                      Positioned(
                        top: 8,
                        right: 8,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          child: IconButton(
                            icon: Icon(Icons.more_vert, color: Colors.black),
                            onPressed: () => _showOptions(roomId, isActive),
                          ),
                        ),
                      ),

                      // Disabled Badge
                      if (!isActive)
                        Positioned(
                          top: 8,
                          left: 8,
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: Colors.red.withOpacity(0.8), borderRadius: BorderRadius.circular(4)),
                            child: Text("BOOKED", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                          ),
                        ),

                      // Dots
                      Positioned(
                        bottom: 8,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: images.asMap().entries.map((e) {
                            return Obx(() => AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              width: controller.currentIndexList[index].value == e.key ? 17 : 7,
                              height: 7,
                              margin: EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: controller.currentIndexList[index].value == e.key ? Colors.blue : Colors.grey,
                              ),
                            ));
                          }).toList(),
                        ),
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("${room['bedroom_type']?.toString().toUpperCase() ?? 'ROOM'} - ${room['bathroom_count'] ?? '1'} BATH",
                            style: TextStyle(fontSize: 11)),
                        SizedBox(height: 4),
                        Text(room['address'] ?? "Unknown", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("PRICE", style: TextStyle(color: Colors.grey, fontSize: 11)),
                                Text("Rs. ${room['monthly_rent'] ?? '0'}", style: TextStyle(fontWeight: FontWeight.bold)),
                              ],
                            ),
                            if (!isActive)
                              Text("Disabled", style: TextStyle(color: Colors.red, fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Divider(),
                ],
              ),
            );
          },
        );
      }),
    );
  }

  Widget _shimmerCard(double h, double w) => Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Container(margin: EdgeInsets.all(12), height: h * 0.4, color: Colors.white),
  );

  Widget _shimmerImage(double h, double w) => Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Container(height: h * 0.29, width: w, color: Colors.white),
  );
}