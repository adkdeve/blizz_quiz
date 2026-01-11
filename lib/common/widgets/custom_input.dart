import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomInput extends StatelessWidget {
  final TextEditingController controller;
  final String placeholder;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? prefix;
  final Widget? suffix;
  final bool transparent;
  final String? errorText;
  final void Function(String)? onChanged;

  const CustomInput({
    super.key,
    required this.controller,
    required this.placeholder,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.prefix,
    this.suffix,
    this.transparent = true,
    this.errorText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = errorText != null ? const Color(0xFFEF4444) : const Color(0xFF6C5CE7);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: GoogleFonts.inter(color: Colors.white),
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: GoogleFonts.inter(color: const Color(0xFFA0A0B8)),
            filled: transparent ? true : false,
            fillColor: transparent ? Colors.transparent : null,
            prefixIcon: prefix != null ? Padding(padding: const EdgeInsets.only(left: 0, right: 8), child: prefix) : null,
            suffixIcon: suffix != null ? Padding(padding: const EdgeInsets.only(right: 0), child: suffix) : null,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            border: UnderlineInputBorder(
              borderSide: BorderSide(color: borderColor),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: borderColor),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: const Color(0xFF6C5CE7), width: 2),
            ),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 6),
          Text(
            errorText!,
            style: GoogleFonts.inter(color: const Color(0xFFEF4444), fontSize: 12),
          ),
        ]
      ],
    );
  }
}
