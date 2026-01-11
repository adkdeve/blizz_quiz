import 'package:blizz_app/app/modules/main/leaderboard/controllers/leaderboard_controller.dart';
import 'package:blizz_app/app/modules/main/leaderboard/views/leaderboard_view.dart';
import 'package:blizz_app/app/modules/main/referral/controllers/referral_controller.dart';
import 'package:blizz_app/app/modules/main/referral/views/referral_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home/controllers/home_controller.dart';
import '../home/views/home_view.dart';
import '../profile/controllers/profile_controller.dart';
import '../profile/views/profile_view.dart';

class MainController extends GetxController {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  RxInt selectedIndex = 0.obs;
  RxString activeScreen = 'home'.obs;

  /// Screens in order of bottom nav
  final List<Widget> screens = [
    GetBuilder<HomeController>(
      init: HomeController(),
      builder: (_) => HomeView(
        onStartQuiz: () {},
      ),
    ),
    GetBuilder<LeaderboardController>(
      init: LeaderboardController(),
      builder: (_) => LeaderboardView(),
    ),
    GetBuilder<ReferralController>(
      init: ReferralController(),
      builder: (_) => ReferralView(),
    ),
    GetBuilder<ProfileController>(
      init: ProfileController(),
      builder: (_) => ProfileView(),
    ),
  ];

  /// Handles navigation
  void onNavigate(String screenId) {
    switch (screenId) {
      case 'home':
        selectedIndex.value = 0;
        break;
      case 'leaderboard':
        selectedIndex.value = 1;
        break;
      case 'referral':
        selectedIndex.value = 2;
        break;
      case 'profile':
        selectedIndex.value = 3;
        break;
    }
    activeScreen.value = screenId;
  }
}
