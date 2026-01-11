import 'package:blizz_app/app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../../common/widgets/custom_button.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1535),
        elevation: 0,
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: controller.goToSettings,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1535),
                  border: Border.all(color: const Color(0xFF2D2055)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(LucideIcons.settings, color: Colors.white, size: 18),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            children: [
              // Header area with gradient and settings button
              // 🌈 Gradient Header + Profile Card + Stats
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1A1535), Colors.transparent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    // Profile Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6C5CE7), Color(0xFFA78BFA)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              // Avatar initials
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: Colors.white24,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Center(
                                  child: Text(
                                    _initialsFromName(controller.name.value),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 26,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              )
                                  .animate()
                                  .scaleXY(begin: 0.9, end: 1.0, duration: 400.ms)
                                  .fadeIn(duration: 400.ms),
                              const SizedBox(width: 14),

                              // Name & email
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Obx(() => Text(
                                      controller.name.value,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    )),
                                    const SizedBox(height: 6),
                                    Obx(() => Text(
                                      controller.email.value,
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.8),
                                        fontSize: 13,
                                      ),
                                    )),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // 🔹 Stats row inside the same gradient card
                          Container(
                            padding: const EdgeInsets.only(top: 12),
                            decoration: const BoxDecoration(
                              border: Border(top: BorderSide(color: Colors.white24, width: 1)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _statTile('Rank', controller.rank.value),
                                _statTile('Points', controller.points.value),
                                _statTile('Streak', controller.streak.value),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.02),
                  ],
                ),
              ),
              // Achievements
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Recent Achievements',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _achievementCard(LucideIcons.award, 'Week Winner', const Color(0xFFFFD700), delayMs: 100),
                        const SizedBox(width: 10),
                        _achievementCard(LucideIcons.star, 'Perfect Score', const Color(0xFF6C5CE7), delayMs: 200),
                        const SizedBox(width: 10),
                        _achievementCard(null, '7 Day Streak', null, emoji: '🔥', delayMs: 300),
                      ],
                    ),
                  ],
                ),
              ),

              // Stats card
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    const Text('Your Stats', style: TextStyle(color: Colors.white, fontSize: 13)),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1535),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFF2D2055)),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: _smallStat('Total Earned', controller.totalEarned.value, valueColor: const Color(0xFF2ECC71))),
                              const SizedBox(width: 8),
                              Expanded(child: _smallStat('Quizzes Completed', controller.quizzesCompleted.value)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(child: _smallStat('Win Rate', controller.winRate.value, valueColor: const Color(0xFF6C5CE7))),
                              const SizedBox(width: 8),
                              Expanded(child: _smallStat('Avg. Score', controller.avgScore.value)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Menu items
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    const Text('Settings', style: TextStyle(color: Colors.white, fontSize: 13)),
                    const SizedBox(height: 10),
                    _menuItem(
                      icon: LucideIcons.messageCircle,
                      label: 'Messages',
                      desc: 'Chat with other players',
                      onTap: controller.goToMessages,
                      delayMs: 100,
                    ),
                    10.sbh,
                    _menuItem(
                      icon: LucideIcons.newspaper,
                      label: 'Latest News',
                      desc: 'Updates and announcements',
                      onTap: controller.goToNews,
                      delayMs: 160,
                    ),
                    10.sbh,

                    _menuItem(
                      icon: LucideIcons.creditCard,
                      label: 'Subscription',
                      desc: 'Manage your plan',
                      onTap: controller.goToSubscription,
                      delayMs: 220,
                      badgeText: 'Premium',
                      badgeColor: const Color(0xFF6C5CE7),
                    ),
                    10.sbh,

                    _menuItem(
                      icon: LucideIcons.messageCircleQuestionMark,
                      label: 'FAQ',
                      desc: 'Frequently asked questions',
                      onTap: controller.goToFAQ,
                      delayMs: 280,
                    ),
                    10.sbh,

                    _menuItem(
                      icon: LucideIcons.messageCircleHeart,
                      label: 'Help & Support',
                      desc: 'Contact support team',
                      onTap: controller.goToSupport,
                      delayMs: 340,
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),

              // Logout (outline variant)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
                child: CustomButton(
                  onPressed: controller.logout,
                  variant: CustomButtonVariant.outline,
                  height: 54,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(LucideIcons.logOut, color: Color(0xFFEF4444), size: 18),
                      SizedBox(width: 8),
                      Text('Log Out', style: TextStyle(color: Color(0xFFEF4444), fontSize: 16)),
                    ],
                  ),
                ).animate().fadeIn(delay: 520.ms).slideY(begin: 0.02),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper: create a small stat widget used in header stats
  Widget _statTile(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style:  TextStyle(color: Color(0xFFFFFFFF).withOpacity(0.75), fontSize: 12)),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
      ],
    );
  }

  // Helper: achievement card
  Widget _achievementCard(IconData? icon, String title, Color? iconColor, {String? emoji, int delayMs = 0}) {
    final card = Container(
      width: (Get.width - 64) / 3,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1535),
        border: Border.all(color: const Color(0xFF2D2055)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          if (icon != null)
            Icon(icon, color: iconColor ?? Colors.white, size: 28)
          else if (emoji != null)
            Text(emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 13), textAlign: TextAlign.center),
        ],
      ),
    );

    return card.animate().fadeIn(delay: delayMs.ms).scaleXY(begin: 0.9, end: 1.0, duration: 300.ms);
  }

  // Helper: small stat inside the "Your Stats" panel
  Widget _smallStat(String label, String value, {Color? valueColor}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFFA0A0B8), fontSize: 12)),
        const SizedBox(height: 6),
        Text(value, style: TextStyle(color: valueColor ?? Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
      ],
    );
  }

  // Helper: menu item widget with animation
  Widget _menuItem({
    required IconData icon,
    required String label,
    required String desc,
    required VoidCallback onTap,
    int delayMs = 0,
    String? badgeText,
    Color? badgeColor,
  }) {
    final tile = GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1535),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF2D2055)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF6C5CE7).withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Icon(icon, color: const Color(0xFF6C5CE7), size: 18),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(label, style: const TextStyle(color: Colors.white, fontSize: 15)),
                      const SizedBox(width: 8),
                      if (badgeText != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: badgeColor ?? const Color(0xFF6C5CE7),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(badgeText, style: const TextStyle(color: Colors.white, fontSize: 11)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(desc, style: const TextStyle(color: Color(0xFFA0A0B8), fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(LucideIcons.chevronRight, color: Color(0xFFA0A0B8), size: 18),
          ],
        ),
      ),
    );

    return tile.animate().fadeIn(delay: delayMs.ms).slideX(begin: -0.02, duration: 300.ms);
  }

  String _initialsFromName(String name) {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts[0].substring(0, 1).toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}

