import 'package:flutter/material.dart';

/// 🎨 AI Vision Journal - Color System
/// All colors used throughout the application

class AppColors {
  AppColors._();

  // ─── PRIMARY COLORS ──────────────────────────────────────────────
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryLight = Color(0xFF9D97FF);
  static const Color primaryDark = Color(0xFF3D35CC);
  static const Color primaryGlow = Color(0x4D6C63FF);

  // ─── SECONDARY COLORS ────────────────────────────────────────────
  static const Color secondary = Color(0xFF00D4FF);
  static const Color secondaryLight = Color(0xFF66E5FF);
  static const Color secondaryDark = Color(0xFF0099CC);
  static const Color secondaryGlow = Color(0x4D00D4FF);

  // ─── ACCENT COLORS ───────────────────────────────────────────────
  static const Color accent = Color(0xFFFF6584);
  static const Color accentLight = Color(0xFFFF99AA);
  static const Color accentDark = Color(0xFFCC3355);
  static const Color accentGlow = Color(0x4DFF6584);

  // ─── MOOD COLORS (for AI mood detection) ─────────────────────────
  static const Color moodHappy = Color(0xFFFFD700);
  static const Color moodCalm = Color(0xFF4FC3F7);
  static const Color moodSad = Color(0xFF5C6BC0);
  static const Color moodAnxious = Color(0xFFFF8A65);
  static const Color moodAngry = Color(0xFFEF5350);
  static const Color moodEnergetic = Color(0xFF66BB6A);
  static const Color moodNeutral = Color(0xFF90A4AE);

  // ─── BACKGROUND COLORS ───────────────────────────────────────────
  static const Color background = Color(0xFF0A0A1A);
  static const Color backgroundSecondary = Color(0xFF0F0F2E);
  static const Color backgroundCard = Color(0xFF151530);
  static const Color backgroundCardLight = Color(0xFF1E1E40);
  static const Color backgroundOverlay = Color(0x80000000);

  // ─── SURFACE COLORS ──────────────────────────────────────────────
  static const Color surface = Color(0xFF1A1A35);
  static const Color surfaceLight = Color(0xFF252545);
  static const Color surfaceGlass = Color(0x1AFFFFFF);
  static const Color surfaceBorder = Color(0x336C63FF);

  // ─── TEXT COLORS ─────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0D0);
  static const Color textTertiary = Color(0xFF707090);
  static const Color textHint = Color(0xFF505070);
  static const Color textDisabled = Color(0xFF404060);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textLink = Color(0xFF6C63FF);

  // ─── STATUS COLORS ───────────────────────────────────────────────
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color warning = Color(0xFFFF9800);
  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color error = Color(0xFFF44336);
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color info = Color(0xFF2196F3);
  static const Color infoLight = Color(0xFFE3F2FD);

  // ─── GRADIENT DEFINITIONS ────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, secondaryDark],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [background, backgroundSecondary],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [backgroundCard, backgroundCardLight],
  );

  static const LinearGradient glowGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryGlow, secondaryGlow],
  );

  static const LinearGradient authGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.5, 1.0],
    colors: [
      Color(0xFF0A0A1A),
      Color(0xFF12123A),
      Color(0xFF0A0A1A),
    ],
  );

  // ─── RADIAL GRADIENTS ────────────────────────────────────────────
  static const RadialGradient orbGradientBlue = RadialGradient(
    colors: [secondary, Color(0xFF003366), Colors.transparent],
    stops: [0.0, 0.5, 1.0],
  );

  static const RadialGradient orbGradientPurple = RadialGradient(
    colors: [primary, Color(0xFF1A0066), Colors.transparent],
    stops: [0.0, 0.5, 1.0],
  );

  // ─── DIVIDER & BORDER ────────────────────────────────────────────
  static const Color divider = Color(0xFF1E1E40);
  static const Color border = Color(0xFF2A2A50);
  static const Color borderFocus = Color(0xFF6C63FF);

  // ─── SHIMMER COLORS ──────────────────────────────────────────────
  static const Color shimmerBase = Color(0xFF1A1A35);
  static const Color shimmerHighlight = Color(0xFF2A2A55);

  // ─── SHADOW ──────────────────────────────────────────────────────
  static const Color shadowPrimary = Color(0x806C63FF);
  static const Color shadowDark = Color(0x80000000);

  // Helper method to get mood color
  static Color getMoodColor(String mood) {
    switch (mood.toLowerCase()) {
      case 'happy':
        return moodHappy;
      case 'calm':
        return moodCalm;
      case 'sad':
        return moodSad;
      case 'anxious':
        return moodAnxious;
      case 'angry':
        return moodAngry;
      case 'energetic':
        return moodEnergetic;
      default:
        return moodNeutral;
    }
  }
}
