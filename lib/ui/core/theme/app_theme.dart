import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryTeal = Color(0xFF00BFA6);
  static const Color primaryIndigo = Color(0xFF6366F1);
  static const Color goldAccent = Color(0xFFF59E0B);
  static const Color coralDanger = Color(0xFFEF4444);
  static const Color emeraldSuccess = Color(0xFF10B981);
  static const Color skyInfo = Color(0xFF38BDF8);

  static const Color darkBg = Color(0xFF0B1120);
  static const Color darkSurface = Color(0xFF131C31);
  static const Color darkCard = Color(0xFF1A2540);
  static const Color darkBorder = Color(0xFF29385A);

  static const Color lightBg = Color(0xFFF5F7FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE2E8F0);

  static const List<Color> chapterColors = [
    Color(0xFF38BDF8), // Ch 1: Sky Blue (Graphs & Linear Models)
    Color(0xFF8B5CF6), // Ch 2: Violet (Limits)
    Color(0xFFF59E0B), // Ch 3: Amber Gold (Derivatives)
    Color(0xFFEC4899), // Ch 4: Rose Pink (Applications of Derivatives)
    Color(0xFF10B981), // Ch 5: Emerald Green (Integration)
    Color(0xFF06B6D4), // Ch 6: Cyan Teal (Conic Sections)
  ];

  static Color chapterColor(int chapterId) {
    if (chapterId >= 1 && chapterId <= chapterColors.length) {
      return chapterColors[chapterId - 1];
    }
    return primaryTeal;
  }

  static ThemeData darkTheme() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'NotoKufi',
      colorScheme: const ColorScheme.dark(
        primary: primaryTeal,
        secondary: primaryIndigo,
        tertiary: goldAccent,
        surface: darkSurface,
        error: coralDanger,
        onPrimary: Color(0xFF04241E),
        onSurface: Color(0xFFF1F5F9),
      ),
      scaffoldBackgroundColor: darkBg,
      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: darkBorder, width: 1),
        ),
      ),
      dividerTheme: const DividerThemeData(color: darkBorder, thickness: 1),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkSurface,
        foregroundColor: Color(0xFFF1F5F9),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: darkSurface,
        indicatorColor: Color(0x2800BFA6),
        selectedIconTheme: IconThemeData(color: primaryTeal),
        unselectedIconTheme: IconThemeData(color: Color(0xFF94A3B8)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: darkSurface,
        indicatorColor: const Color(0x2800BFA6),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'NotoKufi',
            fontSize: 11,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? primaryTeal : const Color(0xFF94A3B8),
          );
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: darkCard,
        selectedColor: const Color(0x3300BFA6),
        side: const BorderSide(color: darkBorder),
        labelStyle: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
    return base;
  }

  static ThemeData lightTheme() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: 'NotoKufi',
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF0D9488),
        secondary: primaryIndigo,
        tertiary: Color(0xFFD97706),
        surface: lightSurface,
        error: coralDanger,
        onPrimary: Colors.white,
        onSurface: Color(0xFF0F172A),
      ),
      scaffoldBackgroundColor: lightBg,
      cardTheme: CardThemeData(
        color: lightCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: lightBorder, width: 1),
        ),
      ),
      dividerTheme: const DividerThemeData(color: lightBorder, thickness: 1),
      appBarTheme: const AppBarTheme(
        backgroundColor: lightSurface,
        foregroundColor: Color(0xFF0F172A),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: lightSurface,
        indicatorColor: Color(0x220D9488),
        selectedIconTheme: IconThemeData(color: Color(0xFF0D9488)),
        unselectedIconTheme: IconThemeData(color: Color(0xFF64748B)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: lightSurface,
        indicatorColor: const Color(0x220D9488),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'NotoKufi',
            fontSize: 11,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? const Color(0xFF0D9488) : const Color(0xFF64748B),
          );
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: lightSurface,
        selectedColor: const Color(0x220D9488),
        side: const BorderSide(color: lightBorder),
        labelStyle: const TextStyle(fontFamily: 'NotoKufi', fontSize: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
    return base;
  }
}
