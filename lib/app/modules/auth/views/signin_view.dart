import 'package:blizz_app/app/modules/auth/controllers/signin_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../common/widgets/custom_input.dart';

class SigninView extends GetView<SignInController> {
  const SigninView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 60),
              // Title + Subtitle
              Text(
                "Welcome Back!",
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              )
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .move(begin: const Offset(0, 20), end: Offset.zero, duration: 400.ms),

              const SizedBox(height: 8),
              Text(
                "Login to continue playing and winning",
                style: GoogleFonts.inter(
                  color: const Color(0xFFA0A0B8),
                  fontSize: 14,
                ),
              )
                  .animate()
                  .fadeIn(duration: 500.ms)
                  .move(begin: const Offset(0, 20), end: Offset.zero, duration: 500.ms),

              const SizedBox(height: 40),

              // Email
              Obx(() {
                return CustomInput(
                  controller: controller.emailCtrl,
                  placeholder: "Enter your email address",
                  keyboardType: TextInputType.emailAddress,
                  errorText: controller.errors['email'],
                  prefix: const Padding(
                    padding: EdgeInsets.only(left: 8.0, right: 8.0),
                    child: Icon(LucideIcons.mail, color: Color(0xFFA0A0B8), size: 18),
                  ),
                  onChanged: (v) => controller.clearError('email'),
                );
              })
                  .animate()
                  .fadeIn(duration: 600.ms)
                  .move(begin: const Offset(0, 20), end: Offset.zero, duration: 600.ms),

              const SizedBox(height: 20),

              // Password
              Obx(() {
                final showPassword = controller.showPassword.value;
                return CustomInput(
                  controller: controller.passwordCtrl,
                  placeholder: "Enter your password",
                  obscureText: !showPassword,
                  errorText: controller.errors['password'],
                  prefix: const Padding(
                    padding: EdgeInsets.only(left: 8.0, right: 8.0),
                    child: Icon(LucideIcons.lock, color: Color(0xFFA0A0B8), size: 18),
                  ),
                  suffix: GestureDetector(
                    onTap: () => controller.togglePasswordVisibility(),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Icon(
                        showPassword ? LucideIcons.eyeOff : LucideIcons.eye,
                        color: const Color(0xFFA0A0B8),
                        size: 18,
                      ),
                    ),
                  ),
                  onChanged: (v) => controller.clearError('password'),
                );
              })
                  .animate()
                  .fadeIn(duration: 700.ms)
                  .move(begin: const Offset(0, 20), end: Offset.zero, duration: 700.ms),

              const SizedBox(height: 10),

              // Forgot Password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Fluttertoast.showToast(
                      msg: "Password reset link would be sent to your email.",
                      backgroundColor: Colors.grey[900],
                      textColor: Colors.white,
                    );
                  },
                  child: const Text(
                    "Forgot Password?",
                    style: TextStyle(color: Color(0xFF6C5CE7), fontSize: 14),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Login Button
              GestureDetector(
                onTap: controller.loginUser,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6C5CE7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "Login",
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              )
                  .animate()
                  .fadeIn(duration: 800.ms)
                  .move(begin: const Offset(0, 20), end: Offset.zero, duration: 800.ms),

              const SizedBox(height: 20),

              // Sign Up Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Color(0xFFA0A0B8)),
                  ),
                  GestureDetector(
                    onTap: controller.goToSignUp,
                    child: const Text(
                      "Sign Up Here",
                      style: TextStyle(color: Color(0xFF6C5CE7)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
