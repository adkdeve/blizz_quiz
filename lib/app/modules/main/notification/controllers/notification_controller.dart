import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../data/models/notification_model.dart';
import '../../../../routes/app_pages.dart';

class NotificationController extends GetxController {
  final notifications = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadNotifications();
  }

  void _loadNotifications() {
    notifications.assignAll([
      NotificationModel(
        id: 1,
        type: "competition",
        title: "Competition - win \$250",
        message: "New weekly competition started! Top 10 players win cash prizes.",
        timestamp: "4 hours ago",
        read: false,
        articleId: 1,
        icon: LucideIcons.trophy,
        iconColor: const Color(0xFFFFD700),
        iconBg: const Color(0x33FFD700),
      ),
      NotificationModel(
        id: 2,
        type: "quiz",
        title: "Daily Quiz Available",
        message:
        "Today's trivia quiz is now live! Don't miss your chance to earn points.",
        timestamp: "6 hours ago",
        read: false,
        articleId: 2,
        icon: LucideIcons.zap,
        iconColor: const Color(0xFF6C5CE7),
        iconBg: const Color(0x336C5CE7),
      ),
      NotificationModel(
        id: 3,
        type: "referral",
        title: "Referral Bonus Earned",
        message: "You earned \$5 from your referral! Keep inviting friends.",
        timestamp: "1 day ago",
        read: false,
        articleId: 3,
        icon: LucideIcons.gift,
        iconColor: const Color(0xFF2ECC71),
        iconBg: const Color(0x332ECC71),
      ),
      NotificationModel(
        id: 4,
        type: "reward",
        title: "Prize Payout Complete",
        message: "\$50 has been transferred to your account for last week's performance.",
        timestamp: "2 days ago",
        read: true,
        articleId: 4,
        icon: LucideIcons.dollarSign,
        iconColor: const Color(0xFF2ECC71),
        iconBg: const Color(0x332ECC71),
      ),
      NotificationModel(
        id: 5,
        type: "achievement",
        title: "New Achievement Unlocked",
        message: "You've achieved a 7-day streak! Keep up the great work.",
        timestamp: "3 days ago",
        read: true,
        articleId: 5,
        icon: LucideIcons.star,
        iconColor: const Color(0xFFFFA500),
        iconBg: const Color(0x33FFA500),
      ),
      NotificationModel(
        id: 6,
        type: "news",
        title: "Platform Update",
        message: "Check out the new features we've added to improve your experience.",
        timestamp: "5 days ago",
        read: true,
        articleId: 6,
        icon: LucideIcons.trendingUp,
        iconColor: const Color(0xFF6C5CE7),
        iconBg: const Color(0x336C5CE7),
      ),
    ]);
  }

  int get unreadCount => notifications.where((n) => !n.read).length;

  void markAllRead() {
    for (var n in notifications) {
      n.read = true;
    }
    notifications.refresh();
  }

  void onNotificationTap(NotificationModel n) {
    n.read = true;
    notifications.refresh();

    if (n.articleId != null) {
      // Navigate to NewsDetailScreen, passing the ID
      Get.toNamed(
        Routes.NEWSDETAILS,
        arguments: {'articleId': 3},
      );
    }
  }
}
