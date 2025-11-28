import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class Viewimagescreen extends StatefulWidget {
  final String imageUrl; // image URL receive karne ke liye

  const Viewimagescreen({super.key, required this.imageUrl});

  @override
  State<Viewimagescreen> createState() => _ViewimagescreenState();
}

class _ViewimagescreenState extends State<Viewimagescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Hero(
          tag: widget.imageUrl,
          child: CachedNetworkImage(
            imageUrl: widget.imageUrl,
            height: double.infinity,
            placeholder: (context, url) => const CircularProgressIndicator(color: Colors.white),
            errorWidget: (context, url, error) => const Icon(Icons.error, color: Colors.red),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
