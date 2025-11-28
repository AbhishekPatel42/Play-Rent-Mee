//
// import 'package:flutter/material.dart';
// import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
//
// class InternetStatusBanner extends StatefulWidget {
//   final Widget child;
//
//   const InternetStatusBanner({super.key, required this.child});
//
//   @override
//   State<InternetStatusBanner> createState() => _InternetStatusBannerState();
// }
//
// class _InternetStatusBannerState extends State<InternetStatusBanner> {
//   bool _isDisconnected = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     InternetConnection().onStatusChange.listen((status) {
//       setState(() {
//         _isDisconnected = status == InternetStatus.disconnected;
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           widget.child,
//
//           if (_isDisconnected)
//             Positioned(
//               bottom: 60, // bottom bar ke upar perfect
//               left: 0,
//               right: 0,
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: AnimatedOpacity(
//                   opacity: _isDisconnected ? 1 : 0,
//                   duration: const Duration(milliseconds: 300),
//                   child: /*Container(
//                     padding: const EdgeInsets.symmetric(
//                         vertical: 10, horizontal: 16),
//                     decoration: BoxDecoration(
//                       color: Colors.redAccent,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.wifi_off, color: Colors.white),
//                         SizedBox(width: 10),
//                         Text(
//                           "No Internet Connection",
//                           style: TextStyle(color: Colors.white),
//                         ),
//                       ],
//                     ),
//                   ),*/
//                    Container(
//                 padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                 decoration: BoxDecoration(
//                   color: Colors.redAccent,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Icon(Icons.wifi_off, color: Colors.white),
//                     const SizedBox(width: 10),
//
//                     // 👇 Yahi fix hai
//                     const Expanded(
//                       child: Text(
//                         "Slow Internet Connection...",
//                         style: TextStyle(color: Colors.white,fontSize: 15),
//                         overflow: TextOverflow.ellipsis,
//                         maxLines: 1,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }
/*

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

// utils/app_state.dart
class AppState {
  static bool showInternetBanner = false; // Pehle false
}
// InternetStatusBanner.dart
class InternetStatusBanner extends StatefulWidget {
  final Widget child;
  const InternetStatusBanner({super.key, required this.child});

  @override
  State<InternetStatusBanner> createState() => _InternetStatusBannerState();
}

class _InternetStatusBannerState extends State<InternetStatusBanner> {
  bool _isDisconnected = false;
  late StreamSubscription<InternetStatus> _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = InternetConnection().onStatusChange.listen((status) {
      if (mounted) {
        setState(() {
          _isDisconnected = status == InternetStatus.disconnected;
        });
      }
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ← YE CHECK ADD KARO: Splash ke time banner mat dikhao
    if (!AppState.showInternetBanner) {
      return widget.child;
    }

    final mediaQuery = MediaQuery.of(context);
    final viewInsets = mediaQuery.viewInsets.bottom;
    final bottomBarHeight = 60.0;

    final bannerBottom = _isDisconnected
        ? bottomBarHeight + viewInsets
        : -80.0;

    return Stack(
      children: [
        widget.child,

        AnimatedPositioned(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          bottom: bannerBottom,
          left: 16,
          right: 16,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            opacity: _isDisconnected ? 1.0 : 0.0,
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(12),
              color: Colors.redAccent,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.wifi_off, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        "No Internet Connection",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}*/

// InternetStatusBanner.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

// utils/app_state.dart (same file mein bhi daal sakte ho)
class AppState {
  static bool showInternetBanner = false; // Pehle false
}

class InternetStatusBanner extends StatefulWidget {
  final Widget child;
  const InternetStatusBanner({super.key, required this.child});

  @override
  State<InternetStatusBanner> createState() => _InternetStatusBannerState();
}

class _InternetStatusBannerState extends State<InternetStatusBanner> {
  bool _isDisconnected = false;
  bool _shouldShowBanner = false; // Ye nayi state
  Timer? _hideTimer;
  late StreamSubscription<InternetStatus> _subscription;

  @override
  void initState() {
    super.initState();

    _subscription = InternetConnection().onStatusChange.listen((status) {
      if (!mounted) return;

      final wasDisconnected = _isDisconnected;
      _isDisconnected = status == InternetStatus.disconnected;

      if (_isDisconnected && !_shouldShowBanner) {
        // Internet gaya → Banner dikhao + 5 sec timer start
        setState(() => _shouldShowBanner = true);
        _startHideTimer();
      } else if (!_isDisconnected && wasDisconnected) {
        // Internet wapas aaya → turant hide
        _cancelTimer();
        setState(() => _shouldShowBanner = false);
      }
      // Agar internet nahi hai aur timer chal raha hai → kuch mat karo
    });
  }

  void _startHideTimer() {
    _cancelTimer(); // Purana timer cancel
    _hideTimer = Timer(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() => _shouldShowBanner = false);
      }
    });
  }

  void _cancelTimer() {
    _hideTimer?.cancel();
    _hideTimer = null;
  }

  @override
  void dispose() {
    _cancelTimer();
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Splash ke time mat dikhao
    if (!AppState.showInternetBanner) {
      return widget.child;
    }

    // Agar banner dikhana nahi hai
    if (!_shouldShowBanner) {
      return widget.child;
    }

    final mediaQuery = MediaQuery.of(context);
    final viewInsets = mediaQuery.viewInsets.bottom;
    final bottomBarHeight = 60.0;

    // Banner dikh raha hai ya hide ho raha hai
    final bannerBottom = _shouldShowBanner
        ? bottomBarHeight + viewInsets
        : -80.0;

    return Stack(
      children: [
        widget.child,

        // Animated Banner
        AnimatedPositioned(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          bottom: bannerBottom,
          left: 16,
          right: 16,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            opacity: _shouldShowBanner ? 1.0 : 0.0,
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(12),
              color: Colors.redAccent,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.wifi_off, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        "Slow Internet Connection...",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}