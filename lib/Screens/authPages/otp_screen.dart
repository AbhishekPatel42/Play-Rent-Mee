import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:get/get.dart';
import '../../controllers/login_controller.dart';
import '../../utils/colors_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String phoneNumber;
  final String verificationId;

  const OtpVerificationScreen({
    super.key,
    required this.phoneNumber,
    required this.verificationId,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen>
    with TickerProviderStateMixin {
  final AuthController controller = Get.find<AuthController>();
  double _resendScale = 1.0;
  final TextEditingController pinController = TextEditingController();
  bool _isResending = false;
  final FocusNode _pinFocusNode = FocusNode();
  late double height;
  late double width;
  int _resendTimer = 60; // Resend cooldown in seconds
  int _otpExpiryTimer = 120; // OTP expiry in seconds
  Timer? _resendCountdownTimer;
  Timer? _otpExpiryCountdownTimer;
  bool _isVerifying = false; // <-- add this at top (inside _OtpVerificationScreenState)

  @override
  void initState() {
    super.initState();
    _pinFocusNode.requestFocus();
    _startResendTimer();
    _startOtpExpiryTimer();
  }

  void _startResendTimer() {
    _resendCountdownTimer?.cancel();
    _resendCountdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendTimer > 0) {
        setState(() => _resendTimer--);
      } else {
        timer.cancel();
      }
    });
  }

  void _startOtpExpiryTimer() {
    _otpExpiryCountdownTimer?.cancel();
    _otpExpiryCountdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_otpExpiryTimer > 0) {
        setState(() => _otpExpiryTimer--);
      } else {
        timer.cancel();
        // Optional: Show expired message or disable verify if needed
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("OTP has expired. Please resend."),
            backgroundColor: Colors.red,
          ),
        );
      }
    });
  }

  void _refreshUI() {
    setState(() {
      pinController.clear();
      _pinFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    pinController.dispose();
    _pinFocusNode.dispose();
    _resendCountdownTimer?.cancel();
    _otpExpiryCountdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;

    String lastFourDigits = widget.phoneNumber.length >= 4
        ? widget.phoneNumber.substring(widget.phoneNumber.length - 4)
        : widget.phoneNumber;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Verification Screen"),
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: InkWell(
            onTap: () => Get.back(), child: Icon(Icons.arrow_back_ios_new)),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.07, vertical: height * 0.09),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: height * 0.06),
                Text(
                  'Verify OTP',
                  style: TextStyle(
                    fontSize: width * 0.05,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: height * 0.01),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Code has been sent to ',
                        style: TextStyle(
                          fontSize: width * 0.03,
                          color: const Color(0xFF334247),
                        ),
                      ),
                      TextSpan(
                        text: widget.phoneNumber,
                        style: TextStyle(
                          fontSize: width * 0.03,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: height * 0.01),
                Text(
                  'OTP will expire in $_otpExpiryTimer seconds',
                  style: TextStyle(
                    fontSize: width * 0.035,
                    color: Colors.red,
                  ),
                ),
                SizedBox(height: height * 0.03),
                PinCodeTextField(
                  appContext: context,
                  length: 6,
                  controller: pinController,
                  focusNode: _pinFocusNode,
                  obscureText: false,
                  animationType: AnimationType.scale,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(width * 0.03),
                    fieldHeight: height * 0.06,
                    fieldWidth: width * 0.13,
                    activeFillColor: ColorsClass.primaryColor,
                    selectedFillColor: ColorsClass.primaryColor,
                    inactiveFillColor: Colors.grey.shade300,
                    activeColor: ColorsClass.primaryColor,
                    selectedColor: ColorsClass.primaryColor,
                    inactiveColor: Colors.grey.shade300,
                  ),
                  textStyle: TextStyle(
                    fontSize: width * 0.06,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  animationDuration: const Duration(milliseconds: 300),
                  backgroundColor: Colors.white,
                  enableActiveFill: true,
                  keyboardType: TextInputType.number,
                  onChanged: (value) {},
                ),
                SizedBox(height: height * 0.01),
                Text(
                  "Didn't get OTP Code?",
                  style:
                  TextStyle(fontSize: width * 0.035, color: Colors.black),
                ),
                SizedBox(height: height * 0.015),
                GestureDetector(
                  onTapDown: (_resendTimer == 0 && !_isResending)
                      ? (_) => setState(() => _resendScale = 0.9)
                      : null,
                  onTapUp: (_resendTimer == 0 && !_isResending)
                      ? (_) async {
                    setState(() {
                      _resendScale = 1.0;
                      _isResending = true;
                    });
                    await controller.signInWithPhoneNumber(
                        widget.phoneNumber, context);
                    _refreshUI();
                    setState(() {
                      _isResending = false;
                      _resendTimer = 60; // Reset resend timer
                      _otpExpiryTimer = 120; // Reset expiry timer
                    });
                    _startResendTimer();
                    _startOtpExpiryTimer();
                  }
                      : null,
                  onTapCancel: (_resendTimer == 0 && !_isResending)
                      ? () => setState(() => _resendScale = 1.0)
                      : null,
                  child: AnimatedScale(
                    scale: _resendScale,
                    duration: const Duration(milliseconds: 100),
                    child: _isResending
                        ? SizedBox(
                      height: height * 0.03,
                      width: height * 0.03,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                        : Text(
                      _resendTimer > 0
                          ? "Resend in $_resendTimer s"
                          : "Resend Code",
                      style: TextStyle(
                        fontSize: width * 0.04,
                        color: _resendTimer > 0
                            ? Colors.grey
                            : ColorsClass.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.05),
                // ElevatedButton(
                //   onPressed: () {
                //     final enteredOtp = pinController.text.trim();
                //
                //     if (enteredOtp.length != 6) {
                //       ScaffoldMessenger.of(context).showSnackBar(
                //         const SnackBar(
                //           content: Text("Please enter the 6-digit OTP"),
                //           backgroundColor: Colors.black,
                //         ),
                //       );
                //       _refreshUI();
                //       return;
                //     }
                //
                //     controller.verifyOTP(
                //       widget.verificationId,
                //       enteredOtp,
                //       widget.phoneNumber,
                //     );
                //   },
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: ColorsClass.primaryColor,
                //     foregroundColor: Colors.white,
                //     padding: EdgeInsets.symmetric(
                //         horizontal: width * 0.1, vertical: height * 0.02),
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(width * 0.03),
                //     ),
                //     textStyle: TextStyle(
                //       fontSize: width * 0.04,
                //       fontWeight: FontWeight.bold,
                //     ),
                //   ),
                //   child: const Text("Verify"),
                // ),
                ElevatedButton(
                  onPressed: _isVerifying
                      ? null // disable button while verifying
                      : () async {
                    final enteredOtp = pinController.text.trim();

                    if (enteredOtp.length != 6) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please enter the 6-digit OTP"),
                          backgroundColor: Colors.black,
                        ),
                      );
                      _refreshUI();
                      return;
                    }

                    setState(() => _isVerifying = true); // show loader

                    try {
                      await controller.verifyOTP(
                        widget.verificationId,
                        enteredOtp,
                        widget.phoneNumber,
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Verification failed: $e"),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } finally {
                      setState(() => _isVerifying = false); // hide loader after response
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorsClass.primaryColor,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                        horizontal: width * 0.1, vertical: height * 0.02),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(width * 0.03),
                    ),
                    textStyle: TextStyle(
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: _isVerifying
                      ? SizedBox(
                    height: height * 0.03,
                    width: height * 0.03,
                    child: const CircularProgressIndicator(
                      color: ColorsClass.primaryColor,
                      strokeWidth: 2,
                    ),
                  )
                      : const Text("Verify"),
                ),

                SizedBox(height: height * 0.015),
              ],
            ),
          ),
        ],
      ),
    );
  }
}