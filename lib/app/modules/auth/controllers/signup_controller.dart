import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SignUpController extends GetxController {
  // Text controllers
  final nameCtrl = TextEditingController();
  final usernameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  // Reactive state
  final showPassword = false.obs;
  final agreeToTerms = false.obs;
  final recaptchaVerified = false.obs;

  // Errors
  final errors = <String, String>{}.obs;

  // Country code
  final countryCode = '+1'.obs;

  @override
  void onClose() {
    nameCtrl.dispose();
    usernameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    passwordCtrl.dispose();
    super.onClose();
  }

  // ================= VALIDATION ================= //
  bool validateForm() {
    final Map<String, String> newErrors = {};

    final name = nameCtrl.text.trim();
    final username = usernameCtrl.text.trim();
    final email = emailCtrl.text.trim();
    final phone = phoneCtrl.text.trim();
    final password = passwordCtrl.text;

    if (name.isEmpty) newErrors['name'] = 'Name is required.';
    if (username.isEmpty) newErrors['username'] = 'Username is required.';

    if (email.isEmpty) {
      newErrors['email'] = 'Email is required.';
    } else if (!GetUtils.isEmail(email)) {
      newErrors['email'] = 'Please enter a valid email.';
    }

    if (phone.isEmpty) newErrors['phone'] = 'Phone number is required.';

    if (password.isEmpty) {
      newErrors['password'] = 'Password is required.';
    } else if (password.length < 8) {
      newErrors['password'] = 'Password must be at least 8 characters.';
    }

    if (!agreeToTerms.value) {
      newErrors['terms'] = 'You must agree to the Terms and Conditions.';
    }

    errors.value = newErrors;
    return newErrors.isEmpty;
  }

  // ================= SUBMIT SIGNUP ================= //
  void submit(VoidCallback onComplete) {
    if (!validateForm()) {
      Get.snackbar(
        'Error',
        'Please fill in all required fields correctly.',
        backgroundColor: const Color(0xFFEF4444),
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    // Simulate registration success
    Get.snackbar(
      'Success',
      'Verification code sent to your email!',
      backgroundColor: const Color(0xFF2ECC71),
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );

    Future.delayed(const Duration(seconds: 1), onComplete);
  }

  // ================= UTILITIES ================= //
  void simulateRecaptcha() {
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

  void togglePasswordVisibility() => showPassword.value = !showPassword.value;

  void clearError(String key) {
    if (errors.containsKey(key)) {
      final copy = Map<String, String>.from(errors);
      copy.remove(key);
      errors.value = copy;
    }
  }

  void goToSignIn() {
    Get.offAllNamed(Routes.SIGNIN);
  }
}
