import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/support_controller.dart';

class SupportView extends GetView<SupportController> {
  const SupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1535),
        title: const Text(
          "Support Chat",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: Get.back,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(22),
          child: Obx(
                () => Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 16, bottom: 6),
                child: Text(
                  controller.isConnecting.value
                      ? "Connecting..."
                      : "Ready to help",
                  style: const TextStyle(
                    color: Color(0xFF6C5CE7),
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // 💬 Icon
            Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF6C5CE7).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Icon(
                  Icons.chat_bubble_outline,
                  color: Color(0xFF6C5CE7),
                  size: 40,
                ),
              ),
            ),
            const SizedBox(height: 20),

            const Center(
              child: Text(
                "How can we help you?",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                "Tell us about your issue and we'll connect you with support",
                style: TextStyle(color: Color(0xFFA0A0B8), fontSize: 13),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 30),

            // 🧩 Issue Type Dropdown
            const Text(
              "Select Issue Type",
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
            const SizedBox(height: 8),

            // Make dropdown full width
            Obx(
                  () => Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1535),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF2D2055)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    dropdownColor: const Color(0xFF1A1535),
                    value: controller.issueType.value.isEmpty
                        ? null
                        : controller.issueType.value,
                    hint: const Text(
                      "Choose an issue type",
                      style: TextStyle(color: Color(0xFFA0A0B8)),
                    ),
                    items: controller.issueOptions.map((type) {
                      return DropdownMenuItem(
                        value: type,
                        child: Text(
                          type,
                          style: const TextStyle(color: Colors.white),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) controller.issueType.value = value;
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // 📝 Description Field
            const Text(
              "Describe your issue",
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
            const SizedBox(height: 8),

            TextField(
              controller: controller.descriptionController,
              maxLines: 6,
              onChanged: (v) => controller.descriptionLength.value = v.length,
              decoration: InputDecoration(
                hintText: "Please describe what you need help with...",
                hintStyle: const TextStyle(color: Color(0xFFA0A0B8)),
                filled: true,
                fillColor: const Color(0xFF1A1535),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF2D2055)),
                ),
              ),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 6),
            Obx(
                  () => Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "${controller.descriptionLength.value}/500 characters",
                  style: const TextStyle(
                    color: Color(0xFFA0A0B8),
                    fontSize: 12,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),

            // 📩 Info Box — full width
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1535),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF2D2055)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "📧 Email Support",
                    style: TextStyle(color: Colors.white, fontSize: 13),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "support@blizzquiz.com",
                    style: TextStyle(color: Color(0xFF6C5CE7)),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "🕒 Response Time",
                    style: TextStyle(color: Colors.white, fontSize: 13),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Usually within 2-4 hours",
                    style: TextStyle(color: Color(0xFFA0A0B8)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 🚀 Start Chat Button
            Obx(
                  () => ElevatedButton(
                onPressed: controller.isConnecting.value
                    ? null
                    : () => controller.startChat(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C5CE7),
                  disabledBackgroundColor:
                  const Color(0xFF6C5CE7).withOpacity(0.5),
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: controller.isConnecting.value
                    ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Connecting to Support...",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                )
                    : const Text(
                  "Start Chat",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
