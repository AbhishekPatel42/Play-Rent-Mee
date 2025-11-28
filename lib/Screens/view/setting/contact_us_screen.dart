import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../utils/widgets/AppBar.dart';
import 'about_us_screen.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  @override
  Widget build(BuildContext context) {
    return HungerContainer(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar:  RMAppbar(title: "Contact us", ledin: true,),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Subtitle
            Text(
              "If you have any question\nwe are happy to help",
              textAlign: TextAlign.center,
             style: TextStyle( color: Colors.grey,),
            ),
            SizedBox(height: 0.15),

            // Phone Contact
            // _buildContactTile(
            //   icon: Icons.phone_outlined,
            //   contactText: "+1234567890",
            //   onTap: () => _launchUrl("tel:+1234567890"),
            // ),

            const SizedBox(height: 20),
            Divider(),
            // Email Contact
            _buildContactTile(
              icon: Icons.email_outlined,
              contactText: "rentme@gmail.com",
              onTap: () => _launchUrl("mailto:abhishekchandravanshi1833@gmail.com"),
            ),
            SizedBox(height: 0.3),

            // Social Media Icons
            Text(
              "Get Connected",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 0.05),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // _buildSocialIcon(
                //     FontAwesomeIcons.linkedin, "https://linkedin.com"),
                // _buildSocialIcon(
                //     FontAwesomeIcons.facebook, "https://facebook.com"),
                // _buildSocialIcon(
                //     FontAwesomeIcons.twitter, "https://twitter.com"),
                // _buildSocialIcon(
                //     FontAwesomeIcons.instagram, "https://instagram.com"),
                // _buildSocialIcon(
                //     FontAwesomeIcons.whatsapp, "https://wa.me/929827479905"),
              ],
            ),
            SizedBox(
              height: 0.2,
            ),
            Divider()
          ],
        ),
      ),
    );
  }

  // Widget for Contact Tile (Phone & Email)
  Widget _buildContactTile(
      {required IconData icon,
      required String contactText,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
                // color: AppThemeConfigs
                //     .colorScheme.onInverseSurface, // Light Greenish Background
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: Colors.black, size: 30),
          ),
          const SizedBox(height: 8),
          Text(
            contactText,
            style: TextStyle(
                fontSize: 16, color: Colors.black, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  // Widget for Social Media Icons
  Widget _buildSocialIcon(IconData icon, String url) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: InkWell(
        onTap: () => _launchUrl(url),
        child: Icon(icon, size: 28, /*color: AppThemeConfigs.mainColor*/),
      ),
    );
  }

  // Function to Open URLs
  void _launchUrl(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
     // hsDebug("Could not launch $url");
    }
  }
}
