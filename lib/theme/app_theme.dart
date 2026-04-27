import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ── Colours ──────────────────────────────────────────────────────────
  static const Color bgDeep    = Color(0xFF050A18);
  static const Color bgMid     = Color(0xFF0D1B3E);
  static const Color bgCard    = Color(0xFF0A1628);
  static const Color neonCyan  = Color(0xFF00F5FF);
  static const Color neonGreen = Color(0xFF39FF14);
  static const Color neonPurple= Color(0xFFBF5FFF);
  static const Color neonGold  = Color(0xFFFFD700);   // ₿ Crypto gold
  static const Color danger    = Color(0xFFFF2D55);
  static const Color warning   = Color(0xFFFFB800);
  static const Color surface   = Color(0xFF112040);
  static const Color textPrim  = Color(0xFFE8F4FD);
  static const Color textSec   = Color(0xFF7AAAC8);

  // ── Gradients ─────────────────────────────────────────────────────────
  static const LinearGradient bgGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [bgDeep, bgMid, Color(0xFF091530)],
  );

  static const LinearGradient cyanGradient = LinearGradient(
    colors: [Color(0xFF00C6FF), neonCyan],
  );

  static const LinearGradient greenGradient = LinearGradient(
    colors: [Color(0xFF00FF88), neonGreen],
  );

  static const LinearGradient dangerGradient = LinearGradient(
    colors: [Color(0xFFFF4757), danger],
  );

  // ── Shadows / Glows ───────────────────────────────────────────────────
  static List<BoxShadow> cyanGlow({double blur = 20, double spread = 0}) => [
    BoxShadow(color: neonCyan.withOpacity(0.5), blurRadius: blur, spreadRadius: spread),
    BoxShadow(color: neonCyan.withOpacity(0.2), blurRadius: blur * 2, spreadRadius: spread),
  ];

  static List<BoxShadow> greenGlow({double blur = 20}) => [
    BoxShadow(color: neonGreen.withOpacity(0.5), blurRadius: blur),
    BoxShadow(color: neonGreen.withOpacity(0.2), blurRadius: blur * 2),
  ];

  static List<BoxShadow> dangerGlow({double blur = 20}) => [
    BoxShadow(color: danger.withOpacity(0.6), blurRadius: blur),
    BoxShadow(color: danger.withOpacity(0.3), blurRadius: blur * 2),
  ];

  static List<BoxShadow> goldGlow({double blur = 20}) => [
    BoxShadow(color: neonGold.withOpacity(0.55), blurRadius: blur),
    BoxShadow(color: neonGold.withOpacity(0.25), blurRadius: blur * 2),
  ];

  // ── Card decoration ───────────────────────────────────────────────────
  static BoxDecoration glassCard({Color borderColor = neonCyan, double blur = 12}) =>
      BoxDecoration(
        color: bgCard.withOpacity(0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor.withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(color: borderColor.withOpacity(0.15), blurRadius: blur, spreadRadius: 1),
        ],
      );

  // ── Text Styles ───────────────────────────────────────────────────────
  static TextStyle get displayLarge => GoogleFonts.orbitron(
        fontSize: 36, fontWeight: FontWeight.w900, color: neonCyan,
        shadows: [Shadow(color: neonCyan.withOpacity(0.8), blurRadius: 16)],
      );

  static TextStyle get displayMedium => GoogleFonts.orbitron(
        fontSize: 24, fontWeight: FontWeight.w700, color: textPrim,
      );

  static TextStyle get titleLarge => GoogleFonts.orbitron(
        fontSize: 18, fontWeight: FontWeight.w700, color: textPrim,
      );

  static TextStyle get bodyLarge => GoogleFonts.rajdhani(
        fontSize: 18, fontWeight: FontWeight.w600, color: textPrim,
      );

  static TextStyle get bodyMedium => GoogleFonts.rajdhani(
        fontSize: 15, color: textSec, height: 1.5,
      );

  static TextStyle get labelLarge => GoogleFonts.orbitron(
        fontSize: 14, fontWeight: FontWeight.w600, color: bgDeep,
      );

  // ── Theme ─────────────────────────────────────────────────────────────
  static ThemeData get theme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bgDeep,
        colorScheme: const ColorScheme.dark(
          primary: neonCyan,
          secondary: neonGreen,
          error: danger,
          surface: surface,
        ),
        textTheme: GoogleFonts.rajdhaniTextTheme(
          ThemeData.dark().textTheme,
        ),
      );
}
