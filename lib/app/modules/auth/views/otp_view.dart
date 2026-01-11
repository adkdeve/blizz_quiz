import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class OTPView extends StatefulWidget {
  final String email;
  final VoidCallback onVerifyComplete;

  const OTPView({super.key, required this.email, required this.onVerifyComplete});

  @override
  State<OTPView> createState() => _OTPViewState();
}

class _OTPViewState extends State<OTPView> {
  final List<TextEditingController> _otpControllers =
  List.generate(4, (_) => TextEditingController());
  int _timeLeft = 57;
  bool _canResend = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timeLeft = 57;
    _canResend = false;
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        setState(() => _timeLeft--);
      } else {
        timer.cancel();
        setState(() => _canResend = true);
      }
    });
  }

  String get _enteredOtp =>
      _otpControllers.map((c) => c.text).join().trim();

  void _handleVerify() {
    if (_enteredOtp.length != 4) {
      Get.offAllNamed(Routes.MAIN);
      return;
    }

    Fluttertoast.showToast(msg: "Email verified successfully!");
    Future.delayed(const Duration(seconds: 1), () {
      widget.onVerifyComplete();
    });
  }

  void _handleResend() {
    if (!_canResend) return;

    Fluttertoast.showToast(msg: "Verification code resent to your email!");
    for (final c in _otpControllers) {
      c.clear();
    }
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _otpControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color bgDark = const Color(0xFF0B0820);
    final Color cardBg = const Color(0xFF1A1535);
    final Color borderColor = const Color(0xFF2D2055);
    final Color accent = const Color(0xFF6C5CE7);
    final Color textLight = const Color(0xFFA0A0B8);

    return Scaffold(
      backgroundColor: bgDark,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Animate(
            effects: [FadeEffect(duration: 300.ms), MoveEffect(begin: const Offset(0, 20))],
            child: Container(
              width: 400,
              decoration: BoxDecoration(
                color: cardBg,
                border: Border.all(color: borderColor),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Verify It's You",
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "We sent a code to ${widget.email}. Enter it here to verify your identity.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Please check your junk folder if you don't receive the code.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: textLight, fontSize: 12),
                  ),
                  const SizedBox(height: 30),

                  // OTP fields
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(4, (index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: SizedBox(
                            width: 60,
                            height: 60,
                            child: TextField(
                              controller: _otpControllers[index],
                              textAlign: TextAlign.center,
                              keyboardType: TextInputType.number,
                              maxLength: 1,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                              decoration: InputDecoration(
                                counterText: '',
                                filled: true,
                                fillColor: const Color(0xFF252045),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: borderColor),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: accent),
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isNotEmpty && index < 3) {
                                  FocusScope.of(context).nextFocus();
                                } else if (value.isEmpty && index > 0) {
                                  FocusScope.of(context).previousFocus();
                                }
                              },
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Timer / Resend
                  _canResend
                      ? GestureDetector(
                    onTap: _handleResend,
                    child: Text(
                      "Resend Code",
                      style: TextStyle(
                        color: accent,
                        fontSize: 14,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  )
                      : Text(
                    "Resend Code in ${_timeLeft}s",
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 25),

                  // Verify button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _enteredOtp.length == 4 ? _handleVerify : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accent,
                        disabledBackgroundColor: accent.withOpacity(0.4),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        "Verify",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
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
}
