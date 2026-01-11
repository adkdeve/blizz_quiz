import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/models/subscription_plan.dart';
import '../controllers/subscription_controller.dart';

class SubscriptionView extends GetView<SubscriptionController> {
  final VoidCallback onClose;
  const SubscriptionView({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.zero,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.fromLTRB(24, 60, 24, 30),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1A1535), Colors.transparent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Subscription',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // Current Plan
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1535),
                    border: Border.all(color: const Color(0xFF2D2055)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _currentPlanHeader(),
                      const SizedBox(height: 12),
                      ...controller.freePlanFeatures.map((f) {
                        final included = f['included'] as bool;
                        return Row(
                          children: [
                            Icon(
                              included ? Icons.check_circle : Icons.cancel,
                              color: included
                                  ? const Color(0xFF2ECC71)
                                  : Colors.grey,
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              f['text'] as String,
                              style: GoogleFonts.inter(
                                color: included
                                    ? Colors.white
                                    : const Color(0xFFA0A0B8),
                                decoration: included
                                    ? null
                                    : TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Premium Plans Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    const Icon(Icons.emoji_events,
                        color: Color(0xFFFFD700), size: 20),
                    const SizedBox(width: 8),
                    Text('Upgrade to Premium',
                        style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Premium Plans List (Reactive)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Obx(
                      () => Column(
                    children: controller.plans.map((SubscriptionPlan plan) {
                      final isSelected =
                          controller.selectedPlan.value == plan.id;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF6C5CE7).withOpacity(0.2)
                              : const Color(0xFF1A1535),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF6C5CE7)
                                : const Color(0xFF2D2055),
                            width: 2,
                          ),
                        ),
                        child: InkWell(
                          onTap: () => controller.selectPlan(plan.id),
                          borderRadius: BorderRadius.circular(20),
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _planHeader(plan, isSelected),
                                const SizedBox(height: 16),
                                ...plan.features.map((f) => Row(
                                  children: [
                                    const Icon(Icons.check_circle,
                                        color: Color(0xFF2ECC71), size: 16),
                                    const SizedBox(width: 8),
                                    Text(
                                      f,
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                )),
                                const SizedBox(height: 12),
                                if (isSelected) _selectedBadge(),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Benefits
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Why Go Premium?',
                        style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500)),
                    const SizedBox(height: 12),
                    _benefitCard(
                      icon: Icons.bolt,
                      title: 'Earn More Money',
                      desc:
                      'Premium members earn up to 3x more points and cash rewards',
                      iconColor: const Color(0xFF6C5CE7),
                    ),
                    const SizedBox(height: 12),
                    _benefitCard(
                      icon: Icons.emoji_events,
                      title: 'Exclusive Access',
                      desc: 'Join special tournaments with bigger prize pools',
                      iconColor: const Color(0xFFA78BFA),
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          ),

          // Bottom CTA
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF0B0820),
                    Color(0xFF0B0820),
                    Colors.transparent
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
              child: Column(
                children: [
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.emoji_events, color: Colors.white),
                    label: Text(
                      'Upgrade to Premium',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C5CE7),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Cancel anytime. 7-day money-back guarantee.',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFA0A0B8),
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Current Plan Header
  Widget _currentPlanHeader() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Current Plan',
              style: GoogleFonts.inter(
                color: const Color(0xFFA0A0B8),
                fontSize: 13,
              )),
          const SizedBox(height: 4),
          Text('Free',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              )),
        ],
      ),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF6C5CE7).withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text('Active',
            style: GoogleFonts.inter(
                color: const Color(0xFF6C5CE7), fontSize: 13)),
      ),
    ],
  );

  // Plan Header
  Widget _planHeader(SubscriptionPlan plan, bool isSelected) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(plan.name,
              style: GoogleFonts.inter(
                  color: Colors.white, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(plan.price,
                  style: GoogleFonts.inter(
                    color: const Color(0xFF6C5CE7),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  )),
              const SizedBox(width: 4),
              Text(plan.period,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFA0A0B8),
                  )),
            ],
          ),
        ],
      ),
      if (plan.savings != null)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF2ECC71),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(plan.savings!,
              style: GoogleFonts.inter(color: Colors.white, fontSize: 13)),
        ),
    ],
  );

  // Selected Badge
  Widget _selectedBadge() => Container(
    alignment: Alignment.center,
    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
    decoration: BoxDecoration(
      color: const Color(0xFF6C5CE7),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.check, color: Colors.white, size: 18),
        const SizedBox(width: 8),
        Text('Selected',
            style: GoogleFonts.inter(color: Colors.white, fontSize: 14)),
      ],
    ),
  );

  // Benefit Card
  Widget _benefitCard({
    required IconData icon,
    required String title,
    required String desc,
    required Color iconColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1535),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2D2055)),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.inter(
                        color: Colors.white, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(desc,
                    style: GoogleFonts.inter(
                        color: const Color(0xFFA0A0B8), fontSize: 13)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
