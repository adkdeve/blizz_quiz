// lib/app/modules/auth/views/signup_view.dart
import 'package:blizz_app/app/modules/auth/controllers/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

// Import your custom widgets - adjust the paths if needed
import '../../../../common/widgets/custom_input.dart';
import '../../../../common/widgets/custom_checkbox.dart';

class SignUpView extends GetView<SignUpController> {
  final void Function(String email) onSignUpComplete;
  final VoidCallback onLoginClick;
  final VoidCallback onPrivacyPolicyClick;
  final VoidCallback onTermsClick;

  const SignUpView({
    super.key,
    required this.onSignUpComplete,
    required this.onLoginClick,
    required this.onPrivacyPolicyClick,
    required this.onTermsClick,
  });

  static const bg = Color(0xFF0B0820);
  static const accent = Color(0xFF6C5CE7);
  static const accentDark = Color(0xFF5B4CD6);
  static const inputBorder = Color(0xFF2D2055);
  static const card = Color(0xFF252045);
  static const hint = Color(0xFFA0A0B8);
  static const danger = Color(0xFFEF4444);
  static const success = Color(0xFF2ECC71);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Animate( // entrance animation similar to motion.div
            effects: [
              FadeEffect(duration: 400.ms),
              MoveEffect(begin: Offset(0, 20), end: Offset(0, 0), duration: 400.ms)
            ],
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 6),
                  const Text(
                    'Sign Up to Play & Win!',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Create your account and start earning',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: hint, fontSize: 13),
                  ),
                  const SizedBox(height: 28),

