import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class TermsConditionsView extends StatelessWidget {

  const TermsConditionsView({super.key});

  @override
  Widget build(BuildContext context) {
    final Color bgDark = const Color(0xFF0B0820);
    final Color cardBg = const Color(0xFF1A1535);
    final Color borderColor = const Color(0xFF2D2055);
    final Color accent = const Color(0xFF6C5CE7);
    final Color textLight = const Color(0xFFA0A0B8);
    const textSecondary = Color(0xFFA0A0B8);


    return Scaffold(
      backgroundColor: bgDark,
      body: Column(
        children: [
          // Header
          Container(
            decoration: BoxDecoration(
              color: cardBg,
              border: Border(
                bottom: BorderSide(color: borderColor),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(16, 50, 16, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: Get.back,
                  icon: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white, size: 20),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: accent.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.description, color: accent, size: 22),
                ),
                const SizedBox(width: 10),
                const Text(
                  "Terms & Conditions",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),

          // Last updated
          Padding(
            padding: const EdgeInsets.only(left: 72, top: 4, bottom: 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Last Updated: October 13, 2025",
                style: GoogleFonts.inter(
                  color: textSecondary,
                  fontSize: 13,
                ),
              ),
            ),
          ),

          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _sectionCard(
                    "Welcome to Blizz Quiz! These Terms and Conditions govern your use of our daily trivia platform. By accessing or using Blizz Quiz, you agree to be bound by these terms. If you disagree with any part of these terms, you may not access our service.",
                    cardBg,
                    borderColor,
                    textLight,
                  ),
                  const SizedBox(height: 16),
                  _section(
                    title: "1. Acceptance of Terms",
                    content:
                    "By creating an account and using Blizz Quiz, you confirm that you are at least 18 years old and have the legal capacity to enter into these terms. You agree to provide accurate, current, and complete information during registration and to update such information to keep it accurate, current, and complete.",
                    cardBg: cardBg,
                    borderColor: borderColor,
                    textLight: textLight,
                  ),
                  const SizedBox(height: 16),
                  _rulesSection(cardBg, borderColor, textLight),
                  const SizedBox(height: 16),
                  _prizeSection(cardBg, borderColor, textLight),
                  const SizedBox(height: 16),
                  _subscriptionSection(cardBg, borderColor, textLight),
                  const SizedBox(height: 16),
                  _referralSection(cardBg, borderColor, textLight),
                  const SizedBox(height: 16),
                  _ipSection(cardBg, borderColor, textLight),
                  const SizedBox(height: 16),
                  _prohibitedSection(cardBg, borderColor, textLight),
                  const SizedBox(height: 16),
                  _disclaimerSection(cardBg, borderColor, textLight),
                  const SizedBox(height: 16),
                  _liabilitySection(cardBg, borderColor, textLight),
                  const SizedBox(height: 16),
                  _terminationSection(cardBg, borderColor, textLight),
                  const SizedBox(height: 16),
                  _changesSection(cardBg, borderColor, textLight),
                  const SizedBox(height: 16),
                  _lawSection(cardBg, borderColor, textLight),
                  const SizedBox(height: 16),
                  _contactSection(cardBg, borderColor, textLight),
                  const SizedBox(height: 24),
                ]
                    .animate(interval: 50.ms)
                    .fadeIn(duration: 300.ms)
                    .move(begin: const Offset(0, 20), end: Offset.zero),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Reusable UI sections

  Widget _sectionCard(
      String text, Color bg, Color border, Color textLight) {
    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Text(text, style: TextStyle(color: textLight, height: 1.5)),
    );
  }

  Widget _section({
    required String title,
    required String content,
    required Color cardBg,
    required Color borderColor,
    required Color textLight,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(color: Colors.white, fontSize: 16)),
        const SizedBox(height: 8),
        _sectionCard(content, cardBg, borderColor, textLight),
      ],
    );
  }

  Widget _rulesSection(Color bg, Color border, Color textLight) {
    return _section(
      title: "3. Quiz Participation Rules",
      content:
      "Eligibility:\n- Must be 18 years or older\n- One account per person\n- Must reside in eligible countries\n\nFair Play:\n- No cheating, hacking, or exploiting bugs\n- No bots or automation tools\n- No collusion or multiple accounts\n\nViolations:\nViolation of these rules may result in suspension or ban.",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }

  Widget _prizeSection(Color bg, Color border, Color textLight) {
    return _section(
      title: "4. Prize Distribution",
      content:
      "- Prizes based on leaderboard rankings\n- Subject to change\n- Distributed within 7 business days\n- Taxes are winner's responsibility",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }

  Widget _subscriptionSection(Color bg, Color border, Color textLight) {
    return _section(
      title: "5. Subscription and Payments",
      content:
      "- Premium membership billed in advance\n- Auto-renew unless canceled\n- Refunds follow our refund policy\n- Cancellation takes effect next billing cycle",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }

  Widget _referralSection(Color bg, Color border, Color textLight) {
    return _section(
      title: "6. Referral Program",
      content:
      "- Earn rewards by inviting friends\n- Fraudulent referrals prohibited\n- Terms may change anytime",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }

  Widget _ipSection(Color bg, Color border, Color textLight) {
    return _section(
      title: "7. Intellectual Property",
      content:
      "All content on Blizz Quiz is owned by or licensed to us and is protected by copyright laws.",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }

  Widget _prohibitedSection(Color bg, Color border, Color textLight) {
    return _section(
      title: "8. Prohibited Conduct",
      content:
      "- No harassment or abuse\n- No hacking or malware\n- No fraud\n- No commercial use without consent",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }

  Widget _disclaimerSection(Color bg, Color border, Color textLight) {
    return _section(
      title: "9. Disclaimer of Warranties",
      content:
      "Blizz Quiz is provided 'as is'. We do not guarantee uninterrupted or error-free service.",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }

  Widget _liabilitySection(Color bg, Color border, Color textLight) {
    return _section(
      title: "10. Limitation of Liability",
      content:
      "We are not liable for indirect or consequential damages arising from your use of the service.",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }

  Widget _terminationSection(Color bg, Color border, Color textLight) {
    return _section(
      title: "11. Termination",
      content:
      "We may suspend or terminate your account for violations of these terms at any time.",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }

  Widget _changesSection(Color bg, Color border, Color textLight) {
    return _section(
      title: "12. Changes to Terms",
      content:
      "We may modify these terms at any time. Continued use constitutes acceptance of the new terms.",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }

  Widget _lawSection(Color bg, Color border, Color textLight) {
    return _section(
      title: "13. Governing Law",
      content:
      "These terms are governed by the laws of California, USA. Disputes resolved in San Francisco courts.",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }

  Widget _contactSection(Color bg, Color border, Color textLight) {
    return _section(
      title: "14. Contact Information",
      content:
      "📧 legal@blizzquiz.com\n📞 +1 (555) 123-4567\n🏢 123 Quiz Street, San Francisco, CA 94102",
      cardBg: bg,
      borderColor: border,
      textLight: textLight,
    );
  }
}
