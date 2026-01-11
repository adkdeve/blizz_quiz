// lib/app/shared/widgets/custom_button.dart
import 'package:flutter/material.dart';

enum CustomButtonVariant { filled, outline }

class CustomButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final CustomButtonVariant variant;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const CustomButton({
    super.key,
    required this.child,
    this.onPressed,
    this.variant = CustomButtonVariant.filled,
    this.height,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final isOutline = variant == CustomButtonVariant.outline;

    return SizedBox(
      width: double.infinity,
      height: height ?? 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutline ? Colors.transparent : const Color(0xFF1A1535),
          foregroundColor: isOutline ? const Color(0xFFEF4444) : Colors.white,
          side: isOutline ? const BorderSide(color: Color(0xFFEF4444)) : null,
          elevation: 0,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: child,
      ),
    );
  }
}