                  Form(
                    child: Column(
                      children: [
                        // Name + Username (two columns)
                        _twoColumnRow(
                          left: _buildCustomInput(
                            controller: controller.nameCtrl,
                            hint: 'Name',
                            icon: LucideIcons.user,
                            errorKey: 'name',
                          ),
                          right: _buildCustomInput(
                            controller: controller.usernameCtrl,
                            hint: 'Username',
                            icon: LucideIcons.user,
                            errorKey: 'username',
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Email
                        _buildCustomInput(
                          controller: controller.emailCtrl,
                          hint: 'Enter your email address',
                          icon: LucideIcons.mail,
                          keyboardType: TextInputType.emailAddress,
                          errorKey: 'email',
                        ),

                        const SizedBox(height: 18),

                        // Phone row
                        _buildPhoneRow(),

                        const SizedBox(height: 18),

                        // Password
                        _buildPasswordField(),

                        const SizedBox(height: 14),

                        // Terms row
                        _buildTermsRow(),

                        Obx(() {
                          final err = controller.errors['terms'];
                          if (err == null) return const SizedBox.shrink();
                          return Padding(
                            padding: const EdgeInsets.only(top: 6.0, left: 6),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(err, style: const TextStyle(color: danger, fontSize: 12)),
                            ),
                          );
                        }),

                        const SizedBox(height: 16),

                        // reCAPTCHA simulation
                        _buildRecaptchaButton(),

                        const SizedBox(height: 22),

                        // Sign Up Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () => controller.submit(() => onSignUpComplete(controller.emailCtrl.text.trim())),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accent,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 0,
                            ).copyWith(
                              overlayColor: MaterialStateProperty.resolveWith((states) {
                                if (states.contains(MaterialState.pressed)) return accentDark.withOpacity(0.9);
                                return null;
                              }),
                            ),
                            child: const Text('Sign Up', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Login link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('Already have an account? ', style: TextStyle(color: hint, fontSize: 13)),
                            GestureDetector(
                              onTap: onLoginClick,
                              child: const Text('Login Here', style: TextStyle(color: accent, fontSize: 13, decoration: TextDecoration.underline)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _twoColumnRow({required Widget left, required Widget right}) {
    return Row(
      children: [
        Expanded(child: left),
        const SizedBox(width: 12),
        Expanded(child: right),
      ],
    );
  }

  // Uses your CustomInput widget
  Widget _buildCustomInput({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    String? errorKey,
    TextInputType keyboardType = TextInputType.text,
    bool obscure = false,
    Widget? suffix,
  }) {
    return Obx(() {
      final err = errorKey == null ? null : this.controller.errors[errorKey];
      return CustomInput(
        controller: controller,
        placeholder: hint,
        keyboardType: keyboardType,
        obscureText: obscure,
        errorText: err,
        prefix: Padding(
          padding: const EdgeInsets.only(left: 8.0, right: 8.0),
          child: Icon(icon, color: Colors.grey, size: 18),
        ),
        suffix: suffix,
        transparent: true,
        onChanged: (v) {
          if (errorKey != null) this.controller.clearError(errorKey);
        },
      );
    });
  }

  Widget _buildPhoneRow() {
    return Obx(() {
      final err = controller.errors['phoneNumber'];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                Icon(LucideIcons.phone, color: hint, size: 18),
                const SizedBox(width: 12),
                // Country selector - static now
                TextButton(
                  onPressed: () {
                    // TODO: country picker
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(44, 24),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    foregroundColor: Colors.white,
                  ),
                  child: Row(
                    children: [
                      const Text('🇺🇸', style: TextStyle(fontSize: 16)),
                      const SizedBox(width: 6),
                      Obx(() => Text(controller.countryCode.value, style: const TextStyle(color: Colors.white))),
                      const SizedBox(width: 6),
                      Icon(LucideIcons.chevronDown, color: hint, size: 14),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(width: 1, height: 20, color: accent),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomInput(
                    controller: controller.phoneCtrl,
                    placeholder: 'Phone number',
                    keyboardType: TextInputType.phone,
                    transparent: true,
                    onChanged: (_) => controller.clearError('phoneNumber'),
                  ),
                ),
              ],
            ),
          ),
          if (err != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 6),
              child: Text(err, style: const TextStyle(color: danger, fontSize: 12)),
            ),
        ],
      );
    });
  }

  Widget _buildPasswordField() {
    return Obx(() {
      return _buildCustomInput(
        controller: controller.passwordCtrl,
        hint: 'Create a password',
        icon: LucideIcons.lock,
        obscure: !controller.showPassword.value,
        errorKey: 'password',
        suffix: IconButton(
          splashRadius: 18,
          onPressed: () => controller.showPassword.toggle(),
          icon: Icon(
            controller.showPassword.value ? LucideIcons.eyeOff : LucideIcons.eye,
            color: hint,
            size: 18,
          ),
        ),
      );
    });
  }

  Widget _buildTermsRow() {
    return Obx(() {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Use your CustomCheckbox widget
          CustomCheckbox(
            value: controller.agreeToTerms.value,
            onChanged: (v) => controller.agreeToTerms.value = v,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Wrap(
              children: [
                const Text('I agree to the ', style: TextStyle(color: Colors.white, fontSize: 13)),
                GestureDetector(
                  onTap: onTermsClick,
                  child: const Text('Terms and Conditions', style: TextStyle(color: accent, decoration: TextDecoration.underline)),
                ),
                const Text(' and ', style: TextStyle(color: Colors.white, fontSize: 13)),
                GestureDetector(
                  onTap: onPrivacyPolicyClick,
                  child: const Text('Privacy Policy', style: TextStyle(color: accent, decoration: TextDecoration.underline)),
                ),
                const Text('.', style: TextStyle(color: Colors.white, fontSize: 13)),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _buildRecaptchaButton() {
    return Obx(() {
      final verified = controller.recaptchaVerified.value;
      return GestureDetector(
        onTap: verified ? null : controller.simulateRecaptcha,
        child: Opacity(
          opacity: verified ? 0.6 : 1.0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: card,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: inputBorder),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    border: Border.all(color: verified ? success : accent, width: 2),
                    color: verified ? success : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: verified ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
                ),
                const SizedBox(width: 10),
                const Text("I'm not a robot", style: TextStyle(color: Colors.white, fontSize: 14)),
              ],
            ),
          ),
        ),
      );
    });
  }
}
