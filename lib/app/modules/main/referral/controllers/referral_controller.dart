import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';

class ReferralController extends GetxController {
  final referralLink = 'https://blizz-quiz.app/ref/ALEX2024'.obs;

  final referrals = [
    {
      'name': 'Jessica Park',
      'username': '@jesspark',
      'earnings': '\$25.00',
      'status': 'Active',
      'level': 1,
    },
    {
      'name': 'Michael Brown',
      'username': '@mbrown',
      'earnings': '\$18.50',
      'status': 'Active',
      'level': 1,
    },
    {
      'name': 'Sophie Turner',
      'username': '@sturner',
      'earnings': '\$12.00',
      'status': 'Pending',
      'level': 2,
    },
  ].obs;

  void copyReferralLink() {
    Clipboard.setData(ClipboardData(text: referralLink.value));
    Get.snackbar(
      'Copied!',
      'Referral link copied to clipboard.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.black87,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
    );
  }
}
