import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../controllers/referral_controller.dart';

class ReferralView extends GetView<ReferralController> {
  const ReferralView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroSection(),
              _buildReferralLink(),
              _buildSummaryCards(),
              _buildReferralList(),
              _buildRewardInfo(),
              _buildHowItWorks(),
            ],
          ),
        ),
      ),
    );
  }

  // 🌟 Hero Section
  Widget _buildHeroSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        children: [
          TweenAnimationBuilder(
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(milliseconds: 800),
            curve: Curves.elasticOut,
            builder: (_, value, child) => Transform.scale(
              scale: value,
              child: Transform.rotate(
                angle: (1 - value) * 3.14,
                child: child,
              ),
            ),
            child: Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFF6C5CE7), Color(0xFFA78BFA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Icon(LucideIcons.zap, color: Colors.white, size: 38),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Refer and Earn',
            style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          const Text(
            'Invite your friends to win, and you\'ll earn rewards too!',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFFA0A0B8)),
          ),
        ],
      ),
    );
  }

  // 🔗 Referral Link Section
  Widget _buildReferralLink() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Obx(() => Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1535),
          border: Border.all(color: const Color(0xFF2D2055)),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Your Referral Link', style: TextStyle(color: Colors.white, fontSize: 13)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    controller.referralLink.value,
                    style: const TextStyle(color: Color(0xFFA0A0B8), fontSize: 13),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  onPressed: controller.copyReferralLink,
                  icon: const Icon(LucideIcons.copy, color: Color(0xFF6C5CE7)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C5CE7),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: controller.copyReferralLink,
                child: const Text('Copy Link', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      )),
    );
  }

  // 📊 Summary Cards
  Widget _buildSummaryCards() {
    final summaries = [
      {'label': 'Total Referrals', 'value': '3'},
      {'label': 'Earnings from Referrals', 'value': '\$55.50'},
      {'label': 'Quiz Winnings from Friends', 'value': '\$127.50'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Referral Summary', style: TextStyle(color: Colors.white, fontSize: 13)),
          const SizedBox(height: 10),
          ...List.generate(
            summaries.length,
                (i) => AnimatedOpacity(
              duration: Duration(milliseconds: 400 + (i * 100)),
              opacity: 1,
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1535),
                  border: Border.all(color: const Color(0xFF2D2055)),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      summaries[i]['label'].toString(),
                      style: const TextStyle(color: Color(0xFFA0A0B8), fontSize: 13),
                    ),
                    Text(
                      summaries[i]['value'].toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🧑‍🤝‍🧑 Referrals List
  Widget _buildReferralList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Obx(
            () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Your Referrals', style: TextStyle(color: Colors.white, fontSize: 13)),
            const SizedBox(height: 8),
            ...controller.referrals.asMap().entries.map((entry) {
              final i = entry.key;
              final referral = entry.value;
              final name = referral['name']?.toString() ?? '';
              final initials = name
                  .split(' ')
                  .map((n) => n.isNotEmpty ? n[0] : '')
                  .join()
                  .toUpperCase();

              return AnimatedContainer(
                duration: Duration(milliseconds: 500 + i * 100),
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1535),
                  border: Border.all(color: const Color(0xFF2D2055)),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [Color(0xFF6C5CE7), Color(0xFFA78BFA)],
                                ),
                              ),
                              child: Center(
                                child: Text(initials, style: const TextStyle(color: Colors.white)),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(name, style: const TextStyle(color: Colors.white, fontSize: 14)),
                                Text(
                                  referral['username']?.toString() ?? '',
                                  style: const TextStyle(color: Color(0xFFA0A0B8), fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              referral['earnings']?.toString() ?? '',
                              style: const TextStyle(color: Color(0xFF2ECC71)),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: (referral['status']?.toString() ?? '') == 'Active'
                                    ? const Color(0xFF2ECC71).withOpacity(0.2)
                                    : const Color(0xFFFFA500).withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                referral['status']?.toString() ?? '',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: (referral['status']?.toString() ?? '') == 'Active'
                                      ? const Color(0xFF2ECC71)
                                      : const Color(0xFFFFA500),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Divider(color: Color(0xFF2D2055), height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Level ${referral['level']?.toString() ?? ''}',
                          style: const TextStyle(color: Color(0xFFA0A0B8), fontSize: 12),
                        ),
                        const Text('50% share', style: TextStyle(color: Color(0xFF6C5CE7), fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  // 🎁 Reward Info Card
  Widget _buildRewardInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6C5CE7), Color(0xFFA78BFA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        padding: const EdgeInsets.all(24),
        child: const Column(
          children: [
            Icon(LucideIcons.gift, size: 48, color: Colors.white),
            SizedBox(height: 12),
            Text('Earn More Together',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            Text(
              'Earn rewards by inviting your friends! The more you invite, the more you earn. You\'ll also earn 50% of their rewarded quiz winnings!',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // ⚡ How It Works Section
  Widget _buildHowItWorks() {
    final items = [
      {
        'icon': LucideIcons.users,
        'color': const Color(0xFF6C5CE7),
        'title': 'Daily Competitions',
        'desc':
        'Every day at 12:00, we bring you a fresh set of exciting quizzes. Answer as many questions correctly as you can and earn points.'
      },
      {
        'icon': LucideIcons.gift,
        'color': const Color(0xFF2ECC71),
        'title': 'Top Winners Daily',
        'desc': 'The 5 highest scorers of the day will win real cash prizes, straight to their accounts!'
      },
      {
        'icon': LucideIcons.zap,
        'color': const Color(0xFFA78BFA),
        'title': 'Weekly Leaderboard',
        'desc':
        'Your performance is tracked daily and added up throughout the week. The top 10 players with the highest cumulative scores will win even bigger cash prizes!'
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('How It Works', style: TextStyle(color: Colors.white, fontSize: 13)),
          const SizedBox(height: 8),
          ...items.map(
                (item) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1535),
                border: Border.all(color: const Color(0xFF2D2055)),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: (item['color'] as Color).withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(item['icon'] as IconData, color: item['color'] as Color, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title']?.toString() ?? '',
                          style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['desc']?.toString() ?? '',
                          style: const TextStyle(color: Color(0xFFA0A0B8), fontSize: 12, height: 1.4),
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
    );
  }
}
