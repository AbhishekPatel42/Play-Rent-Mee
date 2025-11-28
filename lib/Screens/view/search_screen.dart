// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:firebase_database/firebase_database.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:shimmer/shimmer.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:geocoding/geocoding.dart';
// import '../../utils/colors_screen.dart';
// import '../../utils/widgets/TextFormFiled_screen.dart';
// import '../../utils/widgets/text_screen.dart';
// import 'Details_screens.dart';
//
// class SearchPage extends StatefulWidget {
//   const SearchPage({super.key});
//
//   @override
//   State<SearchPage> createState() => _SearchPageState();
// }
//
// class _SearchPageState extends State<SearchPage> {
//   final TextEditingController _searchController = TextEditingController();
//   List<Map<String, dynamic>> _searchResults = [];
//   bool _isLoading = false;
//   List<String> _recentSearches = [];
//   List<RxInt> _currentIndexList = [];
//   List<RxBool> _isFavoriteList = [];
//
//   final DatabaseReference _database =
//   FirebaseDatabase.instance.ref().child('rooms');
//
//   bool _isFetchingLocation = false; // Loader ke liye
//   double? _userLat;
//   double? _userLon;
//   bool _isNearbySearch = false; // Flag nearby search ke liye
//
//   @override
//   void initState() {
//     super.initState();
//     _loadRecentSearches();
//   }
//
//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }
//
//   // Load recent searches from SharedPreferences
//   Future<void> _loadRecentSearches() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _recentSearches = prefs.getStringList('recent_searches') ?? [];
//     });
//   }
//
//   // Save recent search to SharedPreferences
//   Future<void> _saveRecentSearch(String query) async {
//     if (query.isEmpty) return;
//     final prefs = await SharedPreferences.getInstance();
//     if (!_recentSearches.contains(query)) {
//       _recentSearches.insert(0, query);
//       if (_recentSearches.length > 5) {
//         _recentSearches = _recentSearches.sublist(0, 5);
//       }
//       await prefs.setStringList('recent_searches', _recentSearches);
//       setState(() {});
//     }
//   }
//
//   // Remove a single recent search
//   Future<void> _removeRecentSearch(String search) async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _recentSearches.remove(search);
//       prefs.setStringList('recent_searches', _recentSearches);
//     });
//   }
//
//   // Clear all recent searches
//   Future<void> _clearRecentSearches() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('recent_searches');
//     setState(() {
//       _recentSearches.clear();
//     });
//   }
//
//   // Toggle favorite status
//   void _toggleFavorite(int index) {
//     if (index < _isFavoriteList.length) {
//       _isFavoriteList[index].value = !_isFavoriteList[index].value;
//     }
//   }
//
//   Future<bool> _checkLocationPermission() async {
//     bool locationService = await Geolocator.isLocationServiceEnabled();
//     if (!locationService) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Location services band hain, on karo!')),
//       );
//       return false;
//     }
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Location permission deny kar di!')),
//         );
//         return false;
//       }
//     }
//     if (permission == LocationPermission.deniedForever) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Location permission forever deny hai, settings se on kar!')),
//       );
//       return false;
//     }
//     return true;
//   }
//
//   // Search rooms in Realtime Database based on address or nearby location
//   Future<void> _searchProperties(String query) async {
//     if (query.isEmpty) {
//       print("Error: Search query is empty");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please enter a search query')),
//       );
//       return;
//     }
//
//     setState(() {
//       _isLoading = true;
//       _searchResults.clear();
//       _currentIndexList.clear();
//       _isFavoriteList.clear();
//     });
//
//     try {
//       print("Starting search for query: $query");
//       DataSnapshot snapshot = await _database.get();
//
//       print("Realtime Database rooms fetched: ${snapshot.children.length}");
//       if (!snapshot.exists || snapshot.value == null) {
//         print("Error: No rooms found in 'rooms' node");
//         setState(() {
//           _isLoading = false;
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('No rooms found in database')),
//         );
//         return;
//       }
//
//       List<Map<String, dynamic>> results = [];
//       Map<dynamic, dynamic>? rooms = snapshot.value as Map<dynamic, dynamic>?;
//       if (rooms != null) {
//         rooms.forEach((key, value) {
//           Map<String, dynamic> roomData =
//           Map<String, dynamic>.from(value as Map);
//           roomData['roomId'] = key;
//           print("Room data: $roomData");
//
//           if (!roomData.containsKey('address')) {
//             print("Error: 'address' field missing in room ID: $key");
//             return;
//           }
//
//           if (roomData.containsKey('latitude') && roomData.containsKey('longitude')) {
//             double roomLat = double.tryParse(roomData['latitude'].toString()) ?? 0.0;
//             double roomLon = double.tryParse(roomData['longitude'].toString()) ?? 0.0;
//
//             if (_isNearbySearch && _userLat != null && _userLon != null) {
//               // Distance calculate kar (meters mein)
//               double distance = Geolocator.distanceBetween(
//                 _userLat!, _userLon!, roomLat, roomLon,
//               );
//               roomData['distance'] = distance; // Room data mein add kar
//               results.add(roomData); // Sab add kar, filter nahi string se
//             } else {
//               // Normal search: address ya bedroom_type match
//               String address = roomData['address']?.toLowerCase() ?? '';
//               String bedroomType = roomData['bedroom_type']?.toLowerCase() ?? '';
//               if (address.contains(query.toLowerCase()) ||
//                   bedroomType.contains(query.toLowerCase())) {
//                 roomData['distance'] = 0.0; // Default distance
//                 results.add(roomData);
//               }
//             }
//           }
//         });
//       }
//
//       if (_isNearbySearch) {
//         // Sort by distance (kam se zyada)
//         results.sort((a, b) => (a['distance'] as double).compareTo(b['distance'] as double));
//         _isNearbySearch = false; // Flag off kar next search ke liye
//       }
//
//       print("Search results found: ${results.length}");
//       setState(() {
//         _searchResults = results;
//         _currentIndexList = List.generate(results.length, (_) => 0.obs);
//         _isFavoriteList = List.generate(results.length, (_) => false.obs);
//         _isLoading = false;
//       });
//
//       // Save to recent searches
//       await _saveRecentSearch(query);
//
//       if (results.isEmpty) {
//         print("Error: No matching rooms found for query: $query");
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('No rooms found for "$query"')),
//         );
//       }
//     } catch (e) {
//       print("Error during search: $e");
//       setState(() {
//         _isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error searching rooms: $e')),
//       );
//     }
//   }
//
//   // Fetch user profile image
//   Future<String?> _getUserProfileImage(String? userId) async {
//     if (userId == null) return null;
//     try {
//       DataSnapshot snapshot = await FirebaseDatabase.instance
//           .ref()
//           .child('users')
//           .child(userId)
//           .child('profileImage')
//           .get();
//       return snapshot.exists ? snapshot.value as String? : null;
//     } catch (e) {
//       print("Error fetching user profile image: $e");
//       return null;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: const SystemUiOverlayStyle(
//         statusBarColor: Colors.white,
//         statusBarIconBrightness: Brightness.dark,
//         systemNavigationBarIconBrightness: Brightness.dark,
//         systemNavigationBarColor: Colors.white,
//       ),
//       child: Scaffold(
//         body: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 15.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 50),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: RMSearchBar(
//                         hint: 'Search a room',
//                         controller: _searchController,
//                         onSubmitted: (value) => _searchProperties(value),
//                       ),
//                     ),
//                     SizedBox(width: width * 0.03),
//                     InkWell(
//                       onTap: () => Navigator.pop(context),
//                       child: RMText(
//                         "Cancel",
//                         color: ColorsClass.primaryColor,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: height * 0.02),
//               Align(
//                 alignment: Alignment.topRight,
//                 child: _isFetchingLocation
//                     ? const CircularProgressIndicator(
//                   color: ColorsClass.primaryColor,
//                 )
//                     : GestureDetector(
//                   onTap: () async {
//                     bool hasPermission = await _checkLocationPermission();
//                     if (!hasPermission) return;
//                     setState(() {
//                       _isFetchingLocation = true;
//                       _isNearbySearch = true;
//                     });
//                     try {
//                       Position position = await Geolocator.getCurrentPosition(
//                         desiredAccuracy: LocationAccuracy.high,
//                       );
//                       _userLat = position.latitude;
//                       _userLon = position.longitude;
//
//                       // Puri location fetch kar
//                       List<Placemark> placemarks = await placemarkFromCoordinates(_userLat!, _userLon!);
//                       String address = 'Nearby Location';
//                       if (placemarks.isNotEmpty) {
//                         Placemark placemark = placemarks.first;
//                         String streetNumber = placemark.street ?? '';
//                         String locality = placemark.locality ?? '';
//                         String city = placemark.administrativeArea ?? '';
//                         String pincode = placemark.postalCode ?? '';
//                         String colonyName = placemark.subLocality ?? '';
//                         String country = placemark.country ?? '';
//                         // Address ko format kar
//                         address = [
//                           streetNumber,
//                           colonyName,
//                           locality,
//                           city,
//                           pincode,
//                           country
//                         ].where((e) => e.isNotEmpty).join(', ');
//                       }
//
//                       _searchController.text = address;
//                       await _searchProperties(address);
//                     } catch (e) {
//                       print("Location fetch error: $e");
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text('Location fetch mein error: $e')),
//                       );
//                     } finally {
//                       setState(() {
//                         _isFetchingLocation = false;
//                       });
//                     }
//                   },
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(Icons.near_me, color: ColorsClass.primaryColor),
//                       const Text("Search near by"),
//                     ],
//                   ),
//                 ),
//               ),
//               if (_recentSearches.isNotEmpty &&
//                   _searchResults.isEmpty &&
//                   !_isLoading)
//                 Padding(
//                   padding: const EdgeInsets.only(top: 15.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           RMText("Recent searches"),
//                           IconButton(
//                             icon: Icon(Icons.delete,
//                                 color: ColorsClass.primaryColor),
//                             onPressed: _clearRecentSearches,
//                           ),
//                         ],
//                       ),
//                       Wrap(
//                         spacing: 8.0,
//                         children: _recentSearches.map((search) {
//                           return GestureDetector(
//                             onTap: () {
//                               print("Tapped recent search: $search");
//                               _searchController.text = search;
//                               _searchProperties(search);
//                             },
//                             child: Chip(
//                               label: Text(search),
//                               onDeleted: () {
//                                 _removeRecentSearch(search);
//                               },
//                               deleteIcon: const Icon(Icons.close, size: 18),
//                               backgroundColor: Colors.grey.shade200,
//                             ),
//                           );
//                         }).toList(),
//                       ),
//                     ],
//                   ),
//                 ),
//               SizedBox(height: height * 0.005),
//               Expanded(
//                 child: _isLoading
//                     ? SingleChildScrollView(
//                   child: Column(
//                     children: List.generate(
//                       3,
//                           (index) => _buildShimmerCard(height, width),
//                     ),
//                   ),
//                 )
//                     : _searchResults.isEmpty
//                     ? const Center(child: Text("No rooms available!"))
//                     : ListView.builder(
//                   itemCount: _searchResults.length,
//                   shrinkWrap: true,
//                   physics: const ClampingScrollPhysics(),
//                   itemBuilder: (context, index) {
//                     var room = _searchResults[index];
//                     String roomId = room['roomId'] ?? '';
//                     List<String> imageList =
//                     List<String>.from(room['image_urls'] ?? []);
//
//                     return InkWell(
//                       onTap: () {
//                         print("Tapped: ${room['address']}");
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => DetailScreen(
//                               price: int.tryParse(room['monthly_rent']
//                                   ?.toString() ??
//                                   '0') ??
//                                   0,
//                               title: room['address'] ?? "Room",
//                               profileImage: imageList,
//                               roomType:
//                               room['bedroom_type'] ?? "Unknown",
//                               roomData: room,
//                               roomImage: imageList,
//                               latitude: double.tryParse(room['latitude']
//                                   ?.toString() ??
//                                   '0.0') ??
//                                   0.0,
//                               longitude: double.tryParse(
//                                   room['longitude']?.toString() ??
//                                       '0.0') ??
//                                   0.0,
//                             ),
//                           ),
//                         );
//                       },
//                       child: Column(
//                         children: [
//                           Stack(
//                             children: [
//                               SizedBox(
//                                 height: height * 0.29,
//                                 width: width,
//                                 child: CarouselSlider(
//                                   items: imageList.isNotEmpty
//                                       ? imageList.map((imageUrl) {
//                                     return ClipRRect(
//                                       borderRadius:
//                                       BorderRadius.circular(
//                                           5),
//                                       child: CachedNetworkImage(
//                                         imageUrl: imageUrl,
//                                         fit: BoxFit.cover,
//                                         width: double.infinity,
//                                         height: height * 0.29,
//                                         placeholder: (context,
//                                             url) =>
//                                             _buildShimmerImage(
//                                                 height, width),
//                                         errorWidget: (context,
//                                             url, error) =>
//                                             _buildShimmerImage(
//                                                 height, width),
//                                       ),
//                                     );
//                                   }).toList()
//                                       : [
//                                     _buildShimmerImage(
//                                         height, width),
//                                   ],
//                                   options: CarouselOptions(
//                                     autoPlay: false,
//                                     aspectRatio: 16 / 13,
//                                     viewportFraction: 1.0,
//                                     onPageChanged:
//                                         (carouselIndex, reason) {
//                                       if (index <
//                                           _currentIndexList.length) {
//                                         _currentIndexList[index]
//                                             .value = carouselIndex;
//                                       }
//                                     },
//                                   ),
//                                 ),
//                               ),
//                               Positioned(
//                                 top: height * 0.26,
//                                 left: 0,
//                                 right: 0,
//                                 child: Row(
//                                   mainAxisAlignment:
//                                   MainAxisAlignment.center,
//                                   children: imageList
//                                       .asMap()
//                                       .entries
//                                       .map((entry) {
//                                     return GestureDetector(
//                                       onTap: () {
//                                         if (index <
//                                             _currentIndexList
//                                                 .length) {
//                                           _currentIndexList[index]
//                                               .value = entry.key;
//                                         }
//                                       },
//                                       child: Obx(() =>
//                                           AnimatedContainer(
//                                             duration: const Duration(
//                                                 milliseconds: 300),
//                                             width: index <
//                                                 _currentIndexList
//                                                     .length &&
//                                                 _currentIndexList[
//                                                 index]
//                                                     .value ==
//                                                     entry.key
//                                                 ? 17
//                                                 : 7,
//                                             height: 10.0,
//                                             margin: const EdgeInsets
//                                                 .symmetric(
//                                                 horizontal: 4.0),
//                                             decoration: BoxDecoration(
//                                               shape: BoxShape.circle,
//                                               color: index <
//                                                   _currentIndexList
//                                                       .length &&
//                                                   _currentIndexList[
//                                                   index]
//                                                       .value ==
//                                                       entry.key
//                                                   ? Colors.blue
//                                                   : Colors.grey,
//                                             ),
//                                           )),
//                                     );
//                                   }).toList(),
//                                 ),
//                               ),
//                               Positioned(
//                                 top: 10,
//                                 right: 10,
//                                 child: Obx(() => CircleAvatar(
//                                   backgroundColor: Colors.white60,
//                                   child: Container(
//                                     // decoration: BoxDecoration(
//                                     //   color: Colors.white,
//                                     //   borderRadius:
//                                     //   BorderRadius.circular(4),
//                                     // ),
//                                     child: IconButton(
//                                       icon: Icon(
//                                         index <
//                                             _isFavoriteList
//                                                 .length &&
//                                             _isFavoriteList[
//                                             index].value
//                                             ? Icons.favorite
//                                             : Icons
//                                             .favorite_border_outlined,
//                                         color: index <
//                                             _isFavoriteList
//                                                 .length &&
//                                             _isFavoriteList[
//                                             index]
//                                                 .value
//                                             ? Colors.red
//                                             : Colors.black,
//                                       ),
//                                       onPressed: () {
//                                         print(
//                                             "Favorite button dabaya gaya!");
//                                         _toggleFavorite(index);
//                                       },
//                                     ),
//                                   ),
//                                 )),
//                               ),
//                               Positioned(
//                                 bottom: 0,
//                                 right: 10,
//                                 child: FutureBuilder<String?>(
//                                   future: _getUserProfileImage(
//                                       room['userId']?.toString()),
//                                   builder: (context, snapshot) {
//                                     if (snapshot.connectionState ==
//                                         ConnectionState.waiting) {
//                                       return _buildShimmerProfileAvatar();
//                                     }
//                                     return CircleAvatar(
//                                       radius: 35,
//                                       backgroundImage: snapshot
//                                           .hasData &&
//                                           snapshot.data != null
//                                           ? CachedNetworkImageProvider(
//                                           snapshot.data!)
//                                           : const AssetImage(
//                                           "assets/Images/no_profile_image.png"),
//                                     );
//                                   },
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 12, vertical: 8),
//                             child: Column(
//                               mainAxisAlignment:
//                               MainAxisAlignment.start,
//                               crossAxisAlignment:
//                               CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   "${room['bedroom_type']?.toUpperCase() ?? 'ROOM'} - ${room['bathroom_count'] ?? '1'} BATHROOM",
//                                   style:
//                                   const TextStyle(fontSize: 11),
//                                 ),
//                                 Text(
//                                   room['address'] ??
//                                       "Unknown Address",
//                                   style: const TextStyle(
//                                       fontSize: 17,
//                                       fontWeight: FontWeight.w500),
//                                 ),
//                                 Row(
//                                   mainAxisAlignment:
//                                   MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Column(
//                                       crossAxisAlignment:
//                                       CrossAxisAlignment.start,
//                                       children: [
//                                         const Text(
//                                           "PRICE",
//                                           style: TextStyle(
//                                             color: Colors.grey,
//                                             fontSize: 11,
//                                             fontWeight:
//                                             FontWeight.w600,
//                                           ),
//                                         ),
//                                         Text(
//                                           "Rs.${room['monthly_rent'] ?? '0'}",
//                                           style: const TextStyle(
//                                               fontWeight:
//                                               FontWeight.w600),
//                                         ),
//                                       ],
//                                     ),
//                                     Column(
//                                       crossAxisAlignment:
//                                       CrossAxisAlignment.start,
//                                       children: [
//                                         const Text(
//                                           "DISTANCE",
//                                           style: TextStyle(
//                                             fontSize: 11,
//                                             color: Colors.grey,
//                                             fontWeight:
//                                             FontWeight.w600,
//                                           ),
//                                         ),
//                                         Text(
//                                           room.containsKey('distance')
//                                               ? "${(room['distance'] / 1000).toStringAsFixed(1)} km"
//                                               : "Location not available",
//                                           style: const TextStyle(
//                                               fontWeight:
//                                               FontWeight.w600,
//                                               fontSize: 12),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(height: height * 0.01),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildShimmerCard(double height, double width) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       child: Shimmer.fromColors(
//         baseColor: Colors.grey[300]!,
//         highlightColor: Colors.grey[100]!,
//         period: const Duration(milliseconds: 1000),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               height: height * 0.29,
//               width: width,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(5),
//               ),
//             ),
//             SizedBox(height: height * 0.02),
//             Container(
//               height: 16,
//               width: width * 0.6,
//               color: Colors.white,
//             ),
//             SizedBox(height: height * 0.01),
//             Container(
//               height: 20,
//               width: width * 0.8,
//               color: Colors.white,
//             ),
//             SizedBox(height: height * 0.01),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                       height: 12,
//                       width: 60,
//                       color: Colors.white,
//                     ),
//                     SizedBox(height: height * 0.005),
//                     Container(
//                       height: 16,
//                       width: 80,
//                       color: Colors.white,
//                     ),
//                   ],
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                       height: 12,
//                       width: 60,
//                       color: Colors.white,
//                     ),
//                     SizedBox(height: height * 0.005),
//                     Container(
//                       height: 16,
//                       width: 80,
//                       color: Colors.white,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: height * 0.01),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildShimmerImage(double height, double width) {
//     return Shimmer.fromColors(
//       baseColor: Colors.grey[300]!,
//       highlightColor: Colors.grey[100]!,
//       period: const Duration(milliseconds: 1000),
//       child: Container(
//         height: height * 0.29,
//         width: width,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(5),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildShimmerProfileAvatar() {
//     return Shimmer.fromColors(
//       baseColor: Colors.grey[300]!,
//       highlightColor: Colors.grey[100]!,
//       period: const Duration(milliseconds: 1000),
//       child: Container(
//         width: 70,
//         height: 70,
//         decoration: const BoxDecoration(
//           shape: BoxShape.circle,
//           color: Colors.white,
//         ),
//       ),
//     );
//   }
// }
//
// class RMSearchBar extends StatelessWidget {
//   final String hint;
//   final TextEditingController? controller;
//   final Function(String)? onSubmitted;
//
//   const RMSearchBar({
//     super.key,
//     required this.hint,
//     this.controller,
//     this.onSubmitted,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       controller: controller,
//       onFieldSubmitted: onSubmitted,
//       decoration: InputDecoration(
//         contentPadding: const EdgeInsets.all(10),
//         hintText: hint,
//         hintStyle: TextStyle(
//           fontWeight: FontWeight.normal,
//           color: ColorsClass.gray,
//         ),
//         prefixIcon: Icon(
//           Icons.search,
//           color: ColorsClass.gray,
//         ),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(5),
//         ),
//         enabledBorder: const OutlineInputBorder(
//           borderSide: BorderSide(color: ColorsClass.gray),
//         ),
//         focusedBorder: const OutlineInputBorder(
//           borderSide: BorderSide(color: ColorsClass.gray),
//         ),
//         errorBorder: const OutlineInputBorder(
//           borderSide: BorderSide(color: ColorsClass.gray),
//         ),
//         focusedErrorBorder: const OutlineInputBorder(
//           borderSide: BorderSide(color: ColorsClass.gray),
//         ),
//       ),
//     );
//   }
// }
//

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';

