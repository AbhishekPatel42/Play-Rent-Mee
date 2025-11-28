import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abhishek/utils/widgets/AppBar.dart';
import 'package:shimmer/shimmer.dart';
import 'package:firebase_database/firebase_database.dart';
import '../../constanc/notification_services.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final NotificationController controller = Get.put(NotificationController());

    return Scaffold(
      appBar: RMAppbar(title: "Notifications", ledin: true),
      body: Obx(() {
        if (controller.isLoading.value) {
          return _buildShimmerList();
        }

        if (controller.notifications.isEmpty) {
          return _emptyState();
        }

        return NotificationListener<ScrollNotification>(
          onNotification: (scrollInfo) {
            if (!controller.isLoadingMore.value &&
                scrollInfo.metrics.pixels ==
                    scrollInfo.metrics.maxScrollExtent) {
              controller.loadMore();
            }
            return false;
          },

          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: controller.notifications.length,
            itemBuilder: (context, index) {
              final notification = controller.notifications[index];
              final bool isRead = notification['read'] ?? false;

              return Dismissible(
                key: Key(notification['id']),
                direction: DismissDirection.endToStart,
                background: Container(
                  padding: const EdgeInsets.only(right: 20),
                  alignment: Alignment.centerRight,
                  decoration: BoxDecoration(
                    color: Colors.red.shade400,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.delete, color: Colors.white, size: 30),
                ),

                confirmDismiss: (direction) async {
                  return await _deleteConfirm(context);
                },

                onDismissed: (direction) {
                  controller.deleteNotification(notification['id']);
                },

                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: isRead ? Colors.white : Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.07),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    title: Text(
                      notification['title'] ?? 'No Title',
                      style: TextStyle(
                        fontWeight: isRead ? FontWeight.bold : FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notification['body'] ?? '',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 5),
                          // Text(
                          //   controller.formatDate(notification['timestamp']),
                          //   style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                          // ),
                          Text(
                            controller.formatDateTime(notification['timestamp']),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    trailing: isRead
                        ? null
                        : Container(
                      height: 10,
                      width: 10,
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                    ),

                    onTap: () {
                      controller.markAsRead(notification['id']);

                      if (notification['roomId'] != null &&
                          notification['roomId'] != "") {
                        NotificationService.navigateToDetailScreen(notification['roomId']);
                      } else {
                        Get.snackbar("Error", "RoomId not found");
                      }
                    },
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }

  /*Future<bool> _deleteConfirm(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Notification?"),
        content: const Text("This notification will be removed permanently."),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text("Cancel")),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text("Delete")),
        ],
      ),
    );
  }*/

  Future<bool> _deleteConfirm(BuildContext context) async {
    return await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              // ❗ TOP ICON
              Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.red.withOpacity(0.15),
                ),
                child: Icon(Icons.delete_forever, color: Colors.red, size: 32),
              ),

              SizedBox(height: 16),

              // 🔥 TITLE
              Text(
                "Delete Notification?",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),

              // 📝 SUB MESSAGE
              Text(
                "This action cannot be undone.\nDo you want to permanently remove this notification?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
              ),

              SizedBox(height: 24),

              Row(
                children: [

                  // ❌ CANCEL
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey.shade400),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: EdgeInsets.symmetric(vertical: 11),
                      ),
                      onPressed: () => Navigator.pop(context, false),
                      child: Text("Cancel", style: TextStyle(color: Colors.black)),
                    ),
                  ),

                  SizedBox(width: 12),

                  // 🗑 DELETE
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade500,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: EdgeInsets.symmetric(vertical: 12),
                        elevation: 1,
                      ),
                      onPressed: () => Navigator.pop(context, true),
                      child: Text("Delete", style: TextStyle(color: Colors.white, fontSize: 15)),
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


  Widget _buildShimmerList() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: 6,
      itemBuilder: (_, __) => Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/setting/nonotification1.png", scale: 2.5),
          const SizedBox(height: 12),
          const Text(
            "No Notifications Yet",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class NotificationController extends GetxController {
  var notifications = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  int limit = 10;
  var lastKey = "";
  var isLoadingMore = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
    autoDeleteOldNotifications();
  }

  // ---------------- FETCH WITH PAGINATION --------------------
  void fetchNotifications() async {
    try {
      isLoading.value = true;
      notifications.clear();

      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        Query query = FirebaseDatabase.instance
            .ref("notifications/${user.uid}")
            .orderByKey()
            .limitToLast(limit);

        query.onValue.listen((event) {
          notifications.clear();

          if (event.snapshot.value != null) {
            Map data = event.snapshot.value as Map;

            data.forEach((key, value) {
              var n = Map<String, dynamic>.from(value);
              n['id'] = key;
              notifications.add(n);
            });

            notifications.sort((a, b) => b['timestamp'].compareTo(a['timestamp']));

            if (notifications.isNotEmpty) {
              lastKey = notifications.last['id'];
            }
          }
        });
      }
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- LOAD MORE --------------------
  void loadMore() async {
    if (lastKey == "" || isLoadingMore.value) return;

    isLoadingMore.value = true;
    User? user = FirebaseAuth.instance.currentUser;

    Query query = FirebaseDatabase.instance
        .ref("notifications/${user?.uid}")
        .orderByKey()
        .endBefore(lastKey)
        .limitToLast(limit);

    DataSnapshot snapshot = await query.get();

    if (snapshot.value != null) {
      Map data = snapshot.value as Map;

      data.forEach((key, value) {
        var n = Map<String, dynamic>.from(value);
        n['id'] = key;
        notifications.add(n);
      });

      notifications.sort((a, b) => b['timestamp'].compareTo(a['timestamp']));

      if (notifications.isNotEmpty) {
        lastKey = notifications.last['id'];
      }
    }

    isLoadingMore.value = false;
  }

  // ---------------- DELETE SINGLE --------------------
  void deleteNotification(String id) {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      FirebaseDatabase.instance.ref("notifications/${user.uid}/$id").remove();
      notifications.removeWhere((item) => item['id'] == id);
    }
  }

  // ---------------- MARK AS READ --------------------
  void markAsRead(String id) {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      FirebaseDatabase.instance
          .ref('notifications/${user.uid}/$id')
          .update({'read': true});
    }
  }

  // ---------------- AUTO DELETE 15 DAYS OLD --------------------
  void autoDeleteOldNotifications() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    DatabaseReference ref =
    FirebaseDatabase.instance.ref('notifications/${user.uid}');

    DataSnapshot snapshot = await ref.get();
    if (snapshot.value == null) return;

    Map data = snapshot.value as Map;

    final now = DateTime.now();

    data.forEach((key, value) {
      String timestamp = value['timestamp'] ?? "";
      if (timestamp.length >= 10) {
        DateTime date = DateTime.parse(timestamp.substring(0, 10));
        if (now.difference(date).inDays > 30) {
          ref.child(key).remove();
        }
      }
    });
  }

  // ---------------- FORMAT DATE --------------------
  String formatDateTime(String timestamp) {
    try {
      DateTime dt = DateTime.parse(timestamp);

      String time = TimeOfDay.fromDateTime(dt).format(Get.context!);
      String date = "${dt.month}-${dt.day}-${dt.year}";

      return "$time • $date";
    } catch (e) {
      return timestamp;
    }
  }

}
