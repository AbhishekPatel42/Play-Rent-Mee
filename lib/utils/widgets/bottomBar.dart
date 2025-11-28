import 'package:abhishek/utils/helper/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../Screens/view/Dashboard.dart';
import '../../Screens/view/favirate_screen.dart';
import '../../Screens/view/owner/add_room_screen.dart';
import '../../Screens/view/owner/my_room_list_screen.dart';
import '../../Screens/view/setting_screen.dart';
import '../../constanc/play_update_checker.dart';
import '../colors_screen.dart';
import '../helper/roles_screen.dart';

class bottomTabBarCurrect extends StatefulWidget {
  const bottomTabBarCurrect({Key? key}) : super(key: key);

  @override
  State<bottomTabBarCurrect> createState() => _bottomTabBarCurrectState();
}

class _bottomTabBarCurrectState extends State<bottomTabBarCurrect> {
  int _selectedIndex = 0;
  String? role;

  @override
  void initState() {
    super.initState();

    /// 🟢 Get user role
    RoleService.getUserRole().then((value) {
      setState(() {
        role = value;
      });
      print("Abhi:- get user role : --> $role");
    });

    /// 🟡 Check app update after frame render
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //   await checkAppVersion(Get.context);
    // });
  }

  /// 🟢 Role ke according pages define
  List<Widget> _getPages() {
    if (role == 'rental') {
      // Rental user → 3 pages only
      return [
        DashboardPage(),   // index 0 → Home
        FavoriteScreen(),  // index 1 → Favorites
        SettingScreen(),   // index 2 → Settings
      ];
    } else {
      // Owner user → 5 pages
      return [
        DashboardPage(),    // index 0 → Home
        FavoriteScreen(),   // index 1 → Favorites
        AddRoomsScreens(),  // index 2 → Add Room
        MyRoomListPage(),   // index 3 → My Rooms
        SettingScreen(),    // index 4 → Settings
      ];
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      systemNavigationBarColor: ColorsClass.primaryColor,
      systemNavigationBarIconBrightness: Brightness.light,
    ));

    final pages = _getPages();

    // 🟡 Agar role abhi load nahi hua hai to loader dikha do
    if (role == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: CustomBottomBar(
        role: role,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}

class CustomBottomBar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;
  final String? role;

  const CustomBottomBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
    this.role,
  }) : super(key: key);

  @override
  State<CustomBottomBar> createState() => _CustomBottomBarState();
}

class _CustomBottomBarState extends State<CustomBottomBar> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    print("Abhi:- get role ${widget.role}");

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      systemNavigationBarColor: ColorsClass.primaryColor,
      systemNavigationBarIconBrightness: Brightness.light,
    ));

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(15),
        topRight: Radius.circular(15),
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: widget.currentIndex,
        onTap: widget.onTap,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.white,
        backgroundColor: ColorsClass.primaryColor,
        showUnselectedLabels: true,

        // 🟢 Role ke according items dikhane ka correct logic
        items: widget.role == 'rental'
            ? [
          _buildNavItem(RMAssets.bottomhome, "Home", 0, widget.currentIndex, height),
          _buildNavItem(RMAssets.bottomfavriate, "Favorites", 1, widget.currentIndex, height),
          _buildNavItem(RMAssets.bottomstting, "Settings", 2, widget.currentIndex, height),
        ]
            : [
          _buildNavItem(RMAssets.bottomhome, "Home", 0, widget.currentIndex, height),
          _buildNavItem(RMAssets.bottomfavriate, "Favorites", 1, widget.currentIndex, height),
          _buildNavItem(RMAssets.bottomaddrooms, "Add Room", 2, widget.currentIndex, height),
          _buildNavItem(RMAssets.myroombottombar1, "My Rooms", 3, widget.currentIndex, height),
          _buildNavItem(RMAssets.bottomstting, "Settings", 4, widget.currentIndex, height),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(
      String asset, String label, int index, int currentIndex, double height) {
    final bool isSelected = index == currentIndex;

    return BottomNavigationBarItem(
      icon: Container(
        padding: const EdgeInsets.all(6),
        decoration: isSelected
            ? const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
        )
            : null,
        child: Image.asset(
          asset,
          scale: height * 0.03,
          color: isSelected ? Colors.black : Colors.white,
        ),
      ),
      label: label,
    );
  }
}
