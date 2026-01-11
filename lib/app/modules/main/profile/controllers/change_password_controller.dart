import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePasswordController extends GetxController {
  // Controllers
  final currentPasswordCtrl = TextEditingController();
  final newPasswordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();

  // Observables
  final showCurrent = false.obs;
  final showNew = false.obs;
  final showConfirm = false.obs;
  final isLoading = false.obs;

  // Password Requirements
  bool get hasMinLength => newPasswordCtrl.text.length >= 8;
  bool get hasUpper => RegExp(r'[A-Z]').hasMatch(newPasswordCtrl.text);
  bool get hasLower => RegExp(r'[a-z]').hasMatch(newPasswordCtrl.text);
  bool get hasNumber => RegExp(r'[0-9]').hasMatch(newPasswordCtrl.text);
  bool get hasSpecial => RegExp(r'[!@#$%^&*]').hasMatch(newPasswordCtrl.text);

  List<Map<String, dynamic>> get requirements => [
    {'label': 'At least 8 characters', 'met': hasMinLength},
    {'label': 'Contains uppercase letter', 'met': hasUpper},
    {'label': 'Contains lowercase letter', 'met': hasLower},
    {'label': 'Contains number', 'met': hasNumber},
    {'label': 'Contains special character', 'met': hasSpecial},
  ];

  bool get allRequirementsMet => requirements.every((req) => req['met'] == true);

  bool get passwordsMatch =>
      newPasswordCtrl.text == confirmPasswordCtrl.text &&
          confirmPasswordCtrl.text.isNotEmpty;

  void showToast(String message, {bool success = false}) {
    Get.snackbar(
      success ? "Success" : "Error",
      message,
      backgroundColor: success ? Colors.green[700] : Colors.red[700],
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  Future<void> submit(VoidCallback onBack) async {
    if (currentPasswordCtrl.text.isEmpty) {
      showToast("Please enter your current password");
      return;
    }
    if (!allRequirementsMet) {
      showToast("Please meet all password requirements");
      return;
    }
    if (!passwordsMatch) {
      showToast("New passwords do not match");
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 1500));
    isLoading.value = false;

    showToast("Password changed successfully!", success: true);
    onBack();
  }

  @override
  void onClose() {
    currentPasswordCtrl.dispose();
    newPasswordCtrl.dispose();
    confirmPasswordCtrl.dispose();
    super.onClose();
  }
}
