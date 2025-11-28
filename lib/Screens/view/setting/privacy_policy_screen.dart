// import 'package:flutter/material.dart';
// import '../../../utils/widgets/AppBar.dart';
// import 'about_us_screen.dart';
// import 'common_screen.dart';
//
// class PrivacyPolicyScreen extends StatefulWidget {
//   const PrivacyPolicyScreen({super.key});
//
//   @override
//   State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
// }
//
// class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar:  RMAppbar(title: "Privacy Policy", ledin: true,),
//       body: Center(child: Text("No privacy policy found!"),),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import '../../../utils/widgets/AppBar.dart';

class TermsAndConditionsScreen extends StatefulWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  State<TermsAndConditionsScreen> createState() => _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState extends State<TermsAndConditionsScreen> {
  // Yeh HTML string tumhare Terms & Conditions ke liye
  final String termsHtml = """
  <h2 style="color:#1E88E5;">Terms & Conditions – Rent Me</h2>
  <p>Welcome to <b>Rent Me</b>! By using our app, you agree to the following terms and conditions. Please read them carefully.</p>
  
  <h3>1. Acceptance of Terms</h3>
  <p>By accessing or using Rent Me, you agree to follow these Terms & Conditions. If you do not agree, please do not use the app.</p>
  
  <h3>2. Use of Services</h3>
  <p>Rent Me is a platform that helps room owners and tenants connect.</p>
  <ul>
    <li>Users must provide accurate and truthful information while creating profiles or listing rooms.</li>
    <li>Any misuse, fake listings, or fraudulent activity is strictly prohibited.</li>
  </ul>
  
  <h3>3. User Responsibilities</h3>
  <ul>
    <li>Owners are responsible for the accuracy of their room details, rent, and photos.</li>
    <li>Tenants must verify details and negotiate directly with owners before renting.</li>
    <li>Rent Me is not responsible for disputes between owners and tenants.</li>
  </ul>

  <h3>4. Privacy & Data</h3>
  <p>We respect your privacy. Your personal data is stored securely.</p>
  <p>Rent Me will never share your personal details with third parties without your consent.</p>

  <h3>5. Payments</h3>
  <p>Currently, Rent Me only helps in connecting owners and tenants.</p>
  <p>Rent Me does not handle payments or money transactions between users.</p>

  <h3>6. Limitations of Liability</h3>
  <p>Rent Me is only a connecting platform.</p>
  <p>We are not responsible for any loss, fraud, or disputes between users.</p>
  <p>Always verify details before making any payments or agreements.</p>

  <h3>7. Changes to Terms</h3>
  <p>Rent Me reserves the right to update these Terms & Conditions anytime. Users will be notified in case of major changes.</p>

  <h3>8. Contact Us</h3>
  <p>For any questions or concerns, please visit Settings → Contact Us or email our support team.</p>
  """;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: RMAppbar(title: "Terms & Conditions", ledin: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Html(data: termsHtml),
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
        statusBarIconBrightness: invertedBrightness,
      ),
      child: child,
    );
  }
}
