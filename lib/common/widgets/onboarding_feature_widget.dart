import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class OnboardingFeatureWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const OnboardingFeatureWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Animated Icon Bubble
        Animate(
          effects: [
            ScaleEffect(
              begin: const Offset(0, 0),
              end: const Offset(1, 1),
              duration: 800.ms,
              curve: Curves.easeOutBack,
            ),
            RotateEffect(
              begin: -180,
              end: 0,
              duration: 800.ms,
              curve: Curves.easeOut,
            ),

          ],
          child: Container(
            width: 128,
            height: 128,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 64),
          ),
        ),
        const SizedBox(height: 32),

        // Title
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ).animate().fadeIn(duration: 400.ms).moveY(begin: 20, end: 0, delay: 300.ms),

        const SizedBox(height: 12),

        // Description
        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFFA0A0B8),
            fontSize: 16,
          ),
        ).animate().fadeIn(duration: 400.ms).moveY(begin: 20, end: 0, delay: 400.ms),
      ],
    );
  }
}
