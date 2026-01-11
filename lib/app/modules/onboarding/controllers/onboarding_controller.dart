import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class OnboardingController extends GetxController {
  var step = 0.obs;

  final features = [
    {
      "icon": LucideIcons.zap,
      "title": "Daily Trivia Challenge",
      "description":
      "Answer fun questions every day and compete with players worldwide",
      "color": Color(0xFF6C5CE7),
    },
    {
      "icon": LucideIcons.trophy,
      "title": "Win Real Cash Prizes",
      "description":
      "Top performers earn money! Climb the leaderboard to maximize your rewards",
      "color": Color(0xFFFFD700),
    },
    {
      "icon": LucideIcons.gift,
      "title": "Refer & Earn More",
      "description":
      "Invite friends and earn bonus points for every referral that joins",
      "color": Color(0xFF2ECC71),
    },
  ];

  void nextStep(VoidCallback onComplete) {
    if (step.value == features.length - 1) {
      onComplete();
    } else {
      step.value++;
    }
  }

  void prevStep() {
    if (step.value > 0) step.value--;
  }
}
