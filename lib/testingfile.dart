// // //
// // // import 'package:flutter/material.dart';
// // //
// // // class PropertyDetailPage extends StatefulWidget {
// // //   final Map<String, dynamic> property;
// // //
// // //   const PropertyDetailPage({
// // //     Key? key,
// // //     required this.property,
// // //   }) : super(key: key);
// // //
// // //   @override
// // //   _PropertyDetailPageState createState() => _PropertyDetailPageState();
// // // }
// // //
// // // class _PropertyDetailPageState extends State<PropertyDetailPage> {
// // //   int currentImageIndex = 0;
// // //   PageController _pageController = PageController();
// // //
// // //   // Sample property data - replace with actual data from widget.property
// // //   final Map<String, dynamic> sampleProperty = {
// // //     'images': [
// // //       'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
// // //       'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2080&q=80',
// // //       'https://images.unsplash.com/photo-1484154218962-a197022b5858?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2074&q=80',
// // //     ],
// // //     'title': 'Luxury 2BHK Apartment',
// // //     'address': '123, Green Valley Society, Sector 21, Indore, Madhya Pradesh 452010',
// // //     'owner': {
// // //       'name': 'Rajesh Kumar',
// // //       'image': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
// // //       'phone': '+91 98765 43210',
// // //     },
// // //     'propertySize': '1200 sq ft',
// // //     'rent': 15000,
// // //     'deposit': 45000,
// // //     'electricityBill': 'Excluded (₹2-3k/month)',
// // //     'parking': 'Available',
// // //     'kitchen': 'Modular Kitchen',
// // //     'bathrooms': 2,
// // //     'roomType': '2 BHK',
// // //     'rules': [
// // //       'No smoking inside the apartment',
// // //       'No pets allowed',
// // //       'No loud music after 10 PM',
// // //       'Vegetarian tenants preferred',
// // //       'Regular house cleaning required',
// // //       'No unauthorized guests overnight'
// // //     ],
// // //     'amenities': [
// // //       'WiFi',
// // //       'Air Conditioning',
// // //       '24/7 Security',
// // //       'Lift',
// // //       'Power Backup',
// // //       'Water Supply',
// // //       'Gym',
// // //       'Garden'
// // //     ],
// // //     'rating': 4.5,
// // //   };
// // //
// // //   @override
// // //   void dispose() {
// // //     _pageController.dispose();
// // //     super.dispose();
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final property = widget.property.isNotEmpty ? widget.property : sampleProperty;
// // //
// // //     return Scaffold(
// // //       backgroundColor: Colors.white,
// // //       body: CustomScrollView(
// // //         slivers: [
// // //           // Image Slider with App Bar
// // //           SliverAppBar(
// // //             expandedHeight: 300,
// // //             floating: false,
// // //             pinned: true,
// // //             backgroundColor: Colors.white,
// // //             elevation: 0,
// // //             leading: Container(
// // //               margin: EdgeInsets.all(8),
// // //               decoration: BoxDecoration(
// // //                 color: Colors.white.withOpacity(0.9),
// // //                 shape: BoxShape.circle,
// // //               ),
// // //               child: IconButton(
// // //                 icon: Icon(Icons.arrow_back, color: Colors.black),
// // //                 onPressed: () => Navigator.pop(context),
// // //               ),
// // //             ),
// // //             actions: [
// // //               Container(
// // //                 margin: EdgeInsets.all(8),
// // //                 decoration: BoxDecoration(
// // //                   color: Colors.white.withOpacity(0.9),
// // //                   shape: BoxShape.circle,
// // //                 ),
// // //                 child: IconButton(
// // //                   icon: Icon(Icons.favorite_border, color: Colors.black),
// // //                   onPressed: () {
// // //                     // Handle favorite
// // //                   },
// // //                 ),
// // //               ),
// // //               Container(
// // //                 margin: EdgeInsets.all(8),
// // //                 decoration: BoxDecoration(
// // //                   color: Colors.white.withOpacity(0.9),
// // //                   shape: BoxShape.circle,
// // //                 ),
// // //                 child: IconButton(
// // //                   icon: Icon(Icons.share, color: Colors.black),
// // //                   onPressed: () {
// // //                     // Handle share
// // //                   },
// // //                 ),
// // //               ),
// // //             ],
// // //             flexibleSpace: FlexibleSpaceBar(
// // //               background: Stack(
// // //                 children: [
// // //                   PageView.builder(
// // //                     controller: _pageController,
// // //                     onPageChanged: (index) {
// // //                       setState(() {
// // //                         currentImageIndex = index;
// // //                       });
// // //                     },
// // //                     itemCount: property['images']?.length ?? 0,
// // //                     itemBuilder: (context, index) {
// // //                       return Image.network(
// // //                         property['images'][index],
// // //                         fit: BoxFit.cover,
// // //                         errorBuilder: (context, error, stackTrace) => Container(
// // //                           color: Colors.grey[300],
// // //                           child: Icon(Icons.image_not_supported, size: 50),
// // //                         ),
// // //                       );
// // //                     },
// // //                   ),
// // //                   // Image indicators
// // //                   Positioned(
// // //                     bottom: 20,
// // //                     left: 0,
// // //                     right: 0,
// // //                     child: Row(
// // //                       mainAxisAlignment: MainAxisAlignment.center,
// // //                       children: List.generate(
// // //                         property['images']?.length ?? 0,
// // //                             (index) => Container(
// // //                           margin: EdgeInsets.symmetric(horizontal: 3),
// // //                           width: 8,
// // //                           height: 8,
// // //                           decoration: BoxDecoration(
// // //                             shape: BoxShape.circle,
// // //                             color: currentImageIndex == index
// // //                                 ? Colors.white
// // //                                 : Colors.white.withOpacity(0.5),
// // //                           ),
// // //                         ),
// // //                       ),
// // //                     ),
// // //                   ),
// // //                   // Image counter
// // //                   Positioned(
// // //                     top: 50,
// // //                     right: 20,
// // //                     child: Container(
// // //                       padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// // //                       decoration: BoxDecoration(
// // //                         color: Colors.black.withOpacity(0.6),
// // //                         borderRadius: BorderRadius.circular(20),
// // //                       ),
// // //                       child: Text(
// // //                         '${currentImageIndex + 1}/${property['images']?.length ?? 0}',
// // //                         style: TextStyle(color: Colors.white, fontSize: 12),
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),
// // //           ),
// // //
// // //           // Property Content
// // //           SliverToBoxAdapter(
// // //             child: Padding(
// // //               padding: EdgeInsets.all(20),
// // //               child: Column(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 children: [
// // //                   // Property Title and Rating
// // //                   Row(
// // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // //                     children: [
// // //                       Expanded(
// // //                         child: Column(
// // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // //                           children: [
// // //                             Text(
// // //                               property['title'] ?? 'Property Title',
// // //                               style: TextStyle(
// // //                                 fontSize: 24,
// // //                                 fontWeight: FontWeight.bold,
// // //                                 color: Colors.black87,
// // //                               ),
// // //                             ),
// // //                             SizedBox(height: 4),
// // //                             Text(
// // //                               property['roomType'] ?? '2 BHK',
// // //                               style: TextStyle(
// // //                                 fontSize: 16,
// // //                                 color: Colors.blue[600],
// // //                                 fontWeight: FontWeight.w500,
// // //                               ),
// // //                             ),
// // //                           ],
// // //                         ),
// // //                       ),
// // //                       Container(
// // //                         padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
// // //                         decoration: BoxDecoration(
// // //                           color: Colors.orange[100],
// // //                           borderRadius: BorderRadius.circular(8),
// // //                         ),
// // //                         child: Row(
// // //                           mainAxisSize: MainAxisSize.min,
// // //                           children: [
// // //                             Icon(Icons.star, color: Colors.orange, size: 16),
// // //                             SizedBox(width: 4),
// // //                             Text(
// // //                               property['rating']?.toString() ?? '4.5',
// // //                               style: TextStyle(
// // //                                 fontWeight: FontWeight.bold,
// // //                                 color: Colors.orange[700],
// // //                               ),
// // //                             ),
// // //                           ],
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),
// // //
// // //                   SizedBox(height: 20),
// // //
// // //                   // Address
// // //                   _buildInfoSection(
// // //                     'Address',
// // //                     Icons.location_on,
// // //                     property['address'] ?? 'Address not available',
// // //                     Colors.red,
// // //                   ),
// // //
// // //                   SizedBox(height: 24),
// // //
// // //                   // Owner Information
// // //                   _buildOwnerSection(property['owner']),
// // //
// // //                   SizedBox(height: 24),
// // //
// // //                   // Rent and Deposit
// // //                   _buildPricingSection(property),
// // //
// // //                   SizedBox(height: 24),
// // //
// // //                   // Property Details
// // //                   _buildPropertyDetailsSection(property),
// // //
// // //                   SizedBox(height: 24),
// // //
// // //                   // Amenities
// // //                   _buildAmenitiesSection(property['amenities']),
// // //
// // //                   SizedBox(height: 24),
// // //
// // //                   // Room Rules
// // //                   _buildRoomRulesSection(property['rules']),
// // //
// // //                   SizedBox(height: 100), // Extra space for floating button
// // //                 ],
// // //               ),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //       floatingActionButton: Container(
// // //         width: double.infinity,
// // //         margin: EdgeInsets.symmetric(horizontal: 20),
// // //         child: Row(
// // //           children: [
// // //             Expanded(
// // //               child: ElevatedButton.icon(
// // //                 onPressed: () {
// // //                   // Handle call owner
// // //                 },
// // //                 icon: Icon(Icons.phone, color: Colors.white),
// // //                 label: Text(
// // //                   'Call Owner',
// // //                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
// // //                 ),
// // //                 style: ElevatedButton.styleFrom(
// // //                   backgroundColor: Colors.green[600],
// // //                   foregroundColor: Colors.white,
// // //                   padding: EdgeInsets.symmetric(vertical: 16),
// // //                   shape: RoundedRectangleBorder(
// // //                     borderRadius: BorderRadius.circular(12),
// // //                   ),
// // //                 ),
// // //               ),
// // //             ),
// // //             SizedBox(width: 12),
// // //             Expanded(
// // //               child: ElevatedButton.icon(
// // //                 onPressed: () {
// // //                   // Handle schedule visit
// // //                 },
// // //                 icon: Icon(Icons.calendar_today, color: Colors.white),
// // //                 label: Text(
// // //                   'Schedule Visit',
// // //                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
// // //                 ),
// // //                 style: ElevatedButton.styleFrom(
// // //                   backgroundColor: Colors.blue[600],
// // //                   foregroundColor: Colors.white,
// // //                   padding: EdgeInsets.symmetric(vertical: 16),
// // //                   shape: RoundedRectangleBorder(
// // //                     borderRadius: BorderRadius.circular(12),
// // //                   ),
// // //                 ),
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
// // //     );
// // //   }
// // //
// // //   Widget _buildInfoSection(String title, IconData icon, String content, Color iconColor) {
// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Row(
// // //           children: [
// // //             Icon(icon, color: iconColor, size: 20),
// // //             SizedBox(width: 8),
// // //             Text(
// // //               title,
// // //               style: TextStyle(
// // //                 fontSize: 18,
// // //                 fontWeight: FontWeight.bold,
// // //                 color: Colors.black87,
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //         SizedBox(height: 8),
// // //         Text(
// // //           content,
// // //           style: TextStyle(
// // //             fontSize: 16,
// // //             color: Colors.grey[700],
// // //             height: 1.4,
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // //
// // //   Widget _buildOwnerSection(Map<String, dynamic>? owner) {
// // //     if (owner == null) return SizedBox.shrink();
// // //
// // //     return Container(
// // //       padding: EdgeInsets.all(16),
// // //       decoration: BoxDecoration(
// // //         color: Colors.grey[50],
// // //         borderRadius: BorderRadius.circular(12),
// // //         border: Border.all(color: Colors.grey[200]!),
// // //       ),
// // //       child: Column(
// // //         crossAxisAlignment: CrossAxisAlignment.start,
// // //         children: [
// // //           Text(
// // //             'Property Owner',
// // //             style: TextStyle(
// // //               fontSize: 18,
// // //               fontWeight: FontWeight.bold,
// // //               color: Colors.black87,
// // //             ),
// // //           ),
// // //           SizedBox(height: 12),
// // //           Row(
// // //             children: [
// // //               CircleAvatar(
// // //                 radius: 30,
// // //                 backgroundColor: Colors.grey[300],
// // //                 backgroundImage: owner['image'] != null
// // //                     ? NetworkImage(owner['image'])
// // //                     : null,
// // //                 child: owner['image'] == null
// // //                     ? Icon(Icons.person, size: 30, color: Colors.grey[600])
// // //                     : null,
// // //               ),
// // //               SizedBox(width: 16),
// // //               Expanded(
// // //                 child: Column(
// // //                   crossAxisAlignment: CrossAxisAlignment.start,
// // //                   children: [
// // //                     Text(
// // //                       owner['name'] ?? 'Owner Name',
// // //                       style: TextStyle(
// // //                         fontSize: 18,
// // //                         fontWeight: FontWeight.w600,
// // //                         color: Colors.black87,
// // //                       ),
// // //                     ),
// // //                     SizedBox(height: 4),
// // //                     Text(
// // //                       owner['phone'] ?? 'Phone not available',
// // //                       style: TextStyle(
// // //                         fontSize: 14,
// // //                         color: Colors.grey[600],
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //               Container(
// // //                 padding: EdgeInsets.all(8),
// // //                 decoration: BoxDecoration(
// // //                   color: Colors.green[100],
// // //                   shape: BoxShape.circle,
// // //                 ),
// // //                 child: Icon(Icons.verified_user, color: Colors.green[700], size: 20),
// // //               ),
// // //             ],
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget _buildPricingSection(Map<String, dynamic> property) {
// // //     return Container(
// // //       padding: EdgeInsets.all(16),
// // //       decoration: BoxDecoration(
// // //         gradient: LinearGradient(
// // //           colors: [Colors.blue[50]!, Colors.blue[100]!],
// // //           begin: Alignment.topLeft,
// // //           end: Alignment.bottomRight,
// // //         ),
// // //         borderRadius: BorderRadius.circular(12),
// // //       ),
// // //       child: Column(
// // //         crossAxisAlignment: CrossAxisAlignment.start,
// // //         children: [
// // //           Text(
// // //             'Pricing Details',
// // //             style: TextStyle(
// // //               fontSize: 18,
// // //               fontWeight: FontWeight.bold,
// // //               color: Colors.black87,
// // //             ),
// // //           ),
// // //           SizedBox(height: 16),
// // //           Row(
// // //             children: [
// // //               Expanded(
// // //                 child: _buildPriceItem(
// // //                   'Monthly Rent',
// // //                   '₹${property['rent']?.toString() ?? '0'}',
// // //                   Colors.green[700]!,
// // //                 ),
// // //               ),
// // //               Container(width: 1, height: 40, color: Colors.grey[300]),
// // //               Expanded(
// // //                 child: _buildPriceItem(
// // //                   'Security Deposit',
// // //                   '₹${property['deposit']?.toString() ?? '0'}',
// // //                   Colors.orange[700]!,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //           SizedBox(height: 12),
// // //           Text(
// // //             'Electricity: ${property['electricityBill'] ?? 'Not specified'}',
// // //             style: TextStyle(
// // //               fontSize: 14,
// // //               color: Colors.grey[700],
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget _buildPriceItem(String label, String value, Color color) {
// // //     return Column(
// // //       children: [
// // //         Text(
// // //           value,
// // //           style: TextStyle(
// // //             fontSize: 20,
// // //             fontWeight: FontWeight.bold,
// // //             color: color,
// // //           ),
// // //         ),
// // //         SizedBox(height: 4),
// // //         Text(
// // //           label,
// // //           style: TextStyle(
// // //             fontSize: 12,
// // //             color: Colors.grey[600],
// // //           ),
// // //           textAlign: TextAlign.center,
// // //         ),
// // //       ],
// // //     );
// // //   }
// // //
// // //   Widget _buildPropertyDetailsSection(Map<String, dynamic> property) {
// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Text(
// // //           'Property Details',
// // //           style: TextStyle(
// // //             fontSize: 18,
// // //             fontWeight: FontWeight.bold,
// // //             color: Colors.black87,
// // //           ),
// // //         ),
// // //         SizedBox(height: 16),
// // //         Container(
// // //           padding: EdgeInsets.all(16),
// // //           decoration: BoxDecoration(
// // //             color: Colors.white,
// // //             borderRadius: BorderRadius.circular(12),
// // //             border: Border.all(color: Colors.grey[200]!),
// // //           ),
// // //           child: Column(
// // //             children: [
// // //               _buildDetailRow('Property Size', property['propertySize'] ?? 'Not specified', Icons.square_foot),
// // //               _buildDetailRow('Kitchen', property['kitchen'] ?? 'Not specified', Icons.kitchen),
// // //               _buildDetailRow('Bathrooms', property['bathrooms']?.toString() ?? '0', Icons.bathroom),
// // //               _buildDetailRow('Parking', property['parking'] ?? 'Not available', Icons.local_parking),
// // //             ],
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // //
// // //   Widget _buildDetailRow(String label, String value, IconData icon) {
// // //     return Padding(
// // //       padding: EdgeInsets.symmetric(vertical: 8),
// // //       child: Row(
// // //         children: [
// // //           Icon(icon, color: Colors.blue[600], size: 20),
// // //           SizedBox(width: 12),
// // //           Expanded(
// // //             child: Text(
// // //               label,
// // //               style: TextStyle(
// // //                 fontSize: 16,
// // //                 color: Colors.grey[700],
// // //               ),
// // //             ),
// // //           ),
// // //           Text(
// // //             value,
// // //             style: TextStyle(
// // //               fontSize: 16,
// // //               fontWeight: FontWeight.w500,
// // //               color: Colors.black87,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget _buildAmenitiesSection(List<dynamic>? amenities) {
// // //     if (amenities == null || amenities.isEmpty) return SizedBox.shrink();
// // //
// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Text(
// // //           'Amenities',
// // //           style: TextStyle(
// // //             fontSize: 18,
// // //             fontWeight: FontWeight.bold,
// // //             color: Colors.black87,
// // //           ),
// // //         ),
// // //         SizedBox(height: 16),
// // //         Wrap(
// // //           spacing: 8,
// // //           runSpacing: 8,
// // //           children: amenities.map((amenity) => Container(
// // //             padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// // //             decoration: BoxDecoration(
// // //               color: Colors.green[50],
// // //               borderRadius: BorderRadius.circular(20),
// // //               border: Border.all(color: Colors.green[200]!),
// // //             ),
// // //             child: Row(
// // //               mainAxisSize: MainAxisSize.min,
// // //               children: [
// // //                 Icon(Icons.check_circle, color: Colors.green[600], size: 16),
// // //                 SizedBox(width: 6),
// // //                 Text(
// // //                   amenity.toString(),
// // //                   style: TextStyle(
// // //                     fontSize: 14,
// // //                     color: Colors.green[700],
// // //                     fontWeight: FontWeight.w500,
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           )).toList(),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // //
// // //   Widget _buildRoomRulesSection(List<dynamic>? rules) {
// // //     if (rules == null || rules.isEmpty) return SizedBox.shrink();
// // //
// // //     return Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Text(
// // //           'Room Rules',
// // //           style: TextStyle(
// // //             fontSize: 18,
// // //             fontWeight: FontWeight.bold,
// // //             color: Colors.black87,
// // //           ),
// // //         ),
// // //         SizedBox(height: 16),
// // //         Container(
// // //           padding: EdgeInsets.all(16),
// // //           decoration: BoxDecoration(
// // //             color: Colors.red[50],
// // //             borderRadius: BorderRadius.circular(12),
// // //             border: Border.all(color: Colors.red[200]!),
// // //           ),
// // //           child: Column(
// // //             children: rules.map((rule) => Padding(
// // //               padding: EdgeInsets.symmetric(vertical: 4),
// // //               child: Row(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 children: [
// // //                   Icon(Icons.info_outline, color: Colors.red[600], size: 16),
// // //                   SizedBox(width: 8),
// // //                   Expanded(
// // //                     child: Text(
// // //                       rule.toString(),
// // //                       style: TextStyle(
// // //                         fontSize: 14,
// // //                         color: Colors.red[700],
// // //                         height: 1.3,
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             )).toList(),
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }
// // //
// // // //
// // // // // import 'package:flutter/material.dart';
// // // //
// // // // class PropertyDashboard extends StatefulWidget {
// // // //   @override
// // // //   _PropertyDashboardState createState() => _PropertyDashboardState();
// // // // }
// // // //
// // // // class _PropertyDashboardState extends State<PropertyDashboard> {
// // // //   final TextEditingController _searchController = TextEditingController();
// // // //   String selectedLocation = 'Indore';
// // // //   String selectedPropertyType = 'All';
// // // //   String selectedBudget = 'Any Budget';
// // // //   int _selectedIndex = 0;
// // // //
// // // //   // Sample data - replace with your API data
// // // //   final List<Map<String, dynamic>> featuredProperties = [
// // // //     {
// // // //       'id': '1',
// // // //       'title': 'Luxury 2BHK Apartment',
// // // //       'location': 'Vijay Nagar, Indore',
// // // //       'rent': 15000,
// // // //       'image': 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80',
// // // //       'type': '2 BHK',
// // // //       'area': '1200 sq ft',
// // // //       'rating': 4.5,
// // // //       'isFavorite': false,
// // // //     },
// // // //     {
// // // //       'id': '2',
// // // //       'title': 'Modern Studio Apartment',
// // // //       'location': 'Palasia, Indore',
// // // //       'rent': 8000,
// // // //       'image': 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?ixlib=rb-4.0.3&auto=format&fit=crop&w=2080&q=80',
// // // //       'type': 'Studio',
// // // //       'area': '600 sq ft',
// // // //       'rating': 4.2,
// // // //       'isFavorite': true,
// // // //     },
// // // //     {
// // // //       'id': '3',
// // // //       'title': 'Spacious 3BHK Villa',
// // // //       'location': 'Scheme 54, Indore',
// // // //       'rent': 25000,
// // // //       'image': 'https://images.unsplash.com/photo-1484154218962-a197022b5858?ixlib=rb-4.0.3&auto=format&fit=crop&w=2074&q=80',
// // // //       'type': '3 BHK',
// // // //       'area': '1800 sq ft',
// // // //       'rating': 4.8,
// // // //       'isFavorite': false,
// // // //     },
// // // //   ];
// // // //
// // // //   final List<Map<String, dynamic>> recentProperties = [
// // // //     {
// // // //       'id': '4',
// // // //       'title': 'Cozy 1BHK Near IT Park',
// // // //       'location': 'Scheme 78, Indore',
// // // //       'rent': 12000,
// // // //       'image': 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80',
// // // //       'type': '1 BHK',
// // // //       'area': '800 sq ft',
// // // //       'rating': 4.3,
// // // //       'isNew': true,
// // // //     },
// // // //     {
// // // //       'id': '5',
// // // //       'title': 'Furnished Studio',
// // // //       'location': 'AB Road, Indore',
// // // //       'rent': 9500,
// // // //       'image': 'https://images.unsplash.com/photo-1493663284031-b7e3aaa4c4bc?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80',
// // // //       'type': 'Studio',
// // // //       'area': '500 sq ft',
// // // //       'rating': 4.0,
// // // //       'isNew': true,
// // // //     },
// // // //   ];
// // // //
// // // //   final List<String> locations = ['Indore', 'Bhopal', 'Ujjain', 'Gwalior'];
// // // //   final List<String> propertyTypes = ['All', '1 BHK', '2 BHK', '3 BHK', 'Studio'];
// // // //   final List<String> budgets = ['Any Budget', '< ₹10K', '₹10K - ₹20K', '> ₹20K'];
// // // //
// // // //   @override
// // // //   void dispose() {
// // // //     _searchController.dispose();
// // // //     super.dispose();
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       backgroundColor: Colors.grey[50],
// // // //       body: SafeArea(
// // // //         child: SingleChildScrollView(
// // // //           child: Column(
// // // //             crossAxisAlignment: CrossAxisAlignment.start,
// // // //             children: [
// // // //               // Header Section
// // // //               _buildHeader(),
// // // //
// // // //               // Search and Filters
// // // //               _buildSearchSection(),
// // // //
// // // //               // Quick Stats
// // // //               _buildQuickStats(),
// // // //
// // // //               // Featured Properties
// // // //               _buildFeaturedSection(),
// // // //
// // // //               // Categories
// // // //               _buildCategoriesSection(),
// // // //
// // // //               // Recent Properties
// // // //               _buildRecentSection(),
// // // //
// // // //               SizedBox(height: 20),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //       ),
// // // //       bottomNavigationBar: _buildBottomNavigationBar(),
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildHeader() {
// // // //     return Container(
// // // //       padding: EdgeInsets.all(20),
// // // //       decoration: BoxDecoration(
// // // //         gradient: LinearGradient(
// // // //           colors: [Colors.blue[600]!, Colors.blue[800]!],
// // // //           begin: Alignment.topLeft,
// // // //           end: Alignment.bottomRight,
// // // //         ),
// // // //         borderRadius: BorderRadius.only(
// // // //           bottomLeft: Radius.circular(30),
// // // //           bottomRight: Radius.circular(30),
// // // //         ),
// // // //       ),
// // // //       child: Column(
// // // //         crossAxisAlignment: CrossAxisAlignment.start,
// // // //         children: [
// // // //           Row(
// // // //             children: [
// // // //               Expanded(
// // // //                 child: Column(
// // // //                   crossAxisAlignment: CrossAxisAlignment.start,
// // // //                   children: [
// // // //                     Text(
// // // //                       'Good Morning! 👋',
// // // //                       style: TextStyle(
// // // //                         color: Colors.white70,
// // // //                         fontSize: 16,
// // // //                       ),
// // // //                     ),
// // // //                     SizedBox(height: 4),
// // // //                     Text(
// // // //                       'Find Your Dream Home',
// // // //                       style: TextStyle(
// // // //                         color: Colors.white,
// // // //                         fontSize: 24,
// // // //                         fontWeight: FontWeight.bold,
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //               ),
// // // //               Stack(
// // // //                 children: [
// // // //                   CircleAvatar(
// // // //                     radius: 25,
// // // //                     backgroundColor: Colors.white,
// // // //                     child: Icon(Icons.person, color: Colors.blue[600], size: 30),
// // // //                   ),
// // // //                   Positioned(
// // // //                     right: 0,
// // // //                     top: 0,
// // // //                     child: Container(
// // // //                       width: 12,
// // // //                       height: 12,
// // // //                       decoration: BoxDecoration(
// // // //                         color: Colors.green,
// // // //                         shape: BoxShape.circle,
// // // //                         border: Border.all(color: Colors.white, width: 2),
// // // //                       ),
// // // //                     ),
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //             ],
// // // //           ),
// // // //           SizedBox(height: 20),
// // // //           Row(
// // // //             children: [
// // // //               Icon(Icons.location_on, color: Colors.white70, size: 16),
// // // //               SizedBox(width: 4),
// // // //               Text(
// // // //                 'Current Location: Indore, MP',
// // // //                 style: TextStyle(color: Colors.white70, fontSize: 14),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildSearchSection() {
// // // //     return Padding(
// // // //       padding: EdgeInsets.all(20),
// // // //       child: Column(
// // // //         children: [
// // // //           // Search Bar
// // // //           Container(
// // // //             decoration: BoxDecoration(
// // // //               color: Colors.white,
// // // //               borderRadius: BorderRadius.circular(15),
// // // //               boxShadow: [
// // // //                 BoxShadow(
// // // //                   color: Colors.black.withOpacity(0.1),
// // // //                   blurRadius: 10,
// // // //                   offset: Offset(0, 2),
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //             child: TextField(
// // // //               controller: _searchController,
// // // //               decoration: InputDecoration(
// // // //                 hintText: 'Search properties, locations...',
// // // //                 hintStyle: TextStyle(color: Colors.grey[500]),
// // // //                 prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
// // // //                 suffixIcon: IconButton(
// // // //                   icon: Icon(Icons.tune, color: Colors.blue[600]),
// // // //                   onPressed: () {
// // // //                     _showFilterBottomSheet();
// // // //                   },
// // // //                 ),
// // // //                 border: InputBorder.none,
// // // //                 contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
// // // //               ),
// // // //             ),
// // // //           ),
// // // //
// // // //           SizedBox(height: 16),
// // // //
// // // //           // Quick Filter Chips
// // // //           SingleChildScrollView(
// // // //             scrollDirection: Axis.horizontal,
// // // //             child: Row(
// // // //               children: [
// // // //                 _buildFilterChip('Location', selectedLocation, Icons.location_on),
// // // //                 SizedBox(width: 8),
// // // //                 _buildFilterChip('Type', selectedPropertyType, Icons.home),
// // // //                 SizedBox(width: 8),
// // // //                 _buildFilterChip('Budget', selectedBudget, Icons.attach_money),
// // // //               ],
// // // //             ),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildFilterChip(String label, String value, IconData icon) {
// // // //     return Container(
// // // //       padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// // // //       decoration: BoxDecoration(
// // // //         color: Colors.blue[50],
// // // //         borderRadius: BorderRadius.circular(20),
// // // //         border: Border.all(color: Colors.blue[200]!),
// // // //       ),
// // // //       child: Row(
// // // //         mainAxisSize: MainAxisSize.min,
// // // //         children: [
// // // //           Icon(icon, size: 16, color: Colors.blue[600]),
// // // //           SizedBox(width: 4),
// // // //           Text(
// // // //             '$label: $value',
// // // //             style: TextStyle(
// // // //               fontSize: 12,
// // // //               color: Colors.blue[700],
// // // //               fontWeight: FontWeight.w500,
// // // //             ),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildQuickStats() {
// // // //     return Padding(
// // // //       padding: EdgeInsets.symmetric(horizontal: 20),
// // // //       child: Row(
// // // //         children: [
// // // //           Expanded(
// // // //             child: _buildStatCard(
// // // //               'Available Properties',
// // // //               '1,250+',
// // // //               Icons.home_work,
// // // //               Colors.green,
// // // //             ),
// // // //           ),
// // // //           SizedBox(width: 12),
// // // //           Expanded(
// // // //             child: _buildStatCard(
// // // //               'New Listings',
// // // //               '35',
// // // //               Icons.new_releases,
// // // //               Colors.orange,
// // // //             ),
// // // //           ),
// // // //           SizedBox(width: 12),
// // // //           Expanded(
// // // //             child: _buildStatCard(
// // // //               'Avg. Rent',
// // // //               '₹15K',
// // // //               Icons.trending_up,
// // // //               Colors.purple,
// // // //             ),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildStatCard(String title, String value, IconData icon, Color color) {
// // // //     return Container(
// // // //       padding: EdgeInsets.all(16),
// // // //       decoration: BoxDecoration(
// // // //         color: Colors.white,
// // // //         borderRadius: BorderRadius.circular(15),
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: Colors.black.withOpacity(0.05),
// // // //             blurRadius: 10,
// // // //             offset: Offset(0, 2),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       child: Column(
// // // //         children: [
// // // //           Container(
// // // //             padding: EdgeInsets.all(8),
// // // //             decoration: BoxDecoration(
// // // //               color: color.withOpacity(0.1),
// // // //               shape: BoxShape.circle,
// // // //             ),
// // // //             child: Icon(icon, color: color, size: 20),
// // // //           ),
// // // //           SizedBox(height: 8),
// // // //           Text(
// // // //             value,
// // // //             style: TextStyle(
// // // //               fontSize: 18,
// // // //               fontWeight: FontWeight.bold,
// // // //               color: Colors.black87,
// // // //             ),
// // // //           ),
// // // //           SizedBox(height: 2),
// // // //           Text(
// // // //             title,
// // // //             style: TextStyle(
// // // //               fontSize: 10,
// // // //               color: Colors.grey[600],
// // // //             ),
// // // //             textAlign: TextAlign.center,
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildFeaturedSection() {
// // // //     return Column(
// // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // //       children: [
// // // //         Padding(
// // // //           padding: EdgeInsets.all(20),
// // // //           child: Row(
// // // //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // //             children: [
// // // //               Text(
// // // //                 'Featured Properties',
// // // //                 style: TextStyle(
// // // //                   fontSize: 20,
// // // //                   fontWeight: FontWeight.bold,
// // // //                   color: Colors.black87,
// // // //                 ),
// // // //               ),
// // // //               TextButton(
// // // //                 onPressed: () {
// // // //                   // Navigate to all properties
// // // //                 },
// // // //                 child: Text(
// // // //                   'View All',
// // // //                   style: TextStyle(color: Colors.blue[600]),
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //         SizedBox(
// // // //           height: 300,
// // // //           child: ListView.builder(
// // // //             scrollDirection: Axis.horizontal,
// // // //             padding: EdgeInsets.symmetric(horizontal: 20),
// // // //             itemCount: featuredProperties.length,
// // // //             itemBuilder: (context, index) {
// // // //               return _buildPropertyCard(featuredProperties[index], isLarge: true);
// // // //             },
// // // //           ),
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildCategoriesSection() {
// // // //     final List<Map<String, dynamic>> categories = [
// // // //       {'name': '1 BHK', 'icon': Icons.hotel, 'count': '450+'},
// // // //       {'name': '2 BHK', 'icon': Icons.home, 'count': '380+'},
// // // //       {'name': '3 BHK', 'icon': Icons.villa, 'count': '290+'},
// // // //       {'name': 'Studio', 'icon': Icons.apartment, 'count': '130+'},
// // // //     ];
// // // //
// // // //     return Column(
// // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // //       children: [
// // // //         Padding(
// // // //           padding: EdgeInsets.all(20),
// // // //           child: Text(
// // // //             'Browse by Category',
// // // //             style: TextStyle(
// // // //               fontSize: 20,
// // // //               fontWeight: FontWeight.bold,
// // // //               color: Colors.black87,
// // // //             ),
// // // //           ),
// // // //         ),
// // // //         SizedBox(
// // // //           height: 120,
// // // //           child: ListView.builder(
// // // //             scrollDirection: Axis.horizontal,
// // // //             padding: EdgeInsets.symmetric(horizontal: 20),
// // // //             itemCount: categories.length,
// // // //             itemBuilder: (context, index) {
// // // //               final category = categories[index];
// // // //               return Container(
// // // //                 width: 100,
// // // //                 margin: EdgeInsets.only(right: 12),
// // // //                 decoration: BoxDecoration(
// // // //                   color: Colors.white,
// // // //                   borderRadius: BorderRadius.circular(15),
// // // //                   boxShadow: [
// // // //                     BoxShadow(
// // // //                       color: Colors.black.withOpacity(0.05),
// // // //                       blurRadius: 10,
// // // //                       offset: Offset(0, 2),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //                 child: InkWell(
// // // //                   onTap: () {
// // // //                     // Handle category selection
// // // //                   },
// // // //                   borderRadius: BorderRadius.circular(15),
// // // //                   child: Padding(
// // // //                     padding: EdgeInsets.all(16),
// // // //                     child: Column(
// // // //                       mainAxisAlignment: MainAxisAlignment.center,
// // // //                       children: [
// // // //                         Container(
// // // //                           padding: EdgeInsets.all(12),
// // // //                           decoration: BoxDecoration(
// // // //                             color: Colors.blue[50],
// // // //                             shape: BoxShape.circle,
// // // //                           ),
// // // //                           child: Icon(
// // // //                             category['icon'],
// // // //                             color: Colors.blue[600],
// // // //                             size: 24,
// // // //                           ),
// // // //                         ),
// // // //                         SizedBox(height: 8),
// // // //                         Text(
// // // //                           category['name'],
// // // //                           style: TextStyle(
// // // //                             fontWeight: FontWeight.w600,
// // // //                             fontSize: 12,
// // // //                           ),
// // // //                         ),
// // // //                         Text(
// // // //                           category['count'],
// // // //                           style: TextStyle(
// // // //                             color: Colors.grey[600],
// // // //                             fontSize: 10,
// // // //                           ),
// // // //                         ),
// // // //                       ],
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildRecentSection() {
// // // //     return Column(
// // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // //       children: [
// // // //         Padding(
// // // //           padding: EdgeInsets.all(20),
// // // //           child: Row(
// // // //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // //             children: [
// // // //               Text(
// // // //                 'Recently Added',
// // // //                 style: TextStyle(
// // // //                   fontSize: 20,
// // // //                   fontWeight: FontWeight.bold,
// // // //                   color: Colors.black87,
// // // //                 ),
// // // //               ),
// // // //               TextButton(
// // // //                 onPressed: () {
// // // //                   // Navigate to recent properties
// // // //                 },
// // // //                 child: Text(
// // // //                   'View All',
// // // //                   style: TextStyle(color: Colors.blue[600]),
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //         ListView.builder(
// // // //           shrinkWrap: true,
// // // //           physics: NeverScrollableScrollPhysics(),
// // // //           padding: EdgeInsets.symmetric(horizontal: 20),
// // // //           itemCount: recentProperties.length,
// // // //           itemBuilder: (context, index) {
// // // //             return _buildCompactPropertyCard(recentProperties[index]);
// // // //           },
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildPropertyCard(Map<String, dynamic> property, {bool isLarge = false}) {
// // // //     return Container(
// // // //       width: isLarge ? 280 : 200,
// // // //       margin: EdgeInsets.only(right: 16),
// // // //       decoration: BoxDecoration(
// // // //         color: Colors.white,
// // // //         borderRadius: BorderRadius.circular(15),
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: Colors.black.withOpacity(0.1),
// // // //             blurRadius: 10,
// // // //             offset: Offset(0, 2),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       child: InkWell(
// // // //         onTap: () {
// // // //           // Navigate to property detail
// // // //         },
// // // //         borderRadius: BorderRadius.circular(15),
// // // //         child: Column(
// // // //           crossAxisAlignment: CrossAxisAlignment.start,
// // // //           children: [
// // // //             Stack(
// // // //               children: [
// // // //                 ClipRRect(
// // // //                   borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
// // // //                   child: Image.network(
// // // //                     property['image'],
// // // //                     height: isLarge ? 180 : 120,
// // // //                     width: double.infinity,
// // // //                     fit: BoxFit.cover,
// // // //                     errorBuilder: (context, error, stackTrace) => Container(
// // // //                       height: isLarge ? 180 : 120,
// // // //                       color: Colors.grey[300],
// // // //                       child: Icon(Icons.image_not_supported),
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //                 Positioned(
// // // //                   top: 8,
// // // //                   right: 8,
// // // //                   child: Container(
// // // //                     padding: EdgeInsets.all(4),
// // // //                     decoration: BoxDecoration(
// // // //                       color: Colors.white,
// // // //                       shape: BoxShape.circle,
// // // //                     ),
// // // //                     child: Icon(
// // // //                       property['isFavorite'] ? Icons.favorite : Icons.favorite_border,
// // // //                       color: property['isFavorite'] ? Colors.red : Colors.grey,
// // // //                       size: 16,
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //                 Positioned(
// // // //                   top: 8,
// // // //                   left: 8,
// // // //                   child: Container(
// // // //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
// // // //                     decoration: BoxDecoration(
// // // //                       color: Colors.blue[600],
// // // //                       borderRadius: BorderRadius.circular(12),
// // // //                     ),
// // // //                     child: Text(
// // // //                       property['type'],
// // // //                       style: TextStyle(
// // // //                         color: Colors.white,
// // // //                         fontSize: 10,
// // // //                         fontWeight: FontWeight.w500,
// // // //                       ),
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //             Expanded(
// // // //               child: Padding(
// // // //                 padding: EdgeInsets.all(12),
// // // //                 child: Column(
// // // //                   crossAxisAlignment: CrossAxisAlignment.start,
// // // //                   children: [
// // // //                     Text(
// // // //                       property['title'],
// // // //                       style: TextStyle(
// // // //                         fontWeight: FontWeight.w600,
// // // //                         fontSize: 14,
// // // //                       ),
// // // //                       maxLines: 1,
// // // //                       overflow: TextOverflow.ellipsis,
// // // //                     ),
// // // //                     SizedBox(height: 4),
// // // //                     Row(
// // // //                       children: [
// // // //                         Icon(Icons.location_on, size: 12, color: Colors.grey[500]),
// // // //                         SizedBox(width: 2),
// // // //                         Expanded(
// // // //                           child: Text(
// // // //                             property['location'],
// // // //                             style: TextStyle(
// // // //                               color: Colors.grey[600],
// // // //                               fontSize: 11,
// // // //                             ),
// // // //                             maxLines: 1,
// // // //                             overflow: TextOverflow.ellipsis,
// // // //                           ),
// // // //                         ),
// // // //                       ],
// // // //                     ),
// // // //                     SizedBox(height: 8),
// // // //                     Row(
// // // //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // //                       children: [
// // // //                         Text(
// // // //                           '₹${property['rent']}/month',
// // // //                           style: TextStyle(
// // // //                             color: Colors.green[600],
// // // //                             fontWeight: FontWeight.bold,
// // // //                             fontSize: 16,
// // // //                           ),
// // // //                         ),
// // // //                         Row(
// // // //                           children: [
// // // //                             Icon(Icons.star, color: Colors.orange, size: 12),
// // // //                             SizedBox(width: 2),
// // // //                             Text(
// // // //                               property['rating'].toString(),
// // // //                               style: TextStyle(fontSize: 11),
// // // //                             ),
// // // //                           ],
// // // //                         ),
// // // //                       ],
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildCompactPropertyCard(Map<String, dynamic> property) {
// // // //     return Container(
// // // //       margin: EdgeInsets.only(bottom: 12),
// // // //       decoration: BoxDecoration(
// // // //         color: Colors.white,
// // // //         borderRadius: BorderRadius.circular(12),
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: Colors.black.withOpacity(0.05),
// // // //             blurRadius: 10,
// // // //             offset: Offset(0, 2),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       child: InkWell(
// // // //         onTap: () {
// // // //           // Navigate to property detail
// // // //         },
// // // //         borderRadius: BorderRadius.circular(12),
// // // //         child: Padding(
// // // //           padding: EdgeInsets.all(12),
// // // //           child: Row(
// // // //             children: [
// // // //               Stack(
// // // //                 children: [
// // // //                   ClipRRect(
// // // //                     borderRadius: BorderRadius.circular(8),
// // // //                     child: Image.network(
// // // //                       property['image'],
// // // //                       width: 80,
// // // //                       height: 80,
// // // //                       fit: BoxFit.cover,
// // // //                       errorBuilder: (context, error, stackTrace) => Container(
// // // //                         width: 80,
// // // //                         height: 80,
// // // //                         color: Colors.grey[300],
// // // //                         child: Icon(Icons.image_not_supported),
// // // //                       ),
// // // //                     ),
// // // //                   ),
// // // //                   if (property['isNew'] == true)
// // // //                     Positioned(
// // // //                       top: 4,
// // // //                       left: 4,
// // // //                       child: Container(
// // // //                         padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
// // // //                         decoration: BoxDecoration(
// // // //                           color: Colors.red[600],
// // // //                           borderRadius: BorderRadius.circular(8),
// // // //                         ),
// // // //                         child: Text(
// // // //                           'NEW',
// // // //                           style: TextStyle(
// // // //                             color: Colors.white,
// // // //                             fontSize: 8,
// // // //                             fontWeight: FontWeight.bold,
// // // //                           ),
// // // //                         ),
// // // //                       ),
// // // //                     ),
// // // //                 ],
// // // //               ),
// // // //               SizedBox(width: 12),
// // // //               Expanded(
// // // //                 child: Column(
// // // //                   crossAxisAlignment: CrossAxisAlignment.start,
// // // //                   children: [
// // // //                     Text(
// // // //                       property['title'],
// // // //                       style: TextStyle(
// // // //                         fontWeight: FontWeight.w600,
// // // //                         fontSize: 16,
// // // //                       ),
// // // //                       maxLines: 1,
// // // //                       overflow: TextOverflow.ellipsis,
// // // //                     ),
// // // //                     SizedBox(height: 4),
// // // //                     Row(
// // // //                       children: [
// // // //                         Icon(Icons.location_on, size: 14, color: Colors.grey[500]),
// // // //                         SizedBox(width: 4),
// // // //                         Expanded(
// // // //                           child: Text(
// // // //                             property['location'],
// // // //                             style: TextStyle(
// // // //                               color: Colors.grey[600],
// // // //                               fontSize: 12,
// // // //                             ),
// // // //                             maxLines: 1,
// // // //                             overflow: TextOverflow.ellipsis,
// // // //                           ),
// // // //                         ),
// // // //                       ],
// // // //                     ),
// // // //                     SizedBox(height: 8),
// // // //                     Row(
// // // //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // //                       children: [
// // // //                         Text(
// // // //                           '₹${property['rent']}/month',
// // // //                           style: TextStyle(
// // // //                             color: Colors.green[600],
// // // //                             fontWeight: FontWeight.bold,
// // // //                             fontSize: 16,
// // // //                           ),
// // // //                         ),
// // // //                         Container(
// // // //                           padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
// // // //                           decoration: BoxDecoration(
// // // //                             color: Colors.blue[50],
// // // //                             borderRadius: BorderRadius.circular(12),
// // // //                           ),
// // // //                           child: Text(
// // // //                             property['type'],
// // // //                             style: TextStyle(
// // // //                               color: Colors.blue[700],
// // // //                               fontSize: 10,
// // // //                               fontWeight: FontWeight.w500,
// // // //                             ),
// // // //                           ),
// // // //                         ),
// // // //                       ],
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildBottomNavigationBar() {
// // // //     return Container(
// // // //       decoration: BoxDecoration(
// // // //         color: Colors.white,
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: Colors.black.withOpacity(0.1),
// // // //             blurRadius: 10,
// // // //             offset: Offset(0, -2),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       child: BottomNavigationBar(
// // // //         currentIndex: _selectedIndex,
// // // //         onTap: (index) {
// // // //           setState(() {
// // // //             _selectedIndex = index;
// // // //           });
// // // //         },
// // // //         type: BottomNavigationBarType.fixed,
// // // //         backgroundColor: Colors.transparent,
// // // //         elevation: 0,
// // // //         selectedItemColor: Colors.blue[600],
// // // //         unselectedItemColor: Colors.grey[600],
// // // //         selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
// // // //         items: [
// // // //           BottomNavigationBarItem(
// // // //             icon: Icon(Icons.home),
// // // //             label: 'Home',
// // // //           ),
// // // //           BottomNavigationBarItem(
// // // //             icon: Icon(Icons.search),
// // // //             label: 'Search',
// // // //           ),
// // // //           BottomNavigationBarItem(
// // // //             icon: Icon(Icons.favorite),
// // // //             label: 'Favorites',
// // // //           ),
// // // //           BottomNavigationBarItem(
// // // //             icon: Icon(Icons.message),
// // // //             label: 'Messages',
// // // //           ),
// // // //           BottomNavigationBarItem(
// // // //             icon: Icon(Icons.person),
// // // //             label: 'Profile',
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   void _showFilterBottomSheet() {
// // // //     showModalBottomSheet(
// // // //       context: context,
// // // //       shape: RoundedRectangleBorder(
// // // //         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
// // // //       ),
// // // //       builder: (context) {
// // // //         return StatefulBuilder(
// // // //           builder: (context, setModalState) {
// // // //             return Container(
// // // //               padding: EdgeInsets.all(20),
// // // //               child: Column(
// // // //                 mainAxisSize: MainAxisSize.min,
// // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // //                 children: [
// // // //                   Row(
// // // //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // //                     children: [
// // // //                       Text(
// // // //                         'Filters',
// // // //                         style: TextStyle(
// // // //                           fontSize: 20,
// // // //                           fontWeight: FontWeight.bold,
// // // //                         ),
// // // //                       ),
// // // //                       IconButton(
// // // //                         onPressed: () => Navigator.pop(context),
// // // //                         icon: Icon(Icons.close),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                   SizedBox(height: 20),
// // // //
// // // //                   // Location Filter
// // // //                   Text('Location', style: TextStyle(fontWeight: FontWeight.w600)),
// // // //                   SizedBox(height: 8),
// // // //                   Wrap(
// // // //                     spacing: 8,
// // // //                     children: locations.map((location) {
// // // //                       return ChoiceChip(
// // // //                         label: Text(location),
// // // //                         selected: selectedLocation == location,
// // // //                         onSelected: (selected) {
// // // //                           if (selected) {
// // // //                             setModalState(() {
// // // //                               selectedLocation = location;
// // // //                             });
// // // //                           }
// // // //                         },
// // // //                       );
// // // //                     }).toList(),
// // // //                   ),
// // // //
// // // //                   SizedBox(height: 20),
// // // //
// // // //                   // Property Type Filter
// // // //                   Text('Property Type', style: TextStyle(fontWeight: FontWeight.w600)),
// // // //                   SizedBox(height: 8),
// // // //                   Wrap(
// // // //                     spacing: 8,
// // // //                     children: propertyTypes.map((type) {
// // // //                       return ChoiceChip(
// // // //                         label: Text(type),
// // // //                         selected: selectedPropertyType == type,
// // // //                         onSelected: (selected) {
// // // //                           if (selected) {
// // // //                             setModalState(() {
// // // //                               selectedPropertyType = type;
// // // //                             });
// // // //                           }
// // // //                         },
// // // //                       );
// // // //                     }).toList(),
// // // //                   ),
// // // //
// // // //                   SizedBox(height: 20),
// // // //
// // // //                   // Budget Filter
// // // //                   Text('Budget', style: TextStyle(fontWeight: FontWeight.w600)),
// // // //                   SizedBox(height: 8),
// // // //                   Wrap(
// // // //                     spacing: 8,
// // // //                     children: budgets.map((budget) {
// // // //                       return ChoiceChip(
// // // //                         label: Text(budget),
// // // //                         selected: selectedBudget == budget,
// // // //                         onSelected: (selected) {
// // // //                           if (selected) {
// // // //                             setModalState(() {
// // // //                               selectedBudget = budget;
// // // //                             });
// // // //                           }
// // // //                         },
// // // //                       );
// // // //                     }).toList(),
// // // //                   ),
// // // //
// // // //                   SizedBox(height: 30),
// // // //
// // // //                   // Apply Button
// // // //                   SizedBox(
// // // //                     width: double.infinity,
// // // //                     child: ElevatedButton(
// // // //                       onPressed: () {
// // // //                         setState(() {
// // // //                           // Apply filters
// // // //                         });
// // // //                         Navigator.pop(context);
// // // //                       },
// // // //                       style: ElevatedButton.styleFrom(
// // // //                         backgroundColor: Colors.blue[600],
// // // //                         padding: EdgeInsets.symmetric(vertical: 16),
// // // //                         shape: RoundedRectangleBorder(
// // // //                           borderRadius: BorderRadius.circular(12),
// // // //                         ),
// // // //                       ),
// // // //                       child: Text(
// // // //                         'Apply Filters',
// // // //                         style: TextStyle(
// // // //                           color: Colors.white,
// // // //                           fontSize: 16,
// // // //                           fontWeight: FontWeight.w600,
// // // //                         ),
// // // //                       ),
// // // //                     ),
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //             );
// // // //           },
// // // //         );
// // // //       },
// // // //     );
// // // //   }
// // // // }
// //
// //
// //
// // import 'dart:convert';
// // import 'package:carousel_slider/carousel_slider.dart';
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:intl/intl.dart';
// // import 'package:location/location.dart';
// // import 'package:url_launcher/url_launcher.dart';
// // import 'package:razorpay_flutter/razorpay_flutter.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:cached_network_image/cached_network_image.dart';
// // import 'package:firebase_database/firebase_database.dart';
// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:shimmer/shimmer.dart';
// // import '../../controllers/dashboard_controller.dart';
// // import '../../utils/widgets/showImage.dart';
// // import 'package:abhishek/utils/widgets/text_screen.dart';
// // import 'package:abhishek/utils/widgets/TextBatton_screen.dart';
// // import '../../utils/widgets/viewImageScreen.dart';
// //
// // class DetailScreen extends StatefulWidget {
// //   final List<String>? roomImage;
// //   final int price;
// //   final String roomType;
// //   final String title;
// //   final String? distance;
// //   final List<String>? profileImage;
// //   final Map<String, dynamic> roomData;
// //   final double? latitude;
// //   final double? longitude;
// //   final hide;
// //
// //   const DetailScreen({
// //     this.hide,
// //     super.key,
// //     this.roomImage = const [],
// //     required this.price,
// //     required this.title,
// //     this.distance,
// //     this.profileImage = const [],
// //     required this.roomType,
// //     required this.roomData,
// //     this.latitude,
// //     this.longitude,
// //   });
// //
// //   @override
// //   State<DetailScreen> createState() => _DetailScreenState();
// // }
// //
// // class _DetailScreenState extends State<DetailScreen> {
// //   final CarouselSliderController _carouselController = CarouselSliderController();
// //   RxInt currentIndex = 0.obs;
// //   final DashboardController dashboardController = Get.find<DashboardController>();
// //   static final Location _location = Location();
// //   late Razorpay _razorpay;
// //   RxBool isPaymentValid = false.obs;
// //   RxString paymentMessage = ''.obs;
// //   final DatabaseReference _database = FirebaseDatabase.instance.ref();
// //
// //   double? height;
// //   double? width;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _razorpay = Razorpay();
// //     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
// //     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
// //     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
// //   }
// //
// //   @override
// //   void dispose() {
// //     _razorpay.clear();
// //     super.dispose();
// //   }
// //
// //
// //   // ================= PERFECT PREMIUM SLIVER APPBAR =================
// //   Widget _buildSliverAppBar() {
// //     List<String> imageList = widget.roomImage != null && widget.roomImage!.isNotEmpty
// //         ? widget.roomImage!
// //         : ['assets/Images/placeholder.jpg'];
// //
// //     return SliverAppBar(
// //       expandedHeight: 380,
// //       floating: false,
// //       pinned: true,
// //       backgroundColor: Colors.transparent,
// //       elevation: 0,
// //       automaticallyImplyLeading: false,
// //       stretch: true,
// //       forceElevated: false,
// //       flexibleSpace: FlexibleSpaceBar(
// //         stretchModes: const [StretchMode.blurBackground],
// //         background: Stack(
// //           fit: StackFit.expand,
// //           children: [
// //             // Full Screen Carousel - Zero Gap
// //             Padding(
// //               padding: const EdgeInsets.only(top: 18.0),
// //               child: CarouselSlider(
// //                 items: imageList.map((imagePath) {
// //                   return GestureDetector(
// //                     onTap: () {
// //                       Navigator.push(
// //                         context,
// //                         MaterialPageRoute(
// //                           builder: (_) => Showimage(
// //                             imageList: imageList,
// //                             initialIndex: imageList.indexOf(imagePath),
// //                           ),
// //                         ),
// //                       );
// //                     },
// //                     child: CachedNetworkImage(
// //                       imageUrl: imagePath,
// //                       fit: BoxFit.cover,
// //                       width: double.infinity,
// //                       placeholder: (_, __) => Shimmer.fromColors(
// //                         baseColor: Colors.grey[300]!,
// //                         highlightColor: Colors.grey[100]!,
// //                         child: Container(color: Colors.grey[200]),
// //                       ),
// //                       errorWidget: (_, __, ___) => Image.asset(
// //                         'assets/Images/placeholder.jpg',
// //                         fit: BoxFit.cover,
// //                       ),
// //                     ),
// //                   );
// //                 }).toList(),
// //                 carouselController: _carouselController,
// //                 options: CarouselOptions(
// //                   height: 380,
// //                   viewportFraction: 1.0,
// //                   enlargeCenterPage: false,
// //                   padEnds: false,
// //                   scrollPhysics: const ClampingScrollPhysics(),
// //                   autoPlay: false,
// //                   onPageChanged: (index, _) => currentIndex.value = index,
// //                 ),
// //               ),
// //             ),
// //
// //             // Dots Indicator
// //             Positioned(
// //               bottom: 30,
// //               left: 0,
// //               right: 0,
// //               child: Row(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: imageList.asMap().entries.map((entry) {
// //                   return Obx(() => AnimatedContainer(
// //                     duration: const Duration(milliseconds: 300),
// //                     width: currentIndex.value == entry.key ? 24 : 8,
// //                     height: 8,
// //                     margin: const EdgeInsets.symmetric(horizontal: 4),
// //                     decoration: BoxDecoration(
// //                       borderRadius: BorderRadius.circular(12),
// //                       color: currentIndex.value == entry.key
// //                           ? Colors.teal
// //                           : Colors.white.withOpacity(0.6),
// //                     ),
// //                   ));
// //                 }).toList(),
// //               ),
// //             ),
// //
// //             // Image Counter
// //             Positioned(
// //               top: 40,
// //               right: 16,
// //               child: Container(
// //                 padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
// //                 decoration: BoxDecoration(
// //                   color: Colors.black.withOpacity(0.7),
// //                   borderRadius: BorderRadius.circular(20),
// //                 ),
// //                 child: Obx(() => Text(
// //                   '${currentIndex.value + 1}/${imageList.length}',
// //                   style: const TextStyle(
// //                     color: Colors.white,
// //                     fontSize: 14,
// //                     fontWeight: FontWeight.w600,
// //                   ),
// //                 )),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //
// //       // Back Button
// //       leading: Container(
// //         margin: const EdgeInsets.all(8),
// //         decoration: BoxDecoration(
// //           color: Colors.white.withOpacity(0.95),
// //           shape: BoxShape.circle,
// //           boxShadow: [
// //             BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0, 4))
// //           ],
// //         ),
// //         child: IconButton(
// //           icon: const Icon(Icons.arrow_back, color: Colors.black),
// //           onPressed: () => Navigator.pop(context),
// //         ),
// //       ),
// //
// //       // Actions: Favorite + Share
// //       actions: [
// //         if (widget.hide != "hide")
// //           Container(
// //             margin: const EdgeInsets.all(8),
// //             decoration: BoxDecoration(
// //               color: Colors.white.withOpacity(0.95),
// //               shape: BoxShape.circle,
// //               boxShadow: [
// //                 BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0, 4))
// //               ],
// //             ),
// //             child: Obx(() {
// //               int roomIndex = _getRoomIndex();
// //               if (roomIndex == -1 || roomIndex >= dashboardController.isFavoriteList.length) {
// //                 return IconButton(
// //                   icon: const Icon(Icons.favorite_border, color: Colors.black),
// //                   onPressed: () {},
// //                 );
// //               }
// //               return IconButton(
// //                 icon: Icon(
// //                   dashboardController.isFavoriteList[roomIndex].value
// //                       ? Icons.favorite
// //                       : Icons.favorite_border,
// //                   color: dashboardController.isFavoriteList[roomIndex].value
// //                       ? Colors.red
// //                       : Colors.black,
// //                 ),
// //                 onPressed: () => dashboardController.toggleFavorite(roomIndex),
// //               );
// //             }),
// //           ),
// //         // Share Button
// //         const SizedBox(width: 58),
// //       ],
// //     );
// //   }
// //
// //   // ================= PAYMENT & OTHER FUNCTIONS (unchanged) =================
// //   // void _handlePaymentSuccess(PaymentSuccessResponse response) async { /* same as yours */ }
// //   // void _handlePaymentError(PaymentFailureResponse response) { /* same */ }
// //   // void _handleExternalWallet(ExternalWalletResponse response) { /* same */ }
// //   // void _openRazorpayCheckout() async { /* same */ }
// //   // Future<void> openGoogleMapsRoute() async { /* same as yours */ }
// //   // Future<void> _makePhoneCall(String phoneNumber) async { /* same as yours */ }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     height = MediaQuery.of(context).size.height;
// //     width = MediaQuery.of(context).size.width;
// //
// //     return Scaffold(
// //       // backgroundColor: Colors.white,
// //       body: CustomScrollView(
// //         slivers: [
// //           _buildSliverAppBar(),
// //
// //           SliverToBoxAdapter(
// //             child: Padding(
// //               padding: const EdgeInsets.all(16.0),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   RMText(widget.title, fontSize: 24, fontWeight: FontWeight.bold),
// //                   const SizedBox(height: 8),
// //                   RMText("₹${widget.price} /month", fontSize: 18, fontWeight: FontWeight.w600, color: Colors.blue[700]),
// //
// //                   const SizedBox(height: 30),
// //
// //                   // Owner Info
// //                   Row(
// //                     children: [
// //                       FutureBuilder<String?>(
// //                         future: dashboardController.getUserProfileImage(widget.roomData['userId']),
// //                         builder: (context, snapshot) {
// //                           return GestureDetector(
// //                             onTap: () => snapshot.hasData
// //                                 ? Navigator.push(context, MaterialPageRoute(builder: (_) => Viewimagescreen(imageUrl: snapshot.data!)))
// //                                 : null,
// //                             child: Container(
// //                               padding: const EdgeInsets.all(3),
// //                               decoration: BoxDecoration(
// //                                 shape: BoxShape.circle,
// //                                 border: Border.all(color: Colors.teal, width: 2),
// //                               ),
// //                               child: CircleAvatar(
// //                                 radius: 32,
// //                                 backgroundImage: snapshot.hasData
// //                                     ? CachedNetworkImageProvider(snapshot.data!)
// //                                     : const AssetImage("assets/profileImage.png") as ImageProvider,
// //                               ),
// //                             ),
// //                           );
// //                         },
// //                       ),
// //                       const SizedBox(width: 16),
// //                       Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           const Text("Householder", style: TextStyle(color: Colors.grey)),
// //                           FutureBuilder<String?>(
// //                             future: dashboardController.getUserName(widget.roomData['userId']),
// //                             builder: (context, snapshot) {
// //                               return Text(
// //                                 snapshot.data ?? "Loading...",
// //                                 style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
// //                               );
// //                             },
// //                           ),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //
// //                   const SizedBox(height: 30),
// //
// //                   // Room Facilities
// //                   Container(
// //                     width: double.infinity,
// //                     padding: const EdgeInsets.all(16),
// //                     decoration: BoxDecoration(
// //                       color: Colors.grey[50],
// //                       borderRadius: BorderRadius.circular(12),
// //                       border: Border.all(color: Colors.grey[300]!),
// //                     ),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         const RMText("Room facility:", fontSize: 20, fontWeight: FontWeight.bold),
// //                         const SizedBox(height: 16),
// //                         DetailRow(Icons.bathroom, 'Bathroom', widget.roomData['bathroom_count']?.toString() ?? 'N/A'),
// //                         DetailRow(Icons.electric_bolt, 'Bills', widget.roomData['electricity_bill_included'] == true ? 'Included' : 'Not Included'),
// //                         DetailRow(Icons.money, 'Deposit', widget.roomData['deposit_amount']?.toString() ?? 'N/A'),
// //                         DetailRow(Icons.roofing_outlined, 'Room type:', widget.roomData['bedroom_type']?.toString() ?? 'N/A'),
// //                         DetailRow(Icons.home, 'Kitchen', widget.roomData['has_kitchen'] == true ? 'Room attached kitchen' : 'No kitchen'),
// //                         DetailRow(Icons.height, 'Room size:', widget.roomData['room_size']?.toString() ?? 'N/A'),
// //                         DetailRow(Icons.sticky_note_2_sharp, 'Availability:', 'Minimum stay ${widget.roomData['minimum_stay'] ?? 0} months'),
// //                         DetailRow(Icons.local_parking, 'Parking:', widget.roomData['has_parking'] == true ? 'Yes' : 'No'),
// //                         DetailRow(Icons.people, 'For whom', () {
// //                           final data = widget.roomData['target_audience'];
// //                           if (data == null) return "Not specified";
// //                           try {
// //                             final map = Map<String, dynamic>.from(data as Map);
// //                             final trues = map.entries.where((e) => e.value == true).map((e) => e.key).map((k) => k == "only_girls" ? "Girls" : k[0].toUpperCase() + k.substring(1)).toList();
// //                             return trues.isEmpty ? "Anyone" : trues.join(", ");
// //                           } catch (e) { return "Not specified"; }
// //                         }()),
// //                         DetailRow(Icons.public, 'Remarks:', widget.roomData['remarks']?.toString() ?? 'N/A'),
// //                       ],
// //                     ),
// //                   ),
// //
// //                   const SizedBox(height: 40),
// //
// //                   // Contact Buttons
// //                   Obx(() => Column(
// //                     children: [
// //                       if (!isPaymentValid.value)
// //                         Padding(
// //                           padding: const EdgeInsets.symmetric(vertical: 10),
// //                           child: RMText(
// //                             paymentMessage.value.isEmpty ? "Pay ₹50 to unlock contact & directions" : paymentMessage.value,
// //                             fontSize: 15,
// //                             color: Colors.red[700],
// //                             textAlign: TextAlign.center,
// //                           ),
// //                         ),
// //                       Row(
// //                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //                         children: [
// //                           ElevatedButton.icon(
// //                             onPressed: () => _makePhoneCall(widget.roomData['contact_number']?.toString() ?? ''),
// //                             icon: const Icon(Icons.call),
// //                             label: const Text("Contact Owner"),
// //                             style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[700], padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16)),
// //                           ),
// //                           ElevatedButton.icon(
// //                             onPressed: openGoogleMapsRoute,
// //                             icon: const Icon(Icons.directions),
// //                             label: const Text("Get Directions"),
// //                             style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700], padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16)),
// //                           ),
// //                         ],
// //                       ),
// //                     ],
// //                   )),
// //
// //                   const SizedBox(height: 100),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget DetailRow(IconData icon, String label, dynamic value) {
// //     String text = value is Function ? value() : value.toString();
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 10),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: [
// //           Row(
// //             children: [
// //               Icon(icon, color: Colors.blue[700], size: 22),
// //               const SizedBox(width: 12),
// //               Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
// //             ],
// //           ),
// //           Text(text, style: const TextStyle(fontSize: 16, color: Colors.grey)),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _buildShimmerProfileAvatar() {
// //     return Shimmer.fromColors(
// //       baseColor: Colors.grey[300]!,
// //       highlightColor: Colors.grey[100]!,
// //       child: Container(width: 70, height: 70, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white)),
// //     );
// //   }
// //   // ================= BAaki FUNCTIONS SAME HI HAIN =================
// //   Future<List<Map<String, dynamic>>> getUserPaymentHistory() async {
// //     try {
// //       final user = FirebaseAuth.instance.currentUser;
// //       if (user == null) {
// //         print('Error: No authenticated user found');
// //         return [];
// //       }
// //       final snapshot = await _database.child('payments').child(user.uid).get();
// //       if (snapshot.exists) {
// //         final data = Map<String, dynamic>.from(snapshot.value as Map);
// //         return data.entries
// //             .map((entry) => Map<String, dynamic>.from(entry.value))
// //             .toList();
// //       }
// //       return [];
// //     } catch (e, stackTrace) {
// //       print('Error fetching payment history: $e');
// //       print('StackTrace: $stackTrace');
// //       return [];
// //     }
// //   }
// //
// //   String formatTimestamp(int timestamp) {
// //     try {
// //       final date = DateTime.fromMillisecondsSinceEpoch(timestamp);
// //       return DateFormat('dd/MM/yyyy, HH:mm').format(date);
// //     } catch (e) {
// //       print('Error formatting timestamp: $e');
// //       return 'Invalid Date';
// //     }
// //   }
// //
// //   void _handlePaymentSuccess(PaymentSuccessResponse response) async {
// //     try {
// //       final user = FirebaseAuth.instance.currentUser;
// //       if (user == null) return;
// //       final prefs = await SharedPreferences.getInstance();
// //       String? userData = prefs.getString('user_data');
// //       String name = 'Unknown';
// //       String email = 'unknown@example.com';
// //       if (userData != null) {
// //         var jsonMap = jsonDecode(userData);
// //         name = jsonMap['user']['full_name'] ?? 'Unknown';
// //         email = jsonMap['user']['email'] ?? 'unknown@example.com';
// //       }
// //       final paymentData = {
// //         'userId': user.uid,
// //         'amount': 50,
// //         'name': name,
// //         'email': email,
// //         'paymentId': response.paymentId,
// //         'timestamp': DateTime.now().millisecondsSinceEpoch,
// //       };
// //       await _database.child('payments').child(user.uid).push().set(paymentData);
// //       isPaymentValid.value = true;
// //       paymentMessage.value = '';
// //       Get.snackbar('Success', 'Payment successful!',
// //           snackPosition: SnackPosition.BOTTOM,
// //           backgroundColor: Colors.green,
// //           colorText: Colors.white);
// //     } catch (e, stackTrace) {
// //       print('Error handling payment success: $e');
// //       print('StackTrace: $stackTrace');
// //     }
// //   }
// //
// //   void _handlePaymentError(PaymentFailureResponse response) {
// //     print('Payment Failed: ${response.code} - ${response.message}');
// //     Get.snackbar('Error', 'Payment failed: ${response.message}',
// //         snackPosition: SnackPosition.BOTTOM,
// //         backgroundColor: Colors.red,
// //         colorText: Colors.white);
// //   }
// //
// //   void _handleExternalWallet(ExternalWalletResponse response) {
// //     print('External Wallet: ${response.walletName}');
// //   }
// //
// //   void _openRazorpayCheckout() async {
// //     try {
// //       final prefs = await SharedPreferences.getInstance();
// //       String? userData = prefs.getString('user_data');
// //       String contact = '1234567890';
// //       String email = 'user@example.com';
// //       if (userData != null) {
// //         var jsonMap = jsonDecode(userData);
// //         contact = jsonMap['user']['phone'] ?? '1234567890';
// //         email = jsonMap['user']['email'] ?? 'user@example.com';
// //       }
// //       var options = {
// //         'key': 'rzp_test_yds44ayQjStCiB',
// //         'amount': 5000,
// //         'name': 'Room Booking App',
// //         'description': '1 Month Access to Contact and Directions',
// //         'prefill': {'contact': contact, 'email': email},
// //         'theme': {'color': '#528FF0'},
// //       };
// //       _razorpay.open(options);
// //     } catch (e, stackTrace) {
// //       print('Error opening Razorpay: $e');
// //       print('StackTrace: $stackTrace');
// //       Get.snackbar('Error', 'Failed to initiate payment',
// //           snackPosition: SnackPosition.BOTTOM,
// //           backgroundColor: Colors.red,
// //           colorText: Colors.white);
// //     }
// //   }
// //
// //   int _getRoomIndex() {
// //     String roomId = widget.roomData['roomId']?.toString() ?? '';
// //     if (roomId.isEmpty) {
// //       print('Error: roomId is empty or null in roomData: ${jsonEncode(widget.roomData)}');
// //       return -1;
// //     }
// //     int index = dashboardController.roomsList
// //         .indexWhere((room) => room['roomId']?.toString() == roomId);
// //     print('Debug: RoomId: $roomId, Found at index: $index');
// //     print('Debug: roomsList length: ${dashboardController.roomsList.length}');
// //     if (index == -1) {
// //       print('Warning: RoomId $roomId not found in roomsList');
// //     }
// //     return index;
// //   }
// //
// //   Future<void> openGoogleMapsRoute() async {
// //     try {
// //       if (widget.latitude == null || widget.longitude == null) {
// //         Get.snackbar('Error', 'Location coordinates not available',
// //             snackPosition: SnackPosition.BOTTOM,
// //             backgroundColor: Colors.red,
// //             colorText: Colors.white);
// //         return;
// //       }
// //       bool serviceEnabled = await _location.serviceEnabled();
// //       if (!serviceEnabled) {
// //         serviceEnabled = await _location.requestService();
// //         if (!serviceEnabled) return;
// //       }
// //       PermissionStatus permission = await _location.hasPermission();
// //       if (permission == PermissionStatus.denied) {
// //         permission = await _location.requestPermission();
// //         if (permission != PermissionStatus.granted) return;
// //       }
// //       LocationData currentLocation = await _location.getLocation();
// //       if (currentLocation.latitude == null || currentLocation.longitude == null) {
// //         Get.snackbar('Error', 'Unable to retrieve current location',
// //             snackPosition: SnackPosition.BOTTOM,
// //             backgroundColor: Colors.red,
// //             colorText: Colors.white);
// //         return;
// //       }
// //       final String googleMapsUrl =
// //           'google.navigation:q=${widget.latitude},${widget.longitude}&mode=d';
// //       final Uri mapsUri = Uri.parse(googleMapsUrl);
// //       if (await canLaunchUrl(mapsUri)) {
// //         await launchUrl(mapsUri, mode: LaunchMode.externalApplication);
// //       } else {
// //         final String fallbackUrl =
// //             'https://www.google.com/maps/dir/?api=1&destination=${widget.latitude},${widget.longitude}';
// //         final Uri webUri = Uri.parse(fallbackUrl);
// //         if (await canLaunchUrl(webUri)) {
// //           await launchUrl(webUri, mode: LaunchMode.externalApplication);
// //         } else {
// //           Get.snackbar('Error', 'No app available to open Google Maps',
// //               snackPosition: SnackPosition.BOTTOM,
// //               backgroundColor: Colors.red,
// //               colorText: Colors.white);
// //         }
// //       }
// //     } catch (e, stackTrace) {
// //       print('Error in openGoogleMapsRoute: $e');
// //       print('StackTrace: $stackTrace');
// //       Get.snackbar('Error', 'Failed to open Google Maps',
// //           snackPosition: SnackPosition.BOTTOM,
// //           backgroundColor: Colors.red,
// //           colorText: Colors.white);
// //     }
// //   }
// //
// //   Future<void> _makePhoneCall(String phoneNumber) async {
// //     try {
// //       if (phoneNumber.isEmpty || phoneNumber == 'No contact') {
// //         Get.snackbar('Error', 'No valid contact number available',
// //             snackPosition: SnackPosition.BOTTOM,
// //             backgroundColor: Colors.red,
// //             colorText: Colors.white);
// //         return;
// //       }
// //       final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
// //       if (await canLaunchUrl(phoneUri)) {
// //         await launchUrl(phoneUri);
// //       } else {
// //         Get.snackbar('Error', 'Could not launch dialer',
// //             snackPosition: SnackPosition.BOTTOM,
// //             backgroundColor: Colors.red,
// //             colorText: Colors.white);
// //       }
// //     } catch (e, stackTrace) {
// //       print('Error making phone call: $e');
// //       print('StackTrace: $stackTrace');
// //       Get.snackbar('Error', 'Failed to make call',
// //           snackPosition: SnackPosition.BOTTOM,
// //           backgroundColor: Colors.red,
// //           colorText: Colors.white);
// //     }
// //   }
// //
// // }
//
//
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_database/firebase_database.dart';
// import 'package:flutter/material.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../utils/helper/navigation.dart';
//
// class DashboardController extends GetxController {
//   // MASTER data (full dataset fetched from Firebase)
//   var roomsList = <Map<String, dynamic>>[].obs;
//
//   // DISPLAY data (what UI shows) - used for lazy loading
//   var displayedRooms = <Map<String, dynamic>>[].obs;
//
//   var isLoading = true.obs;
//   var isMoreLoading = false.obs;
//
//   var currentIndexList = <RxInt>[].obs;
//   var isFavoriteList = <RxBool>[].obs;
//   var currentLocation = Rxn<Position>();
//   var isLocationAvailable = false.obs;
//   var roomLocations = <Map<String, dynamic>>[].obs;
//   var profileImages = <String, String?>{}.obs; // Cache for profile images
//   var distances = <double?>[].obs; // distances aligned with displayedRooms
//
//   final DatabaseReference _database = FirebaseDatabase.instance.ref().child('rooms');
//   final DatabaseReference _usersRef = FirebaseDatabase.instance.ref().child('users');
//   final DatabaseReference _userProfileRef = FirebaseDatabase.instance.ref().child('userprofile');
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   var _isActive = true.obs;
//   var locationSubscription;
//   var serviceStatusSubscription;
//
//   // Pagination settings
//   final int _limit = 6;           // pagination limit (6 items per batch)
//   int _lastIndex = 0;             // next batch starting index into roomsList
//   ScrollController scrollController = ScrollController();
//
//   // Existing pagination used earlier (kept for compatibility with some functions)
//   final int pageSize = 6; // kept but not used by new pagination
//   int page = 1;
//   bool noMoreData = false;
//   bool isLoadingMore = false;
//
//   @override
//   void onInit() {
//     super.onInit();
//
//     if (_isActive.value) {
//       Future.microtask(() async {
//         await _getCurrentLocationAndListen();
//         // await fetchRoomsAndLocations(); // MASTER fetch + setup pagination
//         _initDisplayedRoomsFromSortedMaster(); // prepare first page for UI
//       });
//
//       // Single, robust scroll listener for pagination
//       scrollController.addListener(() {
//         final threshold = 200.0;
//         if (!isMoreLoading.value &&
//             scrollController.position.pixels >=
//                 scrollController.position.maxScrollExtent - threshold) {
//           _loadNextBatchIntoDisplayed();
//         }
//       });
//
//       serviceStatusSubscription = Geolocator.getServiceStatusStream().listen((ServiceStatus status) async {
//         if (status == ServiceStatus.enabled) {
//           isLocationAvailable.value = true;
//           await _getCurrentLocationAndListen();
//           // await fetchRoomsAndLocations();
//           _resetDisplayedAndSync();
//           print('Abhishek bhai, location service enabled real-time');
//         } else {
//           isLocationAvailable.value = false;
//           currentLocation.value = null;
//           roomLocations.forEach((location) => location['distance'] = null);
//           roomLocations.refresh();
//           print('Abhishek bhai, location service disabled real-time');
//         }
//       });
//     }
//     updateUserProfileImage();
//   }
//
//   @override
//   void onReady() {
//     super.onReady();
//     resumeOperations();
//   }
//
//   @override
//   void onClose() {
//     locationSubscription?.cancel();
//     serviceStatusSubscription?.cancel();
//     scrollController.dispose();
//     super.onClose();
//   }
//
//   void pauseOperations() {
//     _isActive.value = false;
//     Get.log('Abhishek bhai, DashboardController operations paused');
//   }
//
//   void resumeOperations() {
//     _isActive.value = true;
//     // fetchRoomsAndLocations();
//     _resetDisplayedAndSync();
//     Get.log('Abhishek bhai, DashboardController operations resumed');
//   }
//
//   // -------------------------------
//   // Pagination helpers
//   // -------------------------------
//   void _initDisplayedRoomsFromSortedMaster() {
//     // called after roomsList (MASTER) is filled & sorted by distance
//     _lastIndex = 0;
//     displayedRooms.clear();
//     distances.clear();
//
//     _loadNextBatchIntoDisplayed();
//   }
//
//   void _resetDisplayedAndSync() {
//     // keep on first page after refetch
//     _lastIndex = 0;
//     displayedRooms.clear();
//     distances.clear();
//     currentIndexList.clear();
//     isFavoriteList.clear();
//     _syncAuxListsForDisplayed(); // will prepare auxiliaries for full master (roomsList)
//     _loadNextBatchIntoDisplayed();
//   }
//
//   // Future<void> _loadNextBatchIntoDisplayed() async {
//   //   if (isMoreLoading.value) return;
//   //   if (_lastIndex >= roomsList.length) return;
//   //
//   //   isMoreLoading.value = true;
//   //
//   //   // small delay to allow loader to be visible when user scrolls
//   //   await Future.delayed(const Duration(milliseconds: 300));
//   //
//   //   final start = _lastIndex;
//   //   final end = (_lastIndex + _limit) > roomsList.length ? roomsList.length : (_lastIndex + _limit);
//   //
//   //   final nextSlice = roomsList.sublist(start, end);
//   //
//   //   displayedRooms.addAll(nextSlice);
//   //
//   //   // update distances array aligned with displayedRooms (distance stored in roomsList as km)
//   //   final nextDistances = nextSlice.map<double?>((r) {
//   //     if (r.containsKey('distance') && r['distance'] != null) {
//   //       // ensure it's double (we keep distance as km in roomsList)
//   //       final d = r['distance'];
//   //       return d is double ? d : double.tryParse(d.toString());
//   //     }
//   //     return null;
//   //   }).toList();
//   //
//   //   print("🟡 Pagination triggered...");
//   //   print("➡️ Next start index: $nextSlice");
//   //   print("➡️ Adding rooms: ${nextSlice.length}");
//   //
//   //   distances.addAll(nextDistances);
//   //   distances.refresh();
//   //
//   //   _lastIndex = end;
//   //
//   //   // ensure auxiliary lists (favorites, carousel indices) are prepared for MASTER length
//   //   _syncAuxListsForDisplayed();
//   //
//   //   // if we've loaded all
//   //   if (_lastIndex >= roomsList.length) {
//   //     noMoreData = true;
//   //   }
//   //
//   //   isMoreLoading.value = false;
//   // }
//
//   Future<void> _loadNextBatchIntoDisplayed() async {
//     if (isMoreLoading.value) return;
//     if (_lastIndex >= roomsList.length) return;
//
//     isMoreLoading.value = true;
//
//     await Future.delayed(const Duration(milliseconds: 300));
//
//     final start = _lastIndex;
//     final end = (_lastIndex + _limit) > roomsList.length
//         ? roomsList.length
//         : (_lastIndex + _limit);
//
//     final nextSlice = roomsList.sublist(start, end);
//
//     displayedRooms.addAll(nextSlice);
//
//     final nextDistances = nextSlice.map<double?>((r) {
//       if (r.containsKey('distance') && r['distance'] != null) {
//         final d = r['distance'];
//         return d is double ? d : double.tryParse(d.toString());
//       }
//       return null;
//     }).toList();
//
//     print("🟡 Pagination triggered...");
//     print("➡️ Start Index: $start");
//     print("➡️ End Index: $end");
//     print("➡️ Rooms Loaded This Batch: ${nextSlice.length}");
//     print("➡️ Total Rooms Loaded Till Now: ${displayedRooms.length}");
//     print("------------------------------------------");
//
//     distances.addAll(nextDistances);
//     distances.refresh();
//
//     _lastIndex = end;
//
//     _syncAuxListsForDisplayed();
//
//     if (_lastIndex >= roomsList.length) {
//       noMoreData = true;
//       print("🚫 No more data to load.");
//     }
//
//     isMoreLoading.value = false;
//   }
//
//
//   // -------------------------------
//   // MASTER fetch + generate roomLocations + sort by distance
//   // -------------------------------
//   Future<void> fetchRoomsAndLocations() async {
//     if (!_isActive.value) {
//       Get.log('Abhishek bhai, skipping fetchRoomsAndLocations as controller is paused');
//       return;
//     }
//
//     try {
//       isLoading.value = true;
//
//       if (_auth.currentUser == null) {
//         print('Abhishek bhai, user not logged in, redirecting to login');
//         roomsList.clear();
//         displayedRooms.clear();
//         currentIndexList.clear();
//         isFavoriteList.clear();
//         roomLocations.clear();
//         distances.clear();
//         return;
//       }
//
//       print('Abhishek bhai, fetching all rooms (MASTER fetch)');
//       DataSnapshot snapshot = await _database.get();
//
//       // Clear master and display before refill
//       roomsList.clear();
//       currentIndexList.clear();
//       isFavoriteList.clear();
//       roomLocations.clear();
//       displayedRooms.clear();
//       distances.clear();
//
//       if (snapshot.exists && snapshot.value != null) {
//         Map<dynamic, dynamic> rooms = snapshot.value as Map<dynamic, dynamic>;
//         roomsList.assignAll(rooms.entries.map((entry) {
//           Map<String, dynamic> roomData = Map<String, dynamic>.from(entry.value);
//           roomData['roomId'] = entry.key;
//           return roomData;
//         }).toList());
//
//         // Prepare aux lists for master
//         currentIndexList.assignAll(List.generate(roomsList.length, (_) => 0.obs));
//         isFavoriteList.assignAll(List.generate(roomsList.length, (_) => false.obs));
//
//         await fetchFavorites();
//
//         // Build roomLocations (geocode addresses) — same logic as before
//         Map<String, Map<String, dynamic>> addressCache = {};
//         List<Map<String, dynamic>> newRoomLocations = [];
//
//         for (var room in roomsList) {
//           String roomId = room['roomId'];
//           String address = room['address']?.toString() ?? '';
//
//           if (address.isEmpty || _isInvalidAddress(address)) {
//             newRoomLocations.add({
//               'roomId': roomId,
//               'address': address,
//               'latitude': null,
//               'longitude': null,
//               'distance': null,
//             });
//             continue;
//           }
//
//           Map<String, dynamic>? cachedLocation = addressCache[address];
//           if (cachedLocation != null) {
//             newRoomLocations.add(cachedLocation);
//             continue;
//           }
//
//           try {
//             String formattedAddress = _formatAddress(address);
//             List<Location> locations = await locationFromAddress(formattedAddress);
//
//             if (locations.isNotEmpty) {
//               Location location = locations.first;
//               double latitude = location.latitude;
//               double longitude = location.longitude;
//
//               double? distanceInKm;
//               if (isLocationAvailable.value && currentLocation.value != null) {
//                 double distanceInMeters = Geolocator.distanceBetween(
//                   currentLocation.value!.latitude,
//                   currentLocation.value!.longitude,
//                   latitude,
//                   longitude,
//                 );
//                 distanceInKm = distanceInMeters / 1000;
//               }
//
//               var locationData = {
//                 'roomId': roomId,
//                 'address': address,
//                 'latitude': latitude,
//                 'longitude': longitude,
//                 'distance': distanceInKm,
//               };
//               newRoomLocations.add(locationData);
//               addressCache[address] = locationData;
//             } else {
//               newRoomLocations.add({
//                 'roomId': roomId,
//                 'address': address,
//                 'latitude': null,
//                 'longitude': null,
//                 'distance': null,
//               });
//             }
//           } catch (e) {
//             newRoomLocations.add({
//               'roomId': roomId,
//               'address': address,
//               'latitude': null,
//               'longitude': null,
//               'distance': null,
//             });
//           }
//         }
//
//         roomLocations.assignAll(newRoomLocations);
//
//         // Now update roomsList entries with distance (in km) taken from roomLocations
//         for (var i = 0; i < roomsList.length; i++) {
//           final rid = roomsList[i]['roomId'];
//           final loc = roomLocations.firstWhere((l) => l['roomId'] == rid, orElse: () => {});
//           if (loc.isNotEmpty && loc['distance'] != null) {
//             roomsList[i]['distance'] = loc['distance']; // already in km
//           } else {
//             roomsList[i]['distance'] = null;
//           }
//         }
//
//         print("🟢 Firebase se total rooms mile: ${rooms.length}");
//
//         // Sort master list by distance (nulls to end)
//         roomsList.sort((a, b) {
//           double da = a['distance'] == null ? double.infinity : (a['distance'] as double);
//           double db = b['distance'] == null ? double.infinity : (b['distance'] as double);
//           return da.compareTo(db);
//         });
//
//         // After sorting, reset displayedRooms pagination (first page)
//         _initDisplayedRoomsFromSortedMaster();
//
//         print('Abhishek bhai, fetched ${roomsList.length} rooms with ${roomLocations.length} locations (MASTER)');
//       } else {
//         print('Abhishek bhai, no rooms found in database');
//       }
//     } catch (e) {
//       print('Abhishek bhai, error in fetchRoomsAndLocations: $e');
//       Get.snackbar('Error', 'Abhishek bhai, failed to fetch data: $e');
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   bool _isInvalidAddress(String address) {
//     RegExp invalidPattern = RegExp(r'^\d+[/-]\d+$');
//     return invalidPattern.hasMatch(address.trim());
//   }
//
//   String _formatAddress(String address) {
//     if (_isInvalidAddress(address)) {
//       return "$address, Delhi, India";
//     }
//     return address;
//   }
//
//   // -------------------------------
//   // Location & Live updates
//   // -------------------------------
//   Future<void> _getCurrentLocationAndListen() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       isLocationAvailable.value = false;
//       roomLocations.forEach((location) => location['distance'] = null);
//       roomLocations.refresh();
//       print('Abhishek bhai, location service off hai, distances clear kar diya');
//       return;
//     }
//
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.deniedForever) {
//         isLocationAvailable.value = false;
//         roomLocations.forEach((location) => location['distance'] = null);
//         roomLocations.refresh();
//         print('Abhishek bhai, permission permanently denied');
//         return;
//       }
//       if (permission != LocationPermission.whileInUse &&
//           permission != LocationPermission.always) {
//         isLocationAvailable.value = false;
//         roomLocations.forEach((location) => location['distance'] = null);
//         roomLocations.refresh();
//         print('Abhishek bhai, permission denied');
//         return;
//       }
//     }
//
//     try {
//       currentLocation.value = await Geolocator.getCurrentPosition(
//           desiredAccuracy: LocationAccuracy.high);
//       isLocationAvailable.value = true;
//       _updateDistances();
//       print('Abhishek bhai, initial location mil gayi: ${currentLocation.value}');
//     } catch (e) {
//       print('Abhishek bhai, location fetch error: $e');
//       isLocationAvailable.value = false;
//       roomLocations.forEach((location) => location['distance'] = null);
//       roomLocations.refresh();
//     }
//
//     locationSubscription?.cancel();
//     locationSubscription = Geolocator.getPositionStream(
//       locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, distanceFilter: 10),
//     ).listen((Position position) {
//       currentLocation.value = position;
//       isLocationAvailable.value = true;
//       _updateDistances();
//       print('Abhishek bhai, location updated real-time: $position');
//     }, onError: (error) {
//       print('Abhishek bhai, position stream error: $error');
//       isLocationAvailable.value = false;
//       roomLocations.forEach((location) => location['distance'] = null);
//       roomLocations.refresh();
//     });
//   }
//
//   void _updateDistances() {
//     if (!isLocationAvailable.value || currentLocation.value == null) {
//       for (var location in roomLocations) {
//         location['distance'] = null;
//       }
//       roomLocations.refresh();
//       // Clear displayed distances too
//       distances.assignAll(List.generate(displayedRooms.length, (_) => null));
//       distances.refresh();
//       return;
//     }
//
//     for (var location in roomLocations) {
//       if (location['latitude'] != null && location['longitude'] != null) {
//         double distanceInMeters = Geolocator.distanceBetween(
//           currentLocation.value!.latitude,
//           currentLocation.value!.longitude,
//           location['latitude'],
//           location['longitude'],
//         );
//         location['distance'] = distanceInMeters / 1000; // store km
//       } else {
//         location['distance'] = null;
//       }
//     }
//     roomLocations.refresh();
//
//     // Update roomsList distances to reflect new location and resort
//     for (var i = 0; i < roomsList.length; i++) {
//       final rid = roomsList[i]['roomId'];
//       final loc = roomLocations.firstWhere((l) => l['roomId'] == rid, orElse: () => {});
//       if (loc.isNotEmpty && loc['distance'] != null) {
//         roomsList[i]['distance'] = loc['distance'];
//       } else {
//         roomsList[i]['distance'] = null;
//       }
//     }
//
//     // sort by distance again and rebuild displayed slice from start
//     roomsList.sort((a, b) {
//       double da = a['distance'] == null ? double.infinity : (a['distance'] as double);
//       double db = b['distance'] == null ? double.infinity : (b['distance'] as double);
//       return da.compareTo(db);
//     });
//
//     // Rebuild display from start so pagination shows nearest first
//     _initDisplayedRoomsFromSortedMaster();
//   }
//
//   // -------------------------------
//   // Auxiliary helpers
//   // -------------------------------
//   void _syncAuxListsForDisplayed() {
//     // Ensure master aux lists are at least as long as roomsList (so indices match)
//     if (currentIndexList.length < roomsList.length) {
//       final toAdd = roomsList.length - currentIndexList.length;
//       for (int i = 0; i < toAdd; i++) {
//         currentIndexList.add(0.obs);
//       }
//     }
//     if (isFavoriteList.length < roomsList.length) {
//       final toAdd = roomsList.length - isFavoriteList.length;
//       for (int i = 0; i < toAdd; i++) {
//         isFavoriteList.add(false.obs);
//       }
//     }
//
//     currentIndexList.refresh();
//     isFavoriteList.refresh();
//     displayedRooms.refresh();
//   }
//
//   // -------------------------------
//   // The rest of your functions (unchanged)
//   // -------------------------------
//   Future<void> updateUserProfileImage() async {
//     if (!_isActive.value) {
//       Get.log('Abhishek bhai, skipping updateUserProfileImage as controller is paused');
//       return;
//     }
//
//     try {
//       if (_auth.currentUser == null) {
//         print('Abhishek bhai, user not logged in, skipping profile image update');
//         return;
//       }
//
//       final userId = _auth.currentUser!.uid;
//       final profileImageUrl = _auth.currentUser!.photoURL;
//
//       if (profileImageUrl != null) {
//         await _usersRef.child(userId).child('profileImage').set(profileImageUrl);
//         profileImages[userId] = profileImageUrl;
//         print('Abhishek bhai, updated profile image for user $userId: $profileImageUrl');
//       } else {
//         print('Abhishek bhai, no profile image found in Google Auth for user $userId');
//       }
//     } catch (e) {
//       print('Abhishek bhai, error updating profile image: $e');
//     }
//   }
//
//   Future<String?> getUserContactNumber(String? userId) async {
//     if (!_isActive.value) {
//       Get.log('Abhishek bhai, skipping getUserContactNumber as controller is paused');
//       return 'N/A';
//     }
//
//     try {
//       if (userId == null || userId.isEmpty) {
//         print('Abhishek bhai, userId null ya khali hai');
//         return 'N/A';
//       }
//
//       DataSnapshot snapshot =
//       await _usersRef.child(userId).child('contactNumber').get();
//       if (snapshot.exists && snapshot.value != null) {
//         String contactNumber = snapshot.value as String;
//         print('Abhishek bhai, user $userId ka contact number: $contactNumber');
//         return contactNumber;
//       }
//       print('Abhishek bhai, user $userId ka contact number nahi mila');
//       return 'N/A';
//     } catch (e) {
//       print('Abhishek bhai, contact number fetch karne mein error: $e');
//       return 'N/A';
//     }
//   }
//
//   Future<String?> getUserName(String? userId) async {
//     if (!_isActive.value) {
//       Get.log('Abhishek bhai, skipping getUserName as controller is paused');
//       return null;
//     }
//
//     try {
//       if (userId == null || userId.isEmpty) {
//         print('Abhishek bhai, userId null ya khali hai for getUserName');
//         return null;
//       }
//
//       DataSnapshot snapshot =
//       await _userProfileRef.child(userId).child('name').get();
//       if (snapshot.exists && snapshot.value != null) {
//         String name = snapshot.value as String;
//         print('Abhishek bhai, user $userId ka name: $name');
//         return name;
//       }
//       print('Abhishek bhai, user $userId ka name nahi mila');
//       return null;
//     } catch (e) {
//       print('Abhishek bhai, error fetching name for user $userId: $e');
//       return null;
//     }
//   }
//
//   Future<void> fetchFavorites() async {
//     if (!_isActive.value) {
//       Get.log('Abhishek bhai, skipping fetchFavorites as controller is paused');
//       return;
//     }
//
//     try {
//       if (_auth.currentUser == null) return;
//
//       final userId = _auth.currentUser!.uid;
//       final favoritesRef = _usersRef.child(userId).child('favorites');
//       DataSnapshot snapshot = await favoritesRef.get();
//
//       if (snapshot.exists && snapshot.value != null) {
//         Map<dynamic, dynamic> favorites = snapshot.value as Map<dynamic, dynamic>;
//         for (int i = 0; i < roomsList.length; i++) {
//           var roomId = roomsList[i]['roomId'];
//           isFavoriteList[i].value = favorites.containsKey(roomId);
//         }
//       }
//     } catch (e) {
//       print('Abhishek bhai, error fetching favorites: $e');
//       Get.snackbar('Error', 'Abhishek bhai, failed to fetch favorites: $e');
//     }
//   }
//
//   Future<void> toggleFavorite(int index) async {
//     if (!_isActive.value) {
//       Get.log('Abhishek bhai, skipping toggleFavorite as controller is paused');
//       return;
//     }
//
//     try {
//       if (_auth.currentUser == null) {
//         Get.toNamed(RMNavigation.loging);
//         return;
//       }
//
//       // index here is index inside displayedRooms
//       final masterIndex = roomsList.indexWhere((r) => r['roomId'] == displayedRooms[index]['roomId']);
//       if (masterIndex == -1) return;
//
//       final userId = _auth.currentUser!.uid;
//       final roomId = roomsList[masterIndex]['roomId'];
//       final favoritesRef = _usersRef.child(userId).child('favorites').child(roomId);
//
//       if (isFavoriteList[masterIndex].value) {
//         await favoritesRef.remove();
//         isFavoriteList[masterIndex].value = false;
//         print('Abhishek bhai, removed room $roomId from favorites');
//       } else {
//         await favoritesRef.set(true);
//         isFavoriteList[masterIndex].value = true;
//         print('Abhishek bhai, added room $roomId to favorites');
//       }
//     } catch (e) {
//       print('Abhishek bhai, error toggling favorite: $e');
//       Get.snackbar('Error', 'Abhishek bhai, failed to update favorite: $e');
//     }
//   }
//
//   Future<Map<String, dynamic>> getRoomById(String roomId) async {
//     if (!_isActive.value) {
//       Get.log('Abhishek bhai, skipping getRoomById as controller is paused');
//       return <String, dynamic>{};
//     }
//
//     try {
//       var room = roomsList.firstWhere(
//             (r) => r['roomId'] == roomId,
//         orElse: () => <String, dynamic>{},
//       );
//       if (room.isNotEmpty) {
//         print('Abhishek bhai, room $roomId found in roomsList: $room');
//         return room;
//       }
//
//       DataSnapshot snapshot = await _database.child(roomId).get();
//       if (snapshot.exists && snapshot.value != null) {
//         Map<String, dynamic> roomData =
//         Map<String, dynamic>.from(snapshot.value as Map);
//         roomData['roomId'] = roomId;
//         roomsList.add(roomData);
//         isFavoriteList.add(false.obs);
//         currentIndexList.add(0.obs);
//         await fetchFavorites();
//         print('Abhishek bhai, room $roomId fetched from Firebase: $roomData');
//         return roomData;
//       }
//       print('Abhishek bhai, room $roomId not found in Firebase');
//       return <String, dynamic>{};
//     } catch (e) {
//       print('Abhishek bhai, error fetching room $roomId: $e');
//       return <String, dynamic>{};
//     }
//   }
//
//   Future<String?> getUserProfileImage(String? userId) async {
//     if (!_isActive.value) {
//       Get.log('Abhishek bhai, skipping getUserProfileImage as controller is paused');
//       return null;
//     }
//
//     try {
//       if (userId == null || userId.isEmpty) {
//         print('Abhishek bhai, userId is null or empty');
//         return null;
//       }
//
//       if (profileImages.containsKey(userId)) {
//         print('Abhishek bhai, returning cached profile image for user $userId');
//         return profileImages[userId];
//       }
//
//       DataSnapshot snapshot =
//       await _usersRef.child(userId).child('profileImage').get();
//       if (snapshot.exists && snapshot.value != null) {
//         String profileImage = snapshot.value as String;
//         profileImages[userId] = profileImage;
//         print('Abhishek bhai, profile image for user $userId: $profileImage');
//         return profileImage;
//       }
//       print('Abhishek bhai, no profile image found for user $userId');
//       return null;
//     } catch (e) {
//       print('Abhishek bhai, error fetching profile image for user $userId: $e');
//       return null;
//     }
//   }
//
//   Future<Map<String, double>> getLatLongFromAddress(String address) async {
//     if (!_isActive.value) {
//       Get.log('Abhishek bhai, skipping getLatLongFromAddress as controller is paused');
//       return {'latitude': 0.0, 'longitude': 0.0};
//     }
//
//     try {
//       print('Abhishek bhai, address se lat-long nikal raha hoon: $address');
//       List<Location> locations = await locationFromAddress(address);
//       if (locations.isNotEmpty) {
//         double latitude = locations.first.latitude;
//         double longitude = locations.first.longitude;
//         print(
//             'Abhishek bhai, lat-long mil gaya - Lat: $latitude, Long: $longitude');
//         return {'latitude': latitude, 'longitude': longitude};
//       } else {
//         print('Abhishek bhai, address ke liye lat-long nahi mila: $address');
//         return {'latitude': 0.0, 'longitude': 0.0};
//       }
//     } catch (e) {
//       print('Abhishek bhai, lat-long fetch karne mein error: $e');
//       return {'latitude': 0.0, 'longitude': 0.0};
//     }
//   }
//
//   Future<void> openGoogleMapsRoute(
//       double destinationLat, double destinationLng) async {
//     if (!_isActive.value) {
//       Get.log('Abhishek bhai, skipping openGoogleMapsRoute as controller is paused');
//       return;
//     }
//
//     try {
//       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) {
//         Get.snackbar("Error", "Location services are disabled.");
//         return;
//       }
//
//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied) {
//         permission = await Geolocator.requestPermission();
//         if (permission != LocationPermission.whileInUse &&
//             permission != LocationPermission.always) {
//           Get.snackbar("Error", "Location permission denied.");
//           return;
//         }
//       }
//
//       Position currentLocation;
//       try {
//         currentLocation = await Geolocator.getCurrentPosition(
//           desiredAccuracy: LocationAccuracy.high,
//         );
//       } catch (e) {
//         Get.snackbar("Error", "Failed to get current location: $e");
//         return;
//       }
//
//       final String googleMapsUrl =
//           "google.navigation:q=$destinationLat,$destinationLng&mode=d";
//       final Uri uri = Uri.parse(googleMapsUrl);
//       if (await canLaunchUrl(uri)) {
//         await launchUrl(uri, mode: LaunchMode.externalApplication);
//       } else {
//         final String fallbackUrl =
//             "https://www.google.com/maps/dir/?api=1&destination=$destinationLat,$destinationLng";
//         final Uri fallbackUri = Uri.parse(fallbackUrl);
//         if (await canLaunchUrl(fallbackUri)) {
//           await launchUrl(fallbackUri);
//         } else {
//           print("Abhishek:- print lat long $destinationLat,$destinationLng");
//           Get.snackbar("Error", "Could not open Google Maps.");
//         }
//       }
//     } catch (e) {
//       Get.snackbar("Error", "An error occurred: $e");
//     }
//   }
//
//   Future<void> refreshData() async {
//     await fetchRoomsAndLocations();
//     print('Abhishek bhai, data refreshed on tab change or pull');
//   }
// }

