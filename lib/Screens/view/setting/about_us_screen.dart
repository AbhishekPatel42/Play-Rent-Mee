// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import '../../../utils/widgets/AppBar.dart';
// import 'common_screen.dart';
//
// class AboutUsScreen extends StatefulWidget {
//   const AboutUsScreen({super.key});
//
//   @override
//   State<AboutUsScreen> createState() => _AboutUsScreenState();
// }
//
// class _AboutUsScreenState extends State<AboutUsScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         backgroundColor: Colors.white,
//         appBar: RMAppbar(title: "About us", ledin: true),
//         body: Center(
//           child: Text("About Us (for Rent Me App)
//               Welcome to Rent Me – Your Smart Room Rental Partner!
//
//               At Rent Me, we aim to make room hunting and renting simple, fast, and stress-free.
//               Our platform connects room owners with tenants in just a few clicks.
//
//               Whether you are:
//
//               A student searching for a hostel or PG,
//
//               A working professional looking for a budget room near your office,
//
//               Or a family in need of a comfortable flat,
//
//               👉 Rent Me helps you find the perfect place near your location.
//
//               For owners, Rent Me offers an easy way to list rooms with photos, rent details, and location so that genuine tenants can reach you directly.
//
//               ✨ Why Choose Rent Me?
//
//               📍 Location-based search for nearby rooms
//
//               🏠 Easy room listing for owners
//
//               🔎 Smart filters (price, distance, type)
//
//           🔒 Secure and trusted platform
//
//             ⚡ Fast, simple, and user-friendly
//
//         Our mission is simple:
//         👉 To bridge the gap between owners and tenants with trust, transparency, and technology."),
//         )
//         );
//   }
// }
//
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import '../../../utils/widgets/AppBar.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  // Yeh HTML string directly tumhare screen me render hogi
  final String aboutUsHtml = """
  <h2 style="color:#1E88E5;">About Us (for Rent Me App)</h2>
  <p>Welcome to <b>Rent Me</b> – Your Smart Room Rental Partner!</p>
  
  <p>At Rent Me, we aim to make room hunting and renting <b>simple, fast, and stress-free</b>. 
  Our platform connects room owners with tenants in just a few clicks.</p>
  
  <h3>✨ Why Choose Rent Me?</h3>
  <ul>
    <li>📍 Location-based search for nearby rooms</li>
    <li>🏠 Easy room listing for owners</li>
    <li>🔎 Smart filters (price, distance, type)</li>
    <li>🔒 Secure and trusted platform</li>
    <li>⚡ Fast, simple, and user-friendly</li>
  </ul>

  <p><b>Our mission is simple:</b><br>
  👉 To bridge the gap between owners and tenants with <b>trust, transparency, and technology</b>.</p>
  """;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: RMAppbar(title: "About Us", ledin: true,),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Html(data: aboutUsHtml),
      ),
    );
  }
}

class HungerContainer extends StatelessWidget {
  final Widget child;

  const HungerContainer({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    Brightness invertedBrightness = colorScheme.brightness == Brightness.light
        ? Brightness.dark
        : Brightness.light;

    return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
            systemNavigationBarColor: Colors.transparent,
            statusBarColor: Colors.transparent,
            systemNavigationBarIconBrightness: invertedBrightness,
            statusBarBrightness: invertedBrightness,
            statusBarIconBrightness: invertedBrightness),
        child: child);
  }
}
