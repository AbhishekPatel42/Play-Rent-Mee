import 'package:abhishek/Screens/authPages/login_screens.dart';
import 'package:abhishek/Screens/authPages/splash_screen.dart';
import 'package:abhishek/Screens/view/Home_Page.dart';
// import 'package:abhishek/Screens/view/rental/add_room_screen.dart';
import 'package:abhishek/Screens/view/favirate_screen.dart';
import 'package:abhishek/Screens/view/search_screen.dart';
import 'package:abhishek/Screens/view/welcom_screen.dart';
// import 'package:abhishek/utils/widgets/bottomBar.dart';
import 'package:get/get.dart';

import '../../Screens/authPages/otp_screen.dart';
import '../../Screens/view/owner/add_room_screen.dart';
import '../../testingfile.dart';
import '../widgets/bottomBar.dart';

class RMNavigation {
  static const splash = '/splash';
  static const search = '/search';
  static const bottomBar = '/bottomBar';
  //static const home = '/home';
  static const welcompage = '/welcompage';
  static const loging = '/login';
  static const addroms = '/addrooms';
  static const favirate = '/favirate';
  static const welcome = '/welcome';
  static const otpscreen = '/OtpVerificationScreen';
  static final routes = [
    GetPage(
      name: splash,
      page: () => SplashScreen(),
    ),
    GetPage(
      name: search,
      page: () => const SearchPage(),
    ),
    GetPage(
      name: bottomBar,
      page: () => bottomTabBarCurrect(),
      // page: () => BottomTabBarCurrect(),
    ),
    // GetPage(
    //   name: home,
    //   page: () => HomePage(),
    // ),
    GetPage(
      name: welcome,
      page: () => WelcomePage(),
    ),
    GetPage(
      name: loging,
      page: () => LoginScreen(),
    ),
    GetPage(
      name: addroms,
      page: () => AddRoomsScreens(),
    ),
    GetPage(
      name: favirate,
      page: () => FavoriteScreen(),
    ),
    // GetPage(
    //   name: otpscreen,
    //   page: () => OtpVerificationScreen(phoneNumber: '', verificationId: '',),
    // ),
  ];
}