import '../../utils/colors_screen.dart';
import '../../utils/widgets/TextFormFiled_screen.dart';
import '../../utils/widgets/text_screen.dart';
import 'Details_screens.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  bool _isLoading = false;
  List<String> _recentSearches = [];
  List<RxInt> _currentIndexList = [];
  List<RxBool> _isFavoriteList = [];

  final DatabaseReference _database = FirebaseDatabase.instance.ref().child('rooms');

  // Smart Location Search Variables
  Timer? _debounce;
  List<dynamic> _placeSuggestions = [];
  bool _showSuggestions = false;
  bool _isFetchingLocation = false;

  @override
  void initState() {
    super.initState();
    _loadRecentSearches();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  // ==================== RECENT SEARCHES ====================
  Future<void> _loadRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _recentSearches = prefs.getStringList('recent_searches') ?? [];
    });
  }

  Future<void> _saveRecentSearch(String query) async {
    if (query.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    if (!_recentSearches.contains(query)) {
      _recentSearches.insert(0, query);
      if (_recentSearches.length > 5) _recentSearches.removeLast();
      await prefs.setStringList('recent_searches', _recentSearches);
      setState(() {});
    }
  }

  Future<void> _removeRecentSearch(String search) async {
    final prefs = await SharedPreferences.getInstance();
    _recentSearches.remove(search);
    await prefs.setStringList('recent_searches', _recentSearches);
    setState(() {});
  }

  Future<void> _clearRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('recent_searches');
    setState(() => _recentSearches.clear());
  }

  void _toggleFavorite(int index) {
    if (index < _isFavoriteList.length) {
      _isFavoriteList[index].value = !_isFavoriteList[index].value;
    }
  }

  // ==================== SMART LOCATION SEARCH (Tumhara API) ====================
  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () {
      if (query.trim().length >= 2) {
        _searchPlacesSuggestions(query.trim());
      } else {
        setState(() {
          _placeSuggestions.clear();
          _showSuggestions = false;
        });
      }
    });
  }

  Future<void> _searchPlacesSuggestions(String query) async {
    setState(() => _showSuggestions = true);

    // 1. PHOTON API (Fastest)
    final photonUrl = "https://photon.komoot.io/api/?q=$query+Indore&limit=15&lang=en";
    try {
      final response = await http.get(Uri.parse(photonUrl), headers: {
        'User-Agent': 'IndoreRentApp/1.0'
      }).timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final features = data['features'] as List;

        List<Map<String, dynamic>> places = [];
        for (var f in features) {
          final props = f['properties'];
          final geom = f['geometry']['coordinates'];
          final name = props['name'] ?? props['street'] ?? 'Unknown Area';
          final city = (props['city'] ?? props['county'] ?? '').toString().toLowerCase();

          if (city.contains('indore') || name.toLowerCase().contains('indore')) {
            places.add({
              'display_name': name,
              'lat': geom[1].toString(),
              'lon': geom[0].toString(),
            });
          }
        }

        final seen = <String>{};
        places = places.where((p) => seen.add(p['display_name']!.toLowerCase())).toList();

        setState(() {
          _placeSuggestions = places.take(10).toList();
        });
        return;
      }
    } catch (e) {
      print("Photon error: $e");
    }

    // 2. FALLBACK: Nominatim
    final nominatimUrl = "https://nominatim.openstreetmap.org/search?"
        "q=${Uri.encodeComponent(query)}+Indore+Madhya+Pradesh&format=json&limit=10&countrycodes=in";

    try {
      final response = await http.get(Uri.parse(nominatimUrl), headers: {
        'User-Agent': 'IndoreRentApp/1.0'
      });

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        final places = data.map((item) {
          return {
            'display_name': item['display_name'].split(',').first.trim(),
            'lat': item['lat'],
            'lon': item['lon'],
          };
        }).toList();

        setState(() {
          _placeSuggestions = places.take(10).toList();
        });
      }
    } catch (e) {
      setState(() {
        _placeSuggestions = [];
        _showSuggestions = false;
      });
    }
  }

  // ==================== SEARCH ROOMS IN 3KM RADIUS ====================
  /*Future<void> _searchByLatLng(double lat, double lng, String areaName) async {
    setState(() {
      _isLoading = true;
      _searchResults.clear();
      _currentIndexList.clear();
      _isFavoriteList.clear();
      _showSuggestions = false;
      _searchController.text = areaName;
    });

    try {
      DataSnapshot snapshot = await _database.get();
      if (!snapshot.exists || snapshot.value == null) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No rooms in database')),
        );
        return;
      }

      List<Map<String, dynamic>> results = [];
      Map<dynamic, dynamic> rooms = snapshot.value as Map<dynamic, dynamic>;

      rooms.forEach((key, value) {
        Map<String, dynamic> roomData = Map<String, dynamic>.from(value as Map);
        roomData['roomId'] = key;

        if (roomData.containsKey('latitude') && roomData.containsKey('longitude')) {
          double roomLat = double.tryParse(roomData['latitude'].toString()) ?? 0.0;
          double roomLon = double.tryParse(roomData['longitude'].toString()) ?? 0.0;

          double distance = Geolocator.distanceBetween(lat, lng, roomLat, roomLon);

          if (distance <= 3000) { // 3 KM
            roomData['distance'] = distance;
            results.add(roomData);
          }
        }
      });

      results.sort((a, b) => (a['distance'] as double).compareTo(b['distance'] as double));

      setState(() {
        _searchResults = results;
        _currentIndexList = List.generate(results.length, (_) => 0.obs);
        _isFavoriteList = List.generate(results.length, (_) => false.obs);
        _isLoading = false;
      });

      await _saveRecentSearch(areaName);

      if (results.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No rooms found near $areaName')),
        );
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }*/

  Future<void> _searchByLatLng(double lat, double lng, String areaName) async {
    setState(() {
      _isLoading = true;
      _searchResults.clear();
      _currentIndexList.clear();
      _isFavoriteList.clear();
      _showSuggestions = false;
      _searchController.text = areaName;
    });

    try {
      // Ye line change karo — yahi sabse badi problem hai!
      DataSnapshot snapshot = await _database.once().then((event) => event.snapshot);

      print("Snapshot exists: ${snapshot.exists}");
      print("Snapshot value: ${snapshot.value}");

      if (snapshot.value == null) {
        print("No data in rooms node!");
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No rooms available right now')),
        );
        return;
      }

      List<Map<String, dynamic>> results = [];

      // Ye part bilkul sahi hai — bas snapshot.value ko Map banane ka tarika badlo
      Map<dynamic, dynamic> roomsMap = snapshot.value as Map<dynamic, dynamic>;

      roomsMap.forEach((key, value) {
        if (value is Map) {
          Map<String, dynamic> roomData = Map<String, dynamic>.from(value);
          roomData['roomId'] = key.toString();

          // Latitude aur Longitude check karo
          if (roomData['latitude'] != null && roomData['longitude'] != null) {
            double roomLat = double.tryParse(roomData['latitude'].toString()) ?? 0.0;
            double roomLon = double.tryParse(roomData['longitude'].toString()) ?? 0.0;

            if (roomLat == 0.0 || roomLon == 0.0) {
              print("Invalid lat/lng for room: $key");
              return;
            }

            double distance = Geolocator.distanceBetween(lat, lng, roomLat, roomLon);

            if (distance <= 5000) { // 3 KM
              roomData['distance'] = distance;
              results.add(roomData);
              print("Room added: ${roomData['address']} - ${distance / 1000} km");
            }
          }
        }
      });

      // Sort by distance
      results.sort((a, b) => (a['distance'] as double).compareTo(b['distance'] as double));

      setState(() {
        _searchResults = results;
        _currentIndexList = List.generate(results.length, (_) => 0.obs);
        _isFavoriteList = List.generate(results.length, (_) => false.obs);
        _isLoading = false;
      });

      await _saveRecentSearch(areaName);

      if (results.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Koi room nahi mila $areaName ke 3km me')),
        );
      } else {
        print("${results.length} rooms found near $areaName");
      }
    } catch (e, stackTrace) {
      print("Error in search: $e");
      print(stackTrace);
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // ==================== NEARBY SEARCH ====================
  Future<void> _searchNearby() async {
    bool hasPermission = await _checkLocationPermission();
    if (!hasPermission) return;

    setState(() => _isFetchingLocation = true);

    try {
      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);
      String areaName = "Near You";
      if (placemarks.isNotEmpty) {
        areaName = placemarks.first.subLocality ?? placemarks.first.locality ?? "Nearby";
      }

      await _searchByLatLng(position.latitude, position.longitude, areaName);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Location error: $e')));
    } finally {
      setState(() => _isFetchingLocation = false);
    }
  }

  Future<bool> _checkLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Location service off hai')));
      return false;
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return false;
    }
    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Permission denied forever')));
      return false;
    }
    return true;
  }

  Future<String?> _getUserProfileImage(String? userId) async {
    if (userId == null) return null;
    try {
      DataSnapshot snapshot = await FirebaseDatabase.instance
          .ref()
          .child('users')
          .child(userId)
          .child('profileImage')
          .get();
      return snapshot.exists ? snapshot.value as String? : null;
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Row(
                  children: [
                    Expanded(
                      child: Stack(
                        children: [
                          RMSearchBar(
                            hint: 'Search area, colony, scheme...',
                            controller: _searchController,
                            onSubmitted: (value) async {
                              if (_placeSuggestions.isNotEmpty) {
                                final p = _placeSuggestions.first;
                                await _searchByLatLng(double.parse(p['lat']), double.parse(p['lon']), p['display_name']);
                              }
                            },
                          ),
                          TextField(
                            controller: _searchController,
                            onChanged: _onSearchChanged,
                            decoration: const InputDecoration(border: InputBorder.none),
                            style: const TextStyle(color: Colors.transparent),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: RMText("Cancel", color: ColorsClass.primaryColor),
                    ),
                  ],
                ),
              ),

              // Location Suggestions Dropdown
              if (_showSuggestions && _placeSuggestions.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                  ),
                  child: ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: _placeSuggestions.length,
                    itemBuilder: (ctx, i) {
                      final place = _placeSuggestions[i];
                      return ListTile(
                        leading: Icon(Icons.location_on, color: ColorsClass.primaryColor),
                        title: Text(place['display_name'], style: const TextStyle(fontWeight: FontWeight.w500)),
                        subtitle: const Text("Indore, Madhya Pradesh"),
                        onTap: () {
                          _searchByLatLng(
                            double.parse(place['lat']),
                            double.parse(place['lon']),
                            place['display_name'],
                          );
                        },
                      );
                    },
                  ),
                ),

              // Nearby Button
              Align(
                alignment: Alignment.topRight,
                child: _isFetchingLocation
                    ? const CircularProgressIndicator(color: ColorsClass.primaryColor)
                    : TextButton.icon(
                  onPressed: _searchNearby,
                  icon: const Icon(Icons.near_me, color: ColorsClass.primaryColor),
                  label: const Text("Search nearby", style: TextStyle(color: ColorsClass.primaryColor)),
                ),
              ),

              // Recent Searches
              if (_recentSearches.isNotEmpty && _searchResults.isEmpty && !_isLoading)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RMText("Recent searches"),
                          IconButton(
                            icon: Icon(Icons.clear_all, color: ColorsClass.primaryColor),
                            onPressed: _clearRecentSearches,
                          ),
                        ],
                      ),
                      Wrap(
                        spacing: 8,
                        children: _recentSearches.map((search) {
                          return Chip(
                            label: Text(search),
                            onDeleted: () => _removeRecentSearch(search),
                            deleteIcon: const Icon(Icons.close, size: 18),
                            backgroundColor: Colors.grey.shade200,
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 10),

              // Results
              Expanded(
                child: _isLoading
                    ? ListView.builder(
                  itemCount: 4,
                  itemBuilder: (_, i) => _buildShimmerCard(height, width),
                )
                    : _searchResults.isEmpty
                    ? Center(child: Text("Search any area to see rooms", style: TextStyle(color: Colors.grey[600], fontSize: 16)))
                    : ListView.builder(
                  itemCount: _searchResults.length,
                  itemBuilder: (context, index) {
                    var room = _searchResults[index];
                    String roomId = room['roomId'] ?? '';
                    List<String> imageList = List<String>.from(room['image_urls'] ?? []);

                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(
                              price: int.tryParse(room['monthly_rent']?.toString() ?? '0') ?? 0,
                              title: room['address'] ?? "Room",
                              profileImage: imageList,
                              roomType: room['bedroom_type'] ?? "Unknown",
                              roomData: room,
                              roomImage: imageList,
                              latitude: double.tryParse(room['latitude']?.toString() ?? '0.0') ?? 0.0,
                              longitude: double.tryParse(room['longitude']?.toString() ?? '0.0') ?? 0.0,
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
                                      ? imageList.map((url) {
                                    return ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: CachedNetworkImage(
                                        imageUrl: url,
                                        fit: BoxFit.cover,
                                        placeholder: (_, __) => _buildShimmerImage(height, width),
                                        errorWidget: (_, __, ___) => _buildShimmerImage(height, width),
                                      ),
                                    );
                                  }).toList()
                                      : [_buildShimmerImage(height, width)],
                                  options: CarouselOptions(
                                    autoPlay: false,
                                    viewportFraction: 1.0,
                                    aspectRatio: 16 / 13,
                                    onPageChanged: (i, _) {
                                      if (index < _currentIndexList.length) {
                                        _currentIndexList[index].value = i;
                                      }
                                    },
                                  ),
                                ),
                              ),

                              // Image Dots
                              Positioned(
                                bottom: 10,
                                left: 0,
                                right: 0,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: imageList.asMap().entries.map((e) {
                                    return Obx(() => AnimatedContainer(
                                      duration: const Duration(milliseconds: 300),
                                      width: _currentIndexList[index].value == e.key ? 17 : 7,
                                      height: 7,
                                      margin: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _currentIndexList[index].value == e.key ? ColorsClass.primaryColor : Colors.grey,
                                      ),
                                    ));
                                  }).toList(),
                                ),
                              ),

                              // Favorite Button
                              Positioned(
                                top: 10,
                                right: 10,
                                child: Obx(() => CircleAvatar(
                                  backgroundColor: Colors.white70,
                                  child: IconButton(
                                    icon: Icon(
                                      _isFavoriteList[index].value ? Icons.favorite : Icons.favorite_border,
                                      color: _isFavoriteList[index].value ? Colors.red : Colors.black,
                                    ),
                                    onPressed: () => _toggleFavorite(index),
                                  ),
                                )),
                              ),

                              // Owner Profile
                              Positioned(
                                bottom: 10,
                                right: 10,
                                child: FutureBuilder<String?>(
                                  future: _getUserProfileImage(room['userId']?.toString()),
                                  builder: (context, snapshot) {
                                    return CircleAvatar(
                                      radius: 28,
                                      backgroundImage: snapshot.hasData && snapshot.data != null
                                          ? CachedNetworkImageProvider(snapshot.data!)
                                          : const AssetImage("assets/Images/no_profile_image.png") as ImageProvider,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),

                          // Details
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${room['bedroom_type']?.toUpperCase() ?? 'ROOM'} • ${room['bathroom_count'] ?? '1'} Bath",
                                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  room['address'] ?? "Unknown Address",
                                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text("RENT", style: TextStyle(fontSize: 11, color: Colors.grey)),
                                        Text(
                                          "₹${room['monthly_rent'] ?? '0'}",
                                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text("DISTANCE", style: TextStyle(fontSize: 11, color: Colors.grey)),
                                        Text(
                                          room['distance'] != null
                                              ? "${(room['distance'] / 1000).toStringAsFixed(1)} km"
                                              : "N/A",
                                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Divider(height: 20),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Shimmer Widgets
  Widget _buildShimmerCard(double h, double w) => Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      height: h * 0.4,
      width: w,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
    ),
  );

  Widget _buildShimmerImage(double h, double w) => Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Container(height: h * 0.29, width: w, color: Colors.white),
  );
}

// Your RMSearchBar (unchanged)
class RMSearchBar extends StatelessWidget {
  final String hint;
  final TextEditingController? controller;
  final Function(String)? onSubmitted;

  const RMSearchBar({super.key, required this.hint, this.controller, this.onSubmitted});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onFieldSubmitted: onSubmitted,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: ColorsClass.gray),
        prefixIcon: Icon(Icons.search, color: ColorsClass.gray),
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: ColorsClass.primaryColor)),
      ),
    );
  }
}