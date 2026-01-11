import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemeData {
  static final AppThemeData _instance = AppThemeData._internal();
  factory AppThemeData() => _instance;
  AppThemeData._internal();

  final Color primary = Color(0xff996323);
  final Color secondary = Color(0xff0b143a);
  final Color backgroundClr = Color(0xff050915);
  final Color navBackClr = Color(0xff060E27);
  final Color grey = Colors.grey;
  final Color yellow = Colors.yellow;
  final Color getStartedButtonColor = Color(0xff0C192B);
  final Color surface = const Color(0xFFF2F2F2);
  final Color color25 = Color(0xffF6F8FA);
  final Color color50 = Color(0xffF9FAFB);
  final Color color100 = Color(0xffF7F9FC);
  final Color color200 = Color(0xffE2E8F0);
  final Color color300 = Color(0xffCBD5E1);
  final Color color400 = Color(0xff94A3B8);
  final Color color500 = Color(0xff6B7280);
  final Color color600 = Color(0xff475569);
  final Color color900 = Color(0xff080A12);
  final Color textColor = Colors.white;
  final Color textLightColor = Color(0xff606060);
  final Color disableBtnBck = Color(0xffECECEC);
  final Color disableBtntext = Color.fromRGBO(4, 12, 34, 0.40);
  final Color jobTags = Color.fromRGBO(246, 248, 250, 0.60);
  final Color unSelectedStar = Color(0xffEDF1F7);
  final Color selectedStar = Color(0xffD0624C);
  final Color borderFocused = Color(0xffF87171);
  final Color borderUnfocused = Color(0xffCBD5E1);
  final Color cursorColor = Colors.white;
  final Color cursorColorDark = Colors.white;

  // Dark Theme Colors
  final Color darkPrimary = const Color(0xFF1A73E8);
  final Color darkBackground = const Color(0xFF212121);
  final Color darkSurface = const Color(0xFF1E1E1E);
  final Color darkText = Colors.white;

  // Text Colors
  final Color textHint = const Color(0xFF9E9E9E);
  final Color textDisabled = const Color(0xFFBDBDBD);

  // Error and Success Colors
  final Color error = Colors.redAccent;
  final Color success = Colors.green;

  // Box Decoration Color
  final Color lightBoxDecorationColor = Color(0xFFECEFF1);
  final Color darkBoxDecorationColor = Color(0xFF1E1E1E);


  // === React Theme Colors ===
  final Color deepPurple = const Color(0xFF0B0820); // Main background
  final Color darkPurple = const Color(0xFF1A1535); // Card background
  final Color cardPurple = const Color(0xFF252045); // Card
  final Color borderPurple = const Color(0xFF2D2055); // Border

  final Color accentPurple = const Color(0xFF6C5CE7); // Accent
  final Color lightPurple = const Color(0xFFA78BFA); // Accent light

  final Color green = const Color(0xFF2ECC71); // Success
  final Color successGreen = const Color(0xFF4ADE80); // Success alt
  final Color orange = const Color(0xFFFFA500); // Warning
  final Color gold = const Color(0xFFFFD700); // Gold/premium
  final Color red = const Color(0xFFEF4444); // Error

  final Color textPrimary = const Color(0xFFFFFFFF);
  final Color textSecondary = const Color(0xFFA0A0B8);
  final Color textMuted = const Color(0xFF6B7280);

  final Color white = Colors.white;
  final Color black = Colors.black;
  final Color transparent = Colors.transparent;

  bool isDarkMode = false;

  // === System UI Overlay (Status bar colors) ===
  void applySystemUIOverlayStyle(ThemeMode mode) {
    final bool dark = mode == ThemeMode.dark;
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: dark ? darkPurple : deepPurple,
        statusBarIconBrightness:  Brightness.light, // dark ? Brightness.light : Brightness.light,
        systemNavigationBarColor: dark ? darkPurple : deepPurple,
      ),
    );
  }

  // === LIGHT THEME ===
  ThemeData get light {
    const colorScheme = ColorScheme.light(
      primary: Color(0xFF6C5CE7), // accentPurple
      secondary: Color(0xFFA78BFA), // lightPurple
      background: Color(0xFF0B0820), // deepPurple
      surface: Color(0xFF252045), // cardPurple
      error: Color(0xFFEF4444),
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onBackground: Colors.white,
      onSurface: Colors.white,
    );

    final base = ThemeData.light();

    return base.copyWith(
      brightness: Brightness.light,
      colorScheme: colorScheme,
      primaryColor: colorScheme.primary,
      scaffoldBackgroundColor: colorScheme.background,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.background,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          color: colorScheme.onBackground,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: const Color(0xFF1A1535),
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: const Color(0xFFA0A0B8),
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF252045),
        hintStyle: GoogleFonts.inter(color: const Color(0xFFA0A0B8)),
        labelStyle: GoogleFonts.inter(color: const Color(0xFFFFFFFF)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF2D2055)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF6C5CE7), width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: Color(0xFF6C5CE7),
        contentTextStyle: TextStyle(color: Colors.white),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFF6C5CE7),
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Color(0xFF6C5CE7),
        selectionColor: Color(0xFFA78BFA),
      ),
    );
  }

  // === DARK THEME ===
  ThemeData get dark {
    const colorScheme = ColorScheme.dark(
      primary: Color(0xFF6C5CE7),
      secondary: Color(0xFFA78BFA),
      background: Color(0xFF0B0820),
      surface: Color(0xFF1A1535),
      error: Color(0xFFEF4444),
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onBackground: Colors.white,
      onSurface: Colors.white,
    );

    final base = ThemeData.dark();

    return base.copyWith(
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      primaryColor: colorScheme.primary,
      scaffoldBackgroundColor: colorScheme.background,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          color: colorScheme.onBackground,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: const Color(0xFFA0A0B8),
        type: BottomNavigationBarType.fixed,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF252045),
        hintStyle: GoogleFonts.inter(color: const Color(0xFFA0A0B8)),
        labelStyle: GoogleFonts.inter(color: const Color(0xFFFFFFFF)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF2D2055)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF6C5CE7), width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: Color(0xFF6C5CE7),
        contentTextStyle: TextStyle(color: Colors.white),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFF6C5CE7),
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Color(0xFF6C5CE7),
        selectionColor: Color(0xFFA78BFA),
      ),
    );
  }
}


