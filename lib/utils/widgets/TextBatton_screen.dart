import 'package:abhishek/utils/colors_screen.dart';
import 'package:flutter/material.dart';
// import 'package:rentme/utils/colors_screen.dart';

class RMTextButton extends StatelessWidget {
  final String hint;
  final VoidCallback onPressed;

  // Constructor to pass hint text and onPressed callback
  RMTextButton({super.key, required this.hint, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 48,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: ColorsClass.primaryColor, // Button background color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8), // Border radius set to 2
          ),
        ),
        child: Text(
          hint,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
