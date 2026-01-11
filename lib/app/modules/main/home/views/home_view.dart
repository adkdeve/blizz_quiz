import 'package:blizz_app/app/core/core.dart';
import 'package:blizz_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:collection/collection.dart';

class HomeView extends StatelessWidget {
  final VoidCallback onStartQuiz;

  const HomeView({super.key, required this.onStartQuiz});

  @override
  Widget build(BuildContext context) {
    const bgDeep = Color(0xFF0B0820);
    const cardBg = Color(0xFF1A1535);
    const borderPurple = Color(0xFF2D2055);
    const accentPurple = Color(0xFF6C5CE7);
    const lightPurple = Color(0xFFA78BFA);
    const green = Color(0xFF2ECC71);
    const gold = Color(0xFFFFD700);
    const mutedText = Color(0xFFA0A0B8);
    const red = Color(0xFFEF4444);

    final quizHistory = [
      {
        "id": 1,
        "title": "Daily Trivia Challenge",
        "date": "Oct 20, 2025",
        "time": "2:30 PM",
        "status": "passed",
        "points": 85
      },
      {
        "id": 2,
        "title": "General Knowledge Quiz",
        "date": "Oct 19, 2025",
        "time": "3:15 PM",
        "status": "passed",
        "points": 92
      },
      {
        "id": 3,
        "title": "Science & Tech Quiz",
        "date": "Oct 18, 2025",
        "time": "1:45 PM",
        "status": "failed",
        "points": 45
      },
      {
        "id": 4,
        "title": "History Quiz",
        "date": "Oct 17, 2025",
        "time": "4:20 PM",
        "status": "completed",
        "points": 78
      },
      {
        "id": 5,
        "title": "Sports Trivia",
        "date": "Oct 16, 2025",
        "time": "11:30 AM",
        "status": "passed",
        "points": 88
      },
    ];

    return Scaffold(
      backgroundColor: bgDeep,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🌈 Header Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [cardBg, Colors.transparent],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome Text + Icons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Welcome Back, Alex! 👋",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 4),
                            Text("Ready for today's challenge?",
                                style: TextStyle(color: mutedText)),
                          ],
                        ),
                        Row(
                          children: [
                            _IconCircleButton(
                              icon: Icons.notifications,
                              onTap: () => Get.toNamed(Routes.NOTIFICATION),
                            ),
                            const SizedBox(width: 8),
                            _IconCircleButton(
                              icon: Icons.message,
                              onTap: () => Get.toNamed(Routes.CHAT_SCREEN),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // 💎 Stats Cards
                    Row(
                      children: const [
                        Expanded(
                            child: _StatCard(
                              icon: Icons.attach_money,
                              iconColor: green,
                              title: "\$127.50",
                              subtitle: "Total Earned",
                              delayMs: 100,
                            )),
                        SizedBox(width: 10),
                        Expanded(
                            child: _StatCard(
                              icon: Icons.trending_up,
                              iconColor: accentPurple,
                              title: "#24",
                              subtitle: "Your Rank",
                              delayMs: 200,
                            )),
                        SizedBox(width: 10),
                        Expanded(
                            child: _StatCard(
                              icon: Icons.emoji_events,
                              iconColor: lightPurple,
                              title: "1,240",
                              subtitle: "Total Points",
                              delayMs: 300,
                            )),
                      ],
                    ),
                  ],
                ),
              ),

              30.sbh,

              // 🧠 Daily Quiz Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Transform.translate(
                  offset: const Offset(0, -22),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [accentPurple, lightPurple],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    "Daily Quiz Challenge",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  Text("October 13, 2025",
                                      style: TextStyle(color: Colors.white70)),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: bgDeep,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: const [
                                  Icon(Icons.schedule, color: accentPurple, size: 16),
                                  SizedBox(width: 6),
                                  Text("18:42:15", style: TextStyle(color: Colors.white, fontSize: 13)),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: const [
                                  Text("Prize Pool Today", style: TextStyle(color: Colors.white)),
                                  Text("\$5,000", style: TextStyle(color: Colors.white)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: const [
                                  Text("Active Players", style: TextStyle(color: Colors.white)),
                                  Text("2,847", style: TextStyle(color: Colors.white)),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 12),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: onStartQuiz,
                            icon: const Icon(Icons.play_arrow, color: Color(0xFF6C5CE7)),
                            label: const Text("Start Quiz Now", style: TextStyle(color: Colors.black)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 350.ms).scale(delay: 200.ms, duration: 350.ms),
                ),
              ),

              // 📊 Your Progress
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: borderPurple),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Weekly Goal",
                              style: TextStyle(color: Colors.white)),
                          Text("5/7 Days",
                              style: TextStyle(color: accentPurple)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const _ProgressBar(value: 0.71),
                      const SizedBox(height: 8),
                      const Text(
                        "Complete 2 more quizzes this week to unlock bonus rewards!",
                        style: TextStyle(color: mutedText, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),

              // 🧾 Quiz History
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Quiz History",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    ...quizHistory.mapIndexed((index, quiz) {
                      final status = quiz["status"] as String;
                      final color = status == "passed"
                          ? green
                          : status == "failed"
                          ? red
                          : accentPurple;
                      final icon = status == "failed"
                          ? Icons.cancel
                          : Icons.check_circle;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: cardBg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: borderPurple),
                        ),
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(quiz["title"].toString(),
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500)),
                                      const SizedBox(height: 4),
                                      Text(
                                        "${quiz["date"]} • ${quiz["time"]}",
                                        style: const TextStyle(
                                            color: mutedText, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: color.withOpacity(0.2),
                                    border: Border.all(
                                        color: color.withOpacity(0.4)),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(icon, color: color, size: 14),
                                      const SizedBox(width: 4),
                                      Text(status,
                                          style: TextStyle(
                                              color: color, fontSize: 12)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Divider(color: borderPurple, thickness: 0.7),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Points Earned",
                                    style: TextStyle(
                                        color: mutedText, fontSize: 13)),
                                Text("+${quiz["points"]} pts",
                                    style: const TextStyle(
                                        color: gold, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: Duration(milliseconds: (index * 100).toInt()));
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ---------- Helper Widgets ----------
class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final int delayMs;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.delayMs = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1535),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2D2055)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(height: 8),
          Text(title,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(subtitle,
              style: const TextStyle(color: Color(0xFFA0A0B8), fontSize: 12)),
        ],
      ),
    ).animate().fadeIn(delay: delayMs.ms);
  }
}

class _IconCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _IconCircleButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1535),
              border: Border.all(color: const Color(0xFF2D2055)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
                color: const Color(0xFFEF4444),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black)),
          ),
        ),
      ],
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final double value;

  const _ProgressBar({required this.value});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 8,
        color: Colors.white.withOpacity(0.05),
        child: FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: value.clamp(0.0, 1.0),
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6C5CE7), Color(0xFFA78BFA)],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
