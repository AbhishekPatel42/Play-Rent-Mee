import 'package:abhishek/Screens/view/notification_screen.dart';
import 'package:abhishek/Screens/view/search_screen.dart';
import 'package:abhishek/utils/colors_screen.dart';
import 'package:abhishek/utils/widgets/text_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
// import 'package:rentme/Screens/view/notification_screen.dart';
// import 'package:rentme/Screens/view/search_screen.dart';
// import 'package:rentme/utils/widgets/text_screen.dart';
// import 'package:rentme/utils/colors_screen.dart';

class RMAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final ledin;

  const RMAppbar({
    Key? key,
    required this.title,
    required this.ledin,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: ledin,
      centerTitle: true,
      title: RMText(
        title,
        fontSize: 20,
        color: ColorsClass.primaryColor,
      ),
      backgroundColor: Colors.white, // Optional: Adjust background color
      elevation: 1, // Optional: Add a slight shadow
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class RMhomeAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final ledin;

  const RMhomeAppbar({
    Key? key,
    required this.title,
    required this.ledin,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actions: [
        InkWell(
          onTap: () {
            Get.to(SearchPage());
          },
          child: CircleAvatar(
            radius: 17,
            child: Icon(
              Icons.search,
              color: Colors.black,
            ),
          ),
        ),
        SizedBox(
          width: 6,
        ),
        GestureDetector(
          onTap: () {
            Get.to(NotificationPage());
          },
          child: CircleAvatar(
            radius: 17,
           child:  Icon(
            Icons.notifications,
            color: Colors.black,
          ),),
        ),
        SizedBox(
          width: 9,
        ),
      ],
      automaticallyImplyLeading: ledin,
      title: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 80.0),
          child: RMText(
            title, // Dynamically use the provided title
            fontSize: 20,
            color: ColorsClass.primaryColor,
          ),
        ),
      ),
      backgroundColor: Colors.white, // Optional: Adjust background color
      elevation: 1, // Optional: Add a slight shadow
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class CustomStatusbar extends StatelessWidget {
  final Widget child;
  const CustomStatusbar({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.light,
            systemNavigationBarColor: ColorsClass.gray),
        child: child);
  }
}
