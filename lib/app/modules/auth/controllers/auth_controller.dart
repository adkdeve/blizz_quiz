import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class AuthController extends GetxController {
  // // Text controllers
  // final nameCtrl = TextEditingController();
  // final usernameCtrl = TextEditingController();
  // final emailCtrl = TextEditingController();
  // final phoneCtrl = TextEditingController();
  // final passwordCtrl = TextEditingController();

  // Reactive state
  final showPassword = false.obs;
  final agreeToTerms = false.obs;
  final recaptchaVerified = false.obs;

  // Errors map
  final errors = <String, String>{}.obs;

  // Country code (string)
  final countryCode = '+1'.obs;

  // Dispose controllers
  @override
  void onClose() {
    // nameCtrl.dispose();
    // usernameCtrl.dispose();
    // emailCtrl.dispose();
    // phoneCtrl.dispose();
    // passwordCtrl.dispose();
    super.onClose();
  }

  // bool validateForm() {
  //   final Map<String, String> newErrors = {};
  //
  //   final name = nameCtrl.text.trim();
  //   final username = usernameCtrl.text.trim();
  //   final email = emailCtrl.text.trim();
  //   final phone = phoneCtrl.text.trim();
  //   final password = passwordCtrl.text;
  //
  //   if (name.isEmpty) newErrors['name'] = 'Name is required.';
  //   if (username.isEmpty) newErrors['username'] = 'Username is required.';
  //
  //   if (email.isEmpty) {
  //     newErrors['email'] = 'Email is required.';
  //   } else if (!GetUtils.isEmail(email)) {
  //     newErrors['email'] = 'Please enter a valid email address.';
  //   }
  //
  //   if (phone.isEmpty) newErrors['phoneNumber'] = 'Phone number is required.';
  //
  //   if (password.isEmpty) {
  //     newErrors['password'] = 'Password is required.';
  //   } else if (password.length < 8) {
  //     newErrors['password'] = 'Password must be at least 8 characters.';
  //   }
  //
  //   if (!agreeToTerms.value) newErrors['terms'] = 'You must agree to the Terms and Conditions.';
  //
  //   errors.value = newErrors;
  //   return newErrors.isEmpty;
  // }
  //
  // void submit(VoidCallback onComplete) {
  //   if (!validateForm()) {
  //     Get.snackbar(
  //       'Error',
  //       'Please fill in all required fields correctly.',
  //       backgroundColor: const Color(0xFFEF4444),
  //       colorText: Colors.white,
  //       snackPosition: SnackPosition.TOP,
  //     );
  //     return;
  //   }
  //
  //   // Simulate success + verification email
  //   Get.snackbar(
  //     'Success',
  //     'Verification code sent to your email!',
  //     backgroundColor: const Color(0xFF2ECC71),
  //     colorText: Colors.white,
  //     snackPosition: SnackPosition.TOP,
  //   );
  //
  //   Future.delayed(const Duration(seconds: 1), onComplete);
  // }

  void simulateRecaptcha() {
    // Simulate reCAPTCHA verification
    Future.delayed(const Duration(milliseconds: 500), () {
      recaptchaVerified.value = true;
      Get.snackbar(
        'Success',
        'reCAPTCHA verified!',
        backgroundColor: const Color(0xFF2ECC71),
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    });
  }

  void togglePasswordVisibility() {
    showPassword.value = !showPassword.value;
  }

  // Helpers to clear individual errors when user types
  void clearError(String key) {
    if (errors.containsKey(key)) {
      final copy = Map<String, String>.from(errors);
      copy.remove(key);
      errors.value = copy;
    }
  }

  // bool validateLogin() {
  //   final newErrors = <String, String>{};
  //
  //   if (emailCtrl.text.trim().isEmpty) {
  //     newErrors['email'] = 'Email is required.';
  //   } else if (!GetUtils.isEmail(emailCtrl.text.trim())) {
  //     newErrors['email'] = 'Please enter a valid email address.';
  //   }
  //
  //   if (passwordCtrl.text.trim().isEmpty) {
  //     newErrors['password'] = 'Password is required.';
  //   }
  //
  //   errors.value = newErrors;
  //   return newErrors.isEmpty;
  // }
  //
  // void loginUser() {
  //   if (!validateLogin()) {
  //     Fluttertoast.showToast(
  //       msg: "Please fill in all required fields correctly.",
  //       backgroundColor: Colors.red,
  //       textColor: Colors.white,
  //     );
  //     return;
  //   }
  //
  //   Fluttertoast.showToast(
  //     msg: "Login successful!",
  //     backgroundColor: Colors.green,
  //     textColor: Colors.white,
  //   );
  //
  //   Future.delayed(const Duration(seconds: 1), () {
  //     Get.offAllNamed(Routes.MAIN);
  //   });
  // }

  void goToSignUp() {
    Get.offAllNamed(Routes.SIGNUP);
  }
}
