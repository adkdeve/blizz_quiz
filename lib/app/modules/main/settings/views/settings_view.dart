import 'package:blizz_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {

  const SettingsView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1535),
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Row(
          children: [
            InkWell(
              onTap: Get.back,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                margin: const EdgeInsets.only(left: 16),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF252045),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
              ),
            ),

            const SizedBox(width: 16),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Settings',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Manage your app preferences',
                  style: GoogleFonts.inter(
                    color: Color(0xFFA0A0B8),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Body
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildGroupTitle('Legal'),
                    _buildSettingItem(
                      icon: Icons.privacy_tip_outlined,
                      iconColor: const Color(0xFF6C5CE7),
                      label: 'Privacy Policy',
                      description: 'How we handle your data',
                      onTap: () => {
                        Get.toNamed(Routes.PRIVACY_POLICY)
                      },
                    ),
                    _buildSettingItem(
                      icon: Icons.article_outlined,
                      iconColor: const Color(0xFF6C5CE7),
                      label: 'Terms & Conditions',
                      description: 'Rules and agreements',
                      onTap: () => {
                        Get.toNamed(Routes.TERMS_AND_CONDITION)
                      },
                    ),

                    const SizedBox(height: 24),
                    _buildGroupTitle('Preferences'),
                    Obx(() => _buildToggleItem(
                      icon: Icons.notifications_none,
                      iconColor: const Color(0xFF6B5CE6),
                      label: 'Notifications',
                      description: 'Quiz reminders and updates',
                      value: controller.notifications.value,
                      onChanged: controller.toggleNotifications,
                    )),
                    Obx(() => _buildSettingItem(
                      icon: Icons.language,
                      iconColor: const Color(0xFF2ECC71),
                      label: 'Language',
                      description: controller.getLanguageName(controller.selectedLanguageCode.value),
                      onTap: () => controller.showLanguageSheet(context),
                    )),

                    const SizedBox(height: 24),
                    _buildGroupTitle('Security'),
                    _buildSettingItem(
                      icon: Icons.lock_outline,
                      iconColor: const Color(0xFFEF4444),
                      label: 'Change Password',
                      description: 'Update your password',
                      onTap: () => {
                        Get.toNamed(Routes.CHANGE_PASSWORD)
                      },
                    ),

                    const SizedBox(height: 32),
                    // App Info
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1535),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFF2D2055)),
                      ),
                      padding: const EdgeInsets.all(16),
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          Text(
                            'Blizz Quiz',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Version 1.0.0',
                            style: GoogleFonts.inter(
                              color: const Color(0xFFA0A0B8),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '© 2025 Blizz Quiz. All rights reserved.',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF6B7280),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGroupTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.inter(
          color: Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String description,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1535),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF2D2055)),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    description,
                    style: GoogleFonts.inter(
                      color: const Color(0xFFA0A0B8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFFA0A0B8)),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String description,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1535),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2D2055)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  description,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFA0A0B8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: iconColor,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
