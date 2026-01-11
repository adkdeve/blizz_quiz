import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/change_password_controller.dart';

class ChangePasswordView extends GetView<ChangePasswordController> {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final Color bg = const Color(0xFF0B0820);
    final Color panel = const Color(0xFF1A1535);
    final Color border = const Color(0xFF2D2055);
    final Color accent = const Color(0xFF6C5CE7);
    final Color accent2 = const Color(0xFFA78BFA);
    final Color muted = const Color(0xFFA0A0B8);
    final Color okGreen = const Color(0xFF2ECC71);
    final Color danger = const Color(0xFFEF4444);

    Get.put(ChangePasswordController());

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: panel,
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
              child: Row(
                children: [
                  IconButton(
                    onPressed: Get.back,
                    icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                    splashRadius: 22,
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Change Password',
                          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text('Update your account password',
                          style: TextStyle(color: muted, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Obx(() => Column(
                  children: [
                    // Lock icon
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: accent.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.lock_outline, color: accent, size: 36),
                    ),
                    const SizedBox(height: 20),

                    _buildPasswordField(
                      label: "Current Password",
                      controller: controller.currentPasswordCtrl,
                      show: controller.showCurrent.value,
                      onToggle: () =>
                          controller.showCurrent.toggle(),
                      hint: "Enter current password",
                      colors: (panel, border, accent, muted),
                    ),
                    const SizedBox(height: 16),

                    _buildPasswordField(
                      label: "New Password",
                      controller: controller.newPasswordCtrl,
                      show: controller.showNew.value,
                      onToggle: () => controller.showNew.toggle(),
                      hint: "Enter new password",
                      colors: (panel, border, accent, muted),
                    ),
                    const SizedBox(height: 16),

                    // Password Requirements
                    if (controller.newPasswordCtrl.text.isNotEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: panel,
                          border: Border.all(color: border),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Password Requirements:',
                                style: TextStyle(color: Colors.white, fontSize: 13)),
                            const SizedBox(height: 8),
                            ...controller.requirements.map((req) => Row(
                              children: [
                                Icon(Icons.check_circle,
                                    size: 16,
                                    color: req['met']
                                        ? okGreen
                                        : const Color(0xFF6B7280)),
                                const SizedBox(width: 8),
                                Text(
                                  req['label'],
                                  style: TextStyle(
                                    color: req['met']
                                        ? okGreen
                                        : muted,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            )),
                          ],
                        ),
                      ),
                    const SizedBox(height: 16),

                    _buildPasswordField(
                      label: "Confirm New Password",
                      controller: controller.confirmPasswordCtrl,
                      show: controller.showConfirm.value,
                      onToggle: () =>
                          controller.showConfirm.toggle(),
                      hint: "Confirm new password",
                      colors: (panel, border, accent, muted),
                      borderColor: controller.confirmPasswordCtrl.text.isEmpty
                          ? border
                          : controller.passwordsMatch
                          ? okGreen
                          : danger,
                      helper: controller.confirmPasswordCtrl.text.isEmpty
                          ? null
                          : controller.passwordsMatch
                          ? "Passwords match"
                          : "Passwords do not match",
                      helperColor: controller.passwordsMatch ? okGreen : danger,
                    ),
                    const SizedBox(height: 20),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: controller.currentPasswordCtrl.text.isNotEmpty &&
                            controller.allRequirementsMet &&
                            controller.passwordsMatch &&
                            !controller.isLoading.value
                            ? () => controller.submit(Get.back)
                            : null,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [accent, accent2]),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            constraints:
                            const BoxConstraints(minHeight: 48),
                            child: controller.isLoading.value
                                ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                                : const Text("Update Password",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Help text
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: panel,
                        border: Border.all(color: border),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        "Make sure your new password is strong and unique. Don't use passwords from other accounts.",
                        style: TextStyle(color: muted, fontSize: 13),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required String label,
    required TextEditingController controller,
    required bool show,
    required VoidCallback onToggle,
    required String hint,
    required (Color panel, Color border, Color accent, Color muted) colors,
    Color? borderColor,
    String? helper,
    Color? helperColor,
  }) {
    final (panel, border, accent, muted) = colors;
    final color = borderColor ?? border;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: !show,
          onChanged: (_) => controller
              .text, // triggers rebuild via Obx since TextControllers observed indirectly
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: muted),
            filled: true,
            fillColor: panel,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: color)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                    color: color == border ? accent : color, width: 1.4)),
            suffixIcon: IconButton(
              onPressed: onToggle,
              icon: Icon(show ? Icons.visibility_off : Icons.visibility,
                  color: muted),
            ),
          ),
        ),
        if (helper != null)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(helper, style: TextStyle(color: helperColor, fontSize: 12)),
          ),
      ],
    );
  }
}
