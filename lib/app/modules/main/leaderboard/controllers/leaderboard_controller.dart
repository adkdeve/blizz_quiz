import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LeaderboardController extends GetxController {
  final searchController = TextEditingController();
  final dateController = TextEditingController();
  RxString activeTab = 'daily'.obs;

  final List<Map<String, dynamic>> dailyList = [
    {"rank": 1, "name": "nelli33", "prize": "\$50", "points": 15, "time": "81.51s"},
    {"rank": 2, "name": "vincentassssss", "prize": "\$25", "points": 15, "time": "92.68s"},
    {"rank": 3, "name": "ianpem", "prize": "\$15", "points": 14, "time": "46.08s"},
    {"rank": 4, "name": "Sarah Chen", "prize": "\$10", "points": 14, "time": "55.23s"},
    {"rank": 24, "name": "You (Alex)", "prize": "\$0", "points": 10, "time": "89.12s", "isUser": true},
  ];

  final List<Map<String, dynamic>> weeklyList = [
    {"rank": 1, "name": "Emma Wilson", "prize": "\$450", "points": 95, "time": "62.34s"},
    {"rank": 2, "name": "Sarah Chen", "prize": "\$300", "points": 92, "time": "65.12s"},
    {"rank": 3, "name": "Marcus Johnson", "prize": "\$200", "points": 89, "time": "58.90s"},
    {"rank": 18, "name": "You (Alex)", "prize": "\$15", "points": 68, "time": "78.90s", "isUser": true},
  ];

  void switchTab(String tab) => activeTab.value = tab;
}
