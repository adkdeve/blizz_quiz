import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:blizz_app/app/modules/main/leaderboard/controllers/leaderboard_controller.dart';

class LeaderboardView extends GetView<LeaderboardController> {
  const LeaderboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1535),
        elevation: 0,
        title: const Text(
          'Leaderboard',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: false,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                /// 🔍 Filter Section
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller.searchController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Search Player",
                          hintStyle:
                          const TextStyle(color: Color(0xFFA0A0B8)),
                          prefixIcon: const Icon(LucideIcons.search,
                              color: Color(0xFFA0A0B8), size: 18),
                          filled: true,
                          fillColor: const Color(0xFF1A1535),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                color: Color(0xFF2D2055), width: 1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                color: Color(0xFF6C5CE7), width: 1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding:
                          const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(LucideIcons.listFilter,
                          color: Colors.white, size: 20),
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFF6C5CE7),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                /// 📅 Date & Reward filter
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller.dateController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "mm/dd/yyyy",
                          hintStyle:
                          const TextStyle(color: Color(0xFFA0A0B8)),
                          prefixIcon: const Icon(LucideIcons.calendar,
                              color: Color(0xFFA0A0B8), size: 18),
                          filled: true,
                          fillColor: const Color(0xFF1A1535),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                color: Color(0xFF2D2055), width: 1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                color: Color(0xFF6C5CE7), width: 1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding:
                          const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1535),
                          border: Border.all(color: const Color(0xFF2D2055)),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(10),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Reward Quiz",
                                  style: TextStyle(color: Colors.white)),
                              SizedBox(width: 6),
                              Icon(LucideIcons.chevronDown,
                                  color: Colors.white, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                /// 🏆 Tabs (Daily / Weekly)
                Obx(() {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _tabButton("Daily", controller.activeTab.value == "daily",
                              () => controller.switchTab("daily")),
                      const SizedBox(width: 8),
                      _tabButton("Weekly",
                          controller.activeTab.value == "weekly",
                              () => controller.switchTab("weekly")),
                    ],
                  );
                }),

                const SizedBox(height: 20),

                /// 🧾 Leaderboard List
                Obx(() {
                  final players = controller.activeTab.value == "daily"
                      ? controller.dailyList
                      : controller.weeklyList;

                  return Column(
                    children: players.map((player) {
                      return _buildPlayerCard(player);
                    }).toList(),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tabButton(String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 40),
        decoration: BoxDecoration(
          color:
          isActive ? const Color(0xFF6C5CE7) : const Color(0xFF1A1535),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF2D2055)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : const Color(0xFFA0A0B8),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildPlayerCard(Map<String, dynamic> player) {
    bool isUser = player['isUser'] ?? false;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isUser
            ? const Color(0xFF6C5CE7).withOpacity(0.1)
            : const Color(0xFF1A1535),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isUser ? const Color(0xFF6C5CE7) : const Color(0xFF2D2055),
        ),
      ),
      child: Column(
        children: [
          /// Rank + Info Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _getRankBadge(player['rank']),
              const SizedBox(width: 10),
              Expanded(
                child: Row(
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
                      alignment: Alignment.center,
                      child: Text(
                        player['name']
                            .toString()
                            .substring(0, 2)
                            .toUpperCase(),
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(player['name'],
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white)),
                          Text("Rank #${player['rank']}",
                              style: const TextStyle(
                                  color: Color(0xFFA0A0B8), fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(player['prize'],
                      style: const TextStyle(
                          color: Color(0xFF2ECC71),
                          fontSize: 16,
                          fontWeight: FontWeight.w600)),
                  const Text("Prize",
                      style:
                      TextStyle(color: Color(0xFFA0A0B8), fontSize: 12)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(color: Color(0xFF2D2055)),
          const SizedBox(height: 8),

          /// Stats row
          Row(
            children: [
              Expanded(
                child: _statBox(
                  icon: LucideIcons.star,
                  label: "Points",
                  value: player['points'].toString(),
                  color: const Color(0xFFFFD700),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _statBox(
                  icon: LucideIcons.clock,
                  label: "Time",
                  value: player['time'],
                  color: const Color(0xFF2ECC71),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _getRankBadge(int rank) {
    if (rank == 1) {
      return _badge(const Color(0xFFFFD700), LucideIcons.trophy);
    } else if (rank == 2) {
      return _badge(const Color(0xFFC0C0C0), LucideIcons.medal);
    } else if (rank == 3) {
      return _badge(const Color(0xFFCD7F32), LucideIcons.medal);
    } else {
      return Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFF252045),
          border: Border.all(color: const Color(0xFF2D2055)),
          borderRadius: BorderRadius.circular(50),
        ),
        alignment: Alignment.center,
        child: Text(
          "#$rank",
          style: const TextStyle(color: Color(0xFFA0A0B8), fontSize: 12),
        ),
      );
    }
  }

  Widget _badge(Color bg, IconData icon) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(50),
        boxShadow: const [
          BoxShadow(color: Colors.black45, blurRadius: 5, offset: Offset(0, 3))
        ],
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 22, color: const Color(0xFF0B0820)),
    );
  }

  Widget _statBox(
      {required IconData icon,
        required String label,
        required String value,
        required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF252045),
        border: Border.all(color: const Color(0xFF2D2055)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: const TextStyle(color: Colors.white, fontSize: 14)),
              Text(label,
                  style: const TextStyle(
                      color: Color(0xFFA0A0B8), fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }
}
