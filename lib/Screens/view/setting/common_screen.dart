import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'common_screen.dart'as comm;

// import 'common_screen.dart';

class CommonScreen extends StatefulWidget {
  const CommonScreen({super.key});

  @override
  State<CommonScreen> createState() => _CommonScreenState();
}

class _CommonScreenState extends State<CommonScreen> {
  final argument = Get.arguments ?? {};
  @override
  Widget build(BuildContext context) {
    final messageDetails =
        argument[LocalKeys.comm.COMMON_PARAGRAPH] ?? 'common_paragraph'.tr;

    return Stack(
      children: [
        Positioned(
          top: 0,
          bottom: 0,
          right: 0.09,
          left: 0.09,
          child: _createBody(messageDetails),
        ),
      ], //
    );
  }

  _createBody(String messageParagraph) {
    double logoSize = 0.6;

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Center(
            //   child: Image.asset(
            //     HungerAssets.appLogo,
            //     height: logoSize,
            //     width: logoSize,
            //   ),
           // ),
            SizedBox(height: 0.06),
            Text(messageParagraph)
          ],
        ),
      ),
    );
  }
}

class COMMON_PARAGRAPH {
}

class LocalKeys {
  static var comm;
}

