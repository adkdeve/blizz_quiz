import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../utils/helpers/language_selection_sheet.dart';

class SettingsController extends GetxController {
  final RxBool notifications = true.obs;
  final RxString selectedLanguageCode = 'en'.obs;

  void toggleNotifications(bool value) {
    notifications.value = value;
  }

  String getLanguageName(String code) {
    const langs = {
      'en': 'English (US)',
      'es': 'Español',
      'fr': 'Français',
      'de': 'Deutsch',
      'it': 'Italiano',
      'pt': 'Português',
      'ru': 'Русский',
      'zh': '中文',
      'ja': '日本語',
      'ko': '한국어',
      'ar': 'العربية',
      'hi': 'हिन्दी',
    };
    return langs[code] ?? 'English (US)';
  }

  void showLanguageSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => LanguageSelectionSheet(
        currentLanguage: selectedLanguageCode.value,
        onLanguageChange: (code) {
          selectedLanguageCode.value = code;
          Get.snackbar(
            'Language changed',
            getLanguageName(code),
            colorText: Colors.white,
            backgroundColor: const Color(0xFF1A1535),
            snackPosition: SnackPosition.BOTTOM,
          );
        },
      ),
    );
  }
}
