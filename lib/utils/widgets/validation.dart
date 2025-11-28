// class FormValidator {
//   static String? validateMobileNumber(String mobileNumber) {
//     if (mobileNumber.isEmpty) {
//       return 'Mobile number is required';
//     }
//
//     if (!RegExp(r'^[0-9]{7,15}$').hasMatch(mobileNumber)) {
//       return 'Enter a valid mobile number with 7 to 15 digits';
//     }
//
//     return null;
//   }
//
//   static String? validateOtp(String otp) {
//     if (otp.isEmpty) {
//       return 'OTP is required';
//     }
//
//     if (!RegExp(r'^[0-9]{4}$').hasMatch(otp)) {
//       return 'Enter a valid 4 digit OTP';
//     }
//     return null;
//   }
// }
