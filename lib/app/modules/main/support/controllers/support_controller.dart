import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';

class SupportController extends GetxController {
  var issueType = ''.obs;
  var isConnecting = false.obs;
  var descriptionLength = 0.obs;
  final descriptionController = TextEditingController();

  final issueOptions = [
    'Technical Issue',
    'Account Problem',
    'Payment Issue',
    'Quiz Question',
    'Referral Issue',
    'Other'
  ];

  void startChat() {
    if (issueType.value.isEmpty) {
      Get.snackbar('Error', 'Please select an issue type',
          colorText: Colors.white, backgroundColor: Colors.red);
      return;
    }
    if (descriptionController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please describe your issue',
          colorText: Colors.white, backgroundColor: Colors.red);
      return;
    }

    isConnecting.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      Get.toNamed(Routes.SUPPORT_CHAT, arguments: {
        'issueType': issueType.value,
        'initialMessage': descriptionController.text,
      });
      isConnecting.value = false;
    });
  }
}
