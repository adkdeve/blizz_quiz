import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../common/widgets/onboarding_feature_widget.dart';
import '../../../routes/app_pages.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Obx(() {
            final step = controller.step.value;
            final feature = controller.features[step];
            final color = feature['color'] as Color;

            return Column(
              children: [
                // Back Button
                if (step > 0)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: controller.prevStep,
                      icon: const Icon(LucideIcons.arrowLeft, color: Colors.white),
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFF1A1535),
                      ),
                    ),
                  ),
                const SizedBox(height: 20),

                // Main Content
                Expanded(
                  child: Center(
                    child: OnboardingFeatureWidget(
                      icon: feature['icon'] as IconData,
                      title: feature['title'] as String,
                      description: feature['description'] as String,
                      color: color,
                    ),
                  ),
                ),

                // Progress dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    controller.features.length,
                        (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      width: step == index ? 32 : 8,
                      decoration: BoxDecoration(
                        color: step == index ? color : const Color(0xFF2D2055),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Next / Get Started button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () => controller.nextStep(() => Get.offAllNamed(Routes.SIGNUP)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C5CE7),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          step == controller.features.length - 1
                              ? "Get Started"
                              : "Next",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(LucideIcons.chevronRight, color: Colors.white, size: 20),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 32),
              ],
            );
          }),
        ),
      ),
    );
  }
}
