import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class PrivacyView extends StatelessWidget {

  const PrivacyView({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFF0B0820);
    const cardColor = Color(0xFF1A1535);
    const borderColor = Color(0xFF2D2055);
    const primaryColor = Color(0xFF6C5CE7);
    const textSecondary = Color(0xFFA0A0B8);

    TextStyle headingStyle(double size) => GoogleFonts.inter(
      color: Colors.white,
      fontSize: size,
      fontWeight: FontWeight.w600,
    );

    TextStyle bodyStyle() => GoogleFonts.inter(
      color: textSecondary,
      height: 1.5,
    );

    Widget section({
      required String title,
      required Widget child,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: headingStyle(18)),
          const SizedBox(height: 12),
          child,
        ],
      );
    }

    Widget card(Widget child) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        padding: const EdgeInsets.all(20),
        child: child,
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Column(
        children: [
          // Header
          Container(
            decoration: const BoxDecoration(
              color: cardColor,
              border: Border(
                bottom: BorderSide(color: borderColor),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(16, 50, 16, 12),
            child: Row(
              children: [
                IconButton(
                  onPressed: Get.back,
                  icon: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    LucideIcons.shield,
                    color: primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Text("Privacy Policy", style: headingStyle(20)),
              ],
            ),
          ),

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

          // Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  card(Text(
                    "Welcome to Blizz Quiz. We respect your privacy and are committed to protecting your personal data. This privacy policy will inform you about how we look after your personal data when you visit our platform and tell you about your privacy rights and how the law protects you.",
                    style: bodyStyle(),
                  )),
                  const SizedBox(height: 20),

                  // Section 1
                  section(
                    title: "1. Information We Collect",
                    child: card(
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Personal Information",
                              style: headingStyle(16)),
                          const SizedBox(height: 8),
                          ...[
                            "Name and username",
                            "Email address",
                            "Phone number",
                            "Password (encrypted)",
                            "Payment information",
                          ].map((e) => _bullet(e, bodyStyle())),
                          const SizedBox(height: 16),
                          Text("Usage Information", style: headingStyle(16)),
                          const SizedBox(height: 8),
                          ...[
                            "Quiz participation and scores",
                            "Leaderboard rankings",
                            "Referral activity",
                            "Login activity and device information",
                          ].map((e) => _bullet(e, bodyStyle())),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Section 2
                  section(
                    title: "2. How We Use Your Information",
                    child: card(Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...[
                          "To provide and maintain our service",
                          "To manage your account and authentication",
                          "To process quiz participation and prize distribution",
                          "To send you notifications about quiz times and results",
                          "To track referrals and reward earnings",
                          "To improve our platform and user experience",
                          "To comply with legal obligations",
                        ].map((e) => _bullet(e, bodyStyle())),
                      ],
                    )),
                  ),
                  const SizedBox(height: 20),

                  // Section 3 - Data Security
                  section(
                    title: "3. Data Security",
                    child: card(Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "We implement appropriate technical and organizational security measures to protect your personal data, including:",
                          style: bodyStyle(),
                        ),
                        const SizedBox(height: 8),
                        ...[
                          "Encryption of sensitive data",
                          "Secure password storage using industry-standard hashing",
                          "Regular security audits and updates",
                          "Restricted access to personal data",
                          "Secure payment processing through trusted providers",
                        ].map((e) => _bullet(e, bodyStyle())),
                      ],
                    )),
                  ),
                  const SizedBox(height: 20),

                  // Section 4 - Data Sharing
                  section(
                    title: "4. Data Sharing and Disclosure",
                    child: card(Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("We may share your information with:",
                            style: bodyStyle()),
                        const SizedBox(height: 8),
                        ...[
                          "Payment processors for prize distribution",
                          "Service providers who assist in operating our platform",
                          "Law enforcement when required by law",
                          "Other users (only public information like username and rankings)",
                        ].map((e) => _bullet(e, bodyStyle())),
                        const SizedBox(height: 8),
                        Text("We do not sell your personal information to third parties.",
                            style: bodyStyle()),
                      ],
                    )),
                  ),
                  const SizedBox(height: 20),

                  // Section 5 - Rights
                  section(
                    title: "5. Your Rights",
                    child: card(Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("You have the right to:", style: bodyStyle()),
                        const SizedBox(height: 8),
                        ...[
                          "Access your personal data",
                          "Correct inaccurate data",
                          "Request deletion of your data",
                          "Object to processing of your data",
                          "Request data portability",
                          "Withdraw consent at any time",
                        ].map((e) => _bullet(e, bodyStyle())),
                      ],
                    )),
                  ),
                  const SizedBox(height: 20),

                  // Section 6 - Cookies
                  section(
                    title: "6. Cookies and Tracking",
                    child: card(Text(
                      "We use cookies and similar tracking technologies to track activity on our platform and store certain information. You can instruct your browser to refuse all cookies or to indicate when a cookie is being sent.",
                      style: bodyStyle(),
                    )),
                  ),
                  const SizedBox(height: 20),

                  // Section 7 - Children
                  section(
                    title: "7. Children's Privacy",
                    child: card(Text(
                      "Our service is not intended for children under 18 years of age. We do not knowingly collect personal information from children. If you are a parent or guardian and believe your child has provided us with personal data, please contact us.",
                      style: bodyStyle(),
                    )),
                  ),
                  const SizedBox(height: 20),

                  // Section 8 - Changes
                  section(
                    title: "8. Changes to This Policy",
                    child: card(Text(
                      "We may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page and updating the “Last Updated” date. You are advised to review this Privacy Policy periodically for any changes.",
                      style: bodyStyle(),
                    )),
                  ),
                  const SizedBox(height: 20),

                  // Section 9 - Contact
                  section(
                    title: "9. Contact Us",
                    child: card(Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "If you have any questions about this Privacy Policy, please contact us:",
                          style: bodyStyle(),
                        ),
                        const SizedBox(height: 8),
                        Text("📧 Email: privacy@blizzquiz.com",
                            style: headingStyle(14)),
                        Text("📞 Phone: +1 (555) 123-4567",
                            style: headingStyle(14)),
                        Text("🏢 Address: 123 Quiz Street, San Francisco, CA 94102",
                            style: headingStyle(14)),
                      ],
                    )),
                  ),
                  const SizedBox(height: 40),
                ],
              ).animate().fadeIn(duration: 400.ms).move(begin: const Offset(0, 20), end: Offset.zero),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bullet(String text, TextStyle style) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(color: Color(0xFFA0A0B8))),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }
}
