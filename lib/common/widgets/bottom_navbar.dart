import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class BottomNavBar extends StatelessWidget {
  final String activeScreen;
  final Function(String) onNavigate;

  const BottomNavBar({
    super.key,
    required this.activeScreen,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final navItems = [
      {'id': 'home', 'icon': LucideIcons.house, 'label': 'Home'},
      {'id': 'leaderboard', 'icon': LucideIcons.trophy, 'label': 'Leaderboard'},
      {'id': 'referral', 'icon': LucideIcons.users, 'label': 'Referral'},
      {'id': 'profile', 'icon': LucideIcons.user, 'label': 'Profile'},
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A1535),
        border: Border(
          top: BorderSide(color: Color(0xFF2D2055), width: 1),
        ),
      ),
      padding: const EdgeInsets.only(top: 12, bottom: 12),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: navItems.map((item) {
            final bool isActive = activeScreen == item['id'];

            return GestureDetector(
              onTap: () => onNavigate(item['id'] as String),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                decoration: BoxDecoration(
                  color: isActive
                      ? const Color(0xFF2D2055).withOpacity(0.3)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedScale(
                      scale: isActive ? 1.15 : 1.0,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        item['icon'] as IconData,
                        color: isActive
                            ? const Color(0xFF6C5CE7)
                            : const Color(0xFFA0A0B8),
                        size: 26,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        color: isActive
                            ? const Color(0xFF6C5CE7)
                            : const Color(0xFFA0A0B8),
                        fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
