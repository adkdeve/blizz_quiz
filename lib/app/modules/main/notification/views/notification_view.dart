import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../data/models/notification_model.dart';
import '../controllers/notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      body: SafeArea(
        child: Column(
          children: [
            // ===== HEADER =====
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: const BoxDecoration(
                color: Color(0xFF1A1535),
                border: Border(bottom: BorderSide(color: Color(0xFF2D2055))),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top row: back + icon + title
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: const Icon(LucideIcons.arrowLeft, color: Colors.white),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0x336C5CE7),
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(10),
                        child: const Icon(
                          LucideIcons.bell,
                          color: Color(0xFF6C5CE7),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        "Notifications",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  // Unread count (if any)
                  Obx(() {
                    final unread = controller.unreadCount;
                    if (unread == 0) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.only(left: 56, top: 4),
                      child: Text(
                        "You have $unread unread notification${unread > 1 ? "s" : ""}",
                        style: const TextStyle(
                          color: Color(0xFFA0A0B8),
                          fontSize: 13,
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),

            // ===== "Mark all as read" BUTTON =====
            Obx(() {
              final unread = controller.unreadCount;
              if (unread == 0) return const SizedBox.shrink();
              return Container(
                alignment: Alignment.centerRight,
                color: const Color(0xFF0B0820),
                padding: const EdgeInsets.only(right: 20, top: 6),
                child: TextButton(
                  onPressed: controller.markAllRead,
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF6C5CE7),
                    textStyle: const TextStyle(fontSize: 14),
                  ),
                  child: const Text("Mark all as read"),
                ),
              );
            }),

            // ===== NOTIFICATIONS LIST =====
            Expanded(
              child: Obx(() {
                final items = controller.notifications;
                if (items.isEmpty) return _emptyState();

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final n = items[index];
                    return _buildNotificationCard(n)
                        .animate()
                        .fadeIn(duration: 400.ms, delay: (index * 100).ms)
                        .moveY(begin: 20, end: 0, curve: Curves.easeOut);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationCard(NotificationModel n) {
    return GestureDetector(
      onTap: () => controller.onNotificationTap(n),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: n.read ? const Color(0xFF2D2055) : const Color(0x4D6C5CE7),
            width: n.read ? 1 : 2,
          ),
          gradient: n.read
              ? null
              : const LinearGradient(
            colors: [Color(0xFF1A1535), Color(0xFF252045)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          color: n.read ? const Color(0xFF1A1535) : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: n.iconBg,
                shape: BoxShape.circle,
              ),
              child: Icon(n.icon, color: n.iconColor, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          n.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (!n.read)
                        Container(
                          height: 8,
                          width: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFF6C5CE7),
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    n.message,
                    style: const TextStyle(
                      color: Color(0xFFA0A0B8),
                      fontSize: 13,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    n.timestamp,
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1535),
                border: Border.all(color: const Color(0xFF2D2055)),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.bell, color: Color(0xFF6C5CE7), size: 36),
            ),
            const SizedBox(height: 16),
            const Text(
              "No Notifications",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 6),
            const Text(
              "You're all caught up! Check back later for updates.",
              style: TextStyle(color: Color(0xFFA0A0B8), fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
