// lib/app/modules/main/profile/controllers/profile_controller.dart
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../routes/app_pages.dart';

class ProfileController extends GetxController {
  // Observable user data (bind to backend later)
  final name = 'Alex Thompson'.obs;
  final email = 'alex.thompson@email.com'.obs;
  final rank = '#24'.obs;
  final points = '1,240'.obs;
  final streak = '🔥 7'.obs;
  final totalEarned = '\$127.50'.obs;
  final quizzesCompleted = '42'.obs;
  final winRate = '76%'.obs;
  final avgScore = '7.6/10'.obs;

  // Navigation actions - use your GetPages / named routes
  void goToMessages() => Get.toNamed(Routes.MESSAGE);

  void goToNews() => Get.toNamed(Routes.NEWS);

  void goToSubscription() => Get.toNamed(Routes.SUBSCRIPTION);

  void goToFAQ() => Get.toNamed(Routes.FAQ);

  void goToSupport() => Get.toNamed(Routes.SUPPORT);

  void goToSettings() => Get.toNamed(Routes.SETTINGS);

  // Logout
  void logout() {
    Fluttertoast.showToast(msg: 'Logged out successfully!');
    // Replace with your auth-logout flow and route reset
    Get.offAllNamed(Routes.SIGNIN);
  }
}

