import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import '../get_state_manager/src/simple/get_controllers.dart';

import '../colors_screen.dart';

class ContryCodeControler extends GetxController {
  // Observable for selected country code
  var selectedCountryCode = "+91".obs; // Default to India (+91)
}

class CountryCodeWidget extends StatelessWidget {
  const CountryCodeWidget({
    Key? key,
    required this.text,
    required this.onTap,
  }) : super(key: key);

  final RxString text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.grey, width: 1.5),
          borderRadius: BorderRadius.circular(5),
        ),
        elevation: 0,
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9.0),
            border: Border.all(width: 1.0, color: const Color(0xffebebeb)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(
                  () => Text(
                    text.value,
                    style: const TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down_sharp,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