// class AppThemeData {
//   static final AppThemeData _instance = AppThemeData._internal();
//
//   factory AppThemeData() {
//     return _instance;
//   }
//
//   AppThemeData._internal();
//
//   final Color primary = Color(0xff996323);
//   final Color secondary = Color(0xff0b143a);
//   final Color backgroundClr = Color(0xff050915);
//   final Color navBackClr = Color(0xff060E27);
//   final Color white = Colors.white;
//   final Color black = Colors.black;
//   final Color grey = Colors.grey;
//   final Color transparent = Colors.transparent;
//   final Color yellow = Colors.yellow;
//   final Color getStartedButtonColor = Color(0xff0C192B);
//   final Color surface = const Color(0xFFF2F2F2);
//   final Color color25 = Color(0xffF6F8FA);
//   final Color color50 = Color(0xffF9FAFB);
//   final Color color100 = Color(0xffF7F9FC);
//   final Color color200 = Color(0xffE2E8F0);
//   final Color color300 = Color(0xffCBD5E1);
//   final Color color400 = Color(0xff94A3B8);
//   final Color color500 = Color(0xff6B7280);
//   final Color color600 = Color(0xff475569);
//   final Color color900 = Color(0xff080A12);
//   final Color textColor = Colors.white;
//   final Color textLightColor = Color(0xff606060);
//   final Color disableBtnBck = Color(0xffECECEC);
//   final Color disableBtntext = Color.fromRGBO(4, 12, 34, 0.40);
//   final Color jobTags = Color.fromRGBO(246, 248, 250, 0.60);
//   final Color unSelectedStar = Color(0xffEDF1F7);
//   final Color selectedStar = Color(0xffD0624C);
//   final Color borderFocused = Color(0xffF87171);
//   final Color borderUnfocused = Color(0xffCBD5E1);
//   final Color cursorColor = Colors.white;
//   final Color cursorColorDark = Colors.white;
//
//   // Dark Theme Colors
//   final Color darkPrimary = const Color(0xFF1A73E8);
//   final Color darkBackground = const Color(0xFF212121);
//   final Color darkSurface = const Color(0xFF1E1E1E);
//   final Color darkText = Colors.white;
//
//   // Text Colors
//   final Color textHint = const Color(0xFF9E9E9E);
//   final Color textDisabled = const Color(0xFFBDBDBD);
//
//   // Error and Success Colors
//   final Color error = Colors.redAccent;
//   final Color success = Colors.green;
//
//   // Box Decoration Color
//   final Color lightBoxDecorationColor = Color(0xFFECEFF1);
//   final Color darkBoxDecorationColor = Color(0xFF1E1E1E);
//
//   // Background colors
//   final Color deepPurple = Color(0xFF0B0820);      // Main background
//   final Color darkPurple = Color(0xFF1A1535);      // Card background
//   final Color cardPurple = Color(0xFF252045);      // Secondary card
//   final Color borderPurple = Color(0xFF2D2055);    // Borders
//
//   // Accent colors
//   final Color accentPurple = Color(0xFF6C5CE7);    // Primary accent
//   final Color lightPurple = Color(0xFFA78BFA);     // Secondary accent
//
//   // Status colors
//   final Color green = Color(0xFF2ECC71);           // Success
//   final Color successGreen = Color(0xFF4ADE80);    // Success alt
//   final Color orange = Color(0xFFFFA500);          // Warning
//   final Color gold = Color(0xFFFFD700);            // Gold/premium
//   final Color red = Color(0xFFEF4444);             // Error/danger
//
//   // Text colors
//   final Color textPrimary = Color(0xFFFFFFFF);     // White
//   final Color textSecondary = Color(0xFFA0A0B8);   // Muted
//   final Color textMuted = Color(0xFF6B7280);       // Extra muted
//
//   bool isDarkMode = false;
//
//   // Method to apply system UI style based on theme mode
//   void applySystemUIOverlayStyle(ThemeMode themeMode) {
//     if (isDarkMode = WidgetsBinding.instance.window.platformBrightness == Brightness.dark) {
//       SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark.copyWith(
//         statusBarColor: color600, // Status bar color for dark theme
//         statusBarIconBrightness: Brightness.light, // Light icons for dark theme
//       ));
//     } else {
//       SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light.copyWith(
//         statusBarColor: secondary, // Status bar color for light theme
//         statusBarIconBrightness: Brightness.light, // Dark icons for light theme
//       ));
//     }
//   }
//
//   // Light Theme
//   ThemeData get light {
//     final base = ThemeData.light();
//     final colorScheme = ColorScheme.light(
//       primary: primary,
//       secondary: secondary,
//       background: backgroundClr,
//       surface: white,
//       onPrimary: grey,
//       onSecondary: black,
//       onBackground: textColor,
//       onSurface: textColor,
//       error: error,
//     );
//
//     return base.copyWith(
//       colorScheme: colorScheme,
//       primaryColor: colorScheme.primary,
//       scaffoldBackgroundColor: colorScheme.background,
//
//       appBarTheme: base.appBarTheme.copyWith(
//         backgroundColor: backgroundClr,
//         foregroundColor: white,
//       ),
//       bottomNavigationBarTheme: base.bottomNavigationBarTheme.copyWith(
//         selectedItemColor: primary,
//         unselectedItemColor: grey,
//         backgroundColor: navBackClr,
//         type: BottomNavigationBarType.fixed,
//       ),
//       textTheme: base.textTheme.copyWith(
//         bodyLarge: base.textTheme.bodyLarge!.copyWith(color: colorScheme.onBackground),
//         labelLarge: base.textTheme.labelLarge!.copyWith(color: colorScheme.onPrimary),
//       ),
//       buttonTheme: base.buttonTheme.copyWith(
//         buttonColor: colorScheme.primary,
//         textTheme: ButtonTextTheme.primary,
//       ),
//       iconTheme: base.iconTheme.copyWith(
//         color: colorScheme.onBackground,
//       ),
//       inputDecorationTheme: base.inputDecorationTheme.copyWith(
//         hintStyle: GoogleFonts.inter().copyWith(
//           color: textSecondary,
//         ),
//         labelStyle: TextStyle(color: colorScheme.onSurface),
//         enabledBorder: OutlineInputBorder(
//           borderSide: BorderSide(color: textSecondary),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderSide: BorderSide(color: colorScheme.primary, width: 2),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderSide: BorderSide(color: colorScheme.error),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderSide: BorderSide(color: colorScheme.error, width: 2),
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//       floatingActionButtonTheme: base.floatingActionButtonTheme.copyWith(
//         backgroundColor: colorScheme.primary,
//       ),
//       snackBarTheme: base.snackBarTheme.copyWith(
//         backgroundColor: colorScheme.primary,
//       ),
//       textSelectionTheme: base.textSelectionTheme.copyWith(
//         selectionColor: secondary,
//         cursorColor: primary,
//       ),
//         // switchTheme: SwitchThemeData(
//         //   thumbColor: WidgetStateProperty.all(switchInactiveThumbColor),
//         //   trackColor: WidgetStateProperty.all(switchInactiveTrackColor),
//         //   activeTrackColor: WidgetStateProperty.all(switchActiveTrackColor),
//         //   activeColor: WidgetStateProperty.all(switchActiveColor),
//         // ),
//         //
//     );
//   }
//
//   // Dark Theme
//   ThemeData get dark {
//     final base = ThemeData.dark();
//     final colorScheme = ColorScheme.dark(
//       primary: darkPrimary,
//       secondary: secondary,
//       background: darkBackground,
//       surface: darkBackground,
//       onPrimary: darkText,
//       onSecondary: darkText,
//       onBackground: darkText,
//       onSurface: darkText,
//       error: error,
//     );
//
//     return base.copyWith(
//       colorScheme: colorScheme,
//       primaryColor: colorScheme.primary,
//       scaffoldBackgroundColor: colorScheme.background,
//       appBarTheme: base.appBarTheme.copyWith(
//         backgroundColor: color600,
//         foregroundColor: white,
//       ),
//       textTheme: base.textTheme.copyWith(
//         bodyLarge: base.textTheme.bodyLarge!.copyWith(color: colorScheme.onBackground),
//         labelLarge: base.textTheme.labelLarge!.copyWith(color: colorScheme.onPrimary),
//       ),
//       buttonTheme: base.buttonTheme.copyWith(
//         buttonColor: colorScheme.primary,
//         textTheme: ButtonTextTheme.primary,
//       ),
//       iconTheme: base.iconTheme.copyWith(
//         color: colorScheme.onBackground,
//       ),
//       inputDecorationTheme: base.inputDecorationTheme.copyWith(
//         border: OutlineInputBorder(
//           borderSide: BorderSide(color: colorScheme.primary),
//         ),
//         hintStyle: GoogleFonts.inter().copyWith(
//           color: color400,
//         ),
//         // focusedBorder: OutlineInputBorder(
//         //   borderSide: BorderSide(color: colorScheme.secondary),
//         // ),
//         // enabledBorder: OutlineInputBorder(
//         //   borderSide: BorderSide(color: colorScheme.primary),
//         // ),
//         errorBorder: OutlineInputBorder(
//           borderSide: BorderSide(color: colorScheme.error),
//         ),
//         labelStyle: TextStyle(color: colorScheme.onSurface),
//       ),
//       floatingActionButtonTheme: base.floatingActionButtonTheme.copyWith(
//         backgroundColor: colorScheme.primary,
//       ),
//       snackBarTheme: base.snackBarTheme.copyWith(
//         backgroundColor: colorScheme.primary,
//       ),
//       textSelectionTheme: base.textSelectionTheme.copyWith(
//         selectionColor: secondary,
//         cursorColor: primary,
//       ),
//     );
//   }
// }
