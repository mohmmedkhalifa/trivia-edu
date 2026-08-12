import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static const _primaryDark = Color(0xFF7C4DFF);
  static const _accent = Color(0xFFFFB300);
  static const _accentDark = Color(0xFFFFD740);

  static const gradientBg = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1A0533), Color(0xFF0D0221)],
  );

  static const gradientCard = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0x33FFFFFF), Color(0x0DFFFFFF)],
  );

  static const neonGreen = Color(0xFF39FF14);
  static const brightRed = Color(0xFFFF1744);

  static TextStyle get _displayFont => GoogleFonts.nunito();
  static TextStyle get _bodyFont => GoogleFonts.nunito();

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: _darkColorScheme,
      fontFamily: GoogleFonts.nunito().fontFamily,
      scaffoldBackgroundColor: Colors.transparent,
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        clipBehavior: Clip.antiAlias,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryDark,
          foregroundColor: Colors.white,
          elevation: 8,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          textStyle: _displayFont.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
          shadowColor: _primaryDark.withValues(alpha: 0.6),
        ),
      ),
      textTheme: _textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        titleTextStyle: _displayFont.copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }

  static ColorScheme get _darkColorScheme => ColorScheme.dark(
    primary: const Color(0xFF7C4DFF),
    secondary: _accentDark,
    surface: const Color(0xFF121212),
    error: const Color(0xFFEF5350),
  );

  static TextTheme get _textTheme => TextTheme(
    displayLarge: _displayFont.copyWith(
      fontSize: 32,
      fontWeight: FontWeight.w800,
      color: Colors.white,
    ),
    displayMedium: _displayFont.copyWith(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color: Colors.white,
    ),
    headlineLarge: _displayFont.copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: Colors.white,
    ),
    headlineMedium: _displayFont.copyWith(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
    titleLarge: _displayFont.copyWith(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: const Color(0xFF7C4DFF),
    ),
    titleMedium: _displayFont.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: Colors.white70,
    ),
    bodyLarge: _bodyFont.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: Colors.white,
      height: 1.5,
    ),
    bodyMedium: _bodyFont.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: Colors.white60,
      height: 1.4,
    ),
    labelLarge: _displayFont.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
  );

  static BoxDecoration cardDecoration() {
    return BoxDecoration(
      gradient: gradientCard,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
    );
  }

  static BoxDecoration rewardBadge() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [_accent, Color(0xFFFF6F00)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: _accent.withValues(alpha: 0.4),
          blurRadius: 8,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }
}
