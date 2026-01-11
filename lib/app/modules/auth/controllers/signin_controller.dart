import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SignInController extends GetxController {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  final showPassword = false.obs;
  final errors = <String, String>{}.obs;

  @override
  void onClose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.onClose();
  }

  // ================= VALIDATION ================= //
  bool validateLogin() {
    final newErrors = <String, String>{};

    if (emailCtrl.text.trim().isEmpty) {
      newErrors['email'] = 'Email is required.';
    } else if (!GetUtils.isEmail(emailCtrl.text.trim())) {
      newErrors['email'] = 'Please enter a valid email address.';
    }

    if (passwordCtrl.text.trim().isEmpty) {
      newErrors['password'] = 'Password is required.';
    }

    errors.value = newErrors;
    return newErrors.isEmpty;
  }

  // ================= LOGIN ACTION ================= //
  void loginUser() {
    if (!validateLogin()) {
      Fluttertoast.showToast(
        msg: "Please fill in all required fields correctly.",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // Simulate successful login
    Fluttertoast.showToast(
      msg: "Login successful!",
      backgroundColor: Colors.green,
      textColor: Colors.white,
    );

    Future.delayed(const Duration(seconds: 1), () {
      Get.offAllNamed(Routes.MAIN);
    });
  }

  // ================= UTILITIES ================= //
  void togglePasswordVisibility() => showPassword.value = !showPassword.value;

  void clearError(String key) {
    if (errors.containsKey(key)) {
      final copy = Map<String, String>.from(errors);
      copy.remove(key);
      errors.value = copy;
    }
  }

  void goToSignUp() {
    Get.offAllNamed(Routes.SIGNUP);
  }
}
