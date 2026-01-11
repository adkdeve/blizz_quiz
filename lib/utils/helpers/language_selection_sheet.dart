import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class LanguageSelectionSheet extends StatefulWidget {
  final String currentLanguage;
  final Function(String) onLanguageChange;

  const LanguageSelectionSheet({
    super.key,
    required this.currentLanguage,
    required this.onLanguageChange,
  });

  @override
  State<LanguageSelectionSheet> createState() => _LanguageSelectionSheetState();
}

class _LanguageSelectionSheetState extends State<LanguageSelectionSheet> {
  late String selectedLanguage;
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> languages = [
    {'code': 'en', 'name': 'English', 'native': 'English', 'flag': '🇺🇸'},
    {'code': 'es', 'name': 'Spanish', 'native': 'Español', 'flag': '🇪🇸'},
    {'code': 'fr', 'name': 'French', 'native': 'Français', 'flag': '🇫🇷'},
    {'code': 'de', 'name': 'German', 'native': 'Deutsch', 'flag': '🇩🇪'},
    {'code': 'it', 'name': 'Italian', 'native': 'Italiano', 'flag': '🇮🇹'},
    {'code': 'pt', 'name': 'Portuguese', 'native': 'Português', 'flag': '🇵🇹'},
    {'code': 'ru', 'name': 'Russian', 'native': 'Русский', 'flag': '🇷🇺'},
    {'code': 'zh', 'name': 'Chinese', 'native': '中文', 'flag': '🇨🇳'},
    {'code': 'ja', 'name': 'Japanese', 'native': '日本語', 'flag': '🇯🇵'},
    {'code': 'ko', 'name': 'Korean', 'native': '한국어', 'flag': '🇰🇷'},
    {'code': 'ar', 'name': 'Arabic', 'native': 'العربية', 'flag': '🇸🇦'},
    {'code': 'hi', 'name': 'Hindi', 'native': 'हिन्दी', 'flag': '🇮🇳'},
  ];

  @override
  void initState() {
    super.initState();
    selectedLanguage = widget.currentLanguage;
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final maxHeight = mediaQuery.size.height * 0.7; // limit to 70% of screen

    return Container(
      constraints: BoxConstraints(
        maxHeight: maxHeight, // ✅ fixed max height
      ),
      padding: const EdgeInsets.only(top: 16),
      decoration: const BoxDecoration(
        color: Color(0xFF1A1535),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2ECC71).withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.language, color: Color(0xFF2ECC71)),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Select Language',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Choose your preferred language',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFA0A0B8),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search languages...',
                hintStyle: const TextStyle(color: Color(0xFF6B7280)),
                filled: true,
                fillColor: const Color(0xFF0B0820),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF6B7280)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Color(0xFF2D2055)),
                ),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),

          const SizedBox(height: 12),

          // Language list (scrollable within fixed height)
          Expanded(
            child: ListView(
              shrinkWrap: true,
              children: languages
                  .where((lang) => lang['name']!
                  .toLowerCase()
                  .contains(searchController.text.toLowerCase()))
                  .map((lang) => GestureDetector(
                onTap: () {
                  setState(() => selectedLanguage = lang['code']!);
                  widget.onLanguageChange(lang['code']!);
                  Get.back();
                  Get.snackbar(
                    'Language changed',
                    lang['name']!,
                    colorText: Colors.white,
                    backgroundColor: const Color(0xFF1A1535),
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 4),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: selectedLanguage == lang['code']
                        ? const Color(0xFF2ECC71).withOpacity(0.2)
                        : const Color(0xFF0B0820),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selectedLanguage == lang['code']
                          ? const Color(0xFF2ECC71)
                          : const Color(0xFF2D2055),
                      width: selectedLanguage == lang['code'] ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(lang['flag']!,
                          style: const TextStyle(fontSize: 24)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(lang['name']!,
                                style: GoogleFonts.inter(
                                    color: Colors.white)),
                            Text(lang['native']!,
                                style: GoogleFonts.inter(
                                    color: const Color(0xFFA0A0B8),
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                      if (selectedLanguage == lang['code'])
                        const Icon(Icons.check_circle,
                            color: Color(0xFF2ECC71)),
                    ],
                  ),
                ),
              ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
