import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Dark Theme Backgrounds & Surfaces
  static const Color darkBg = Color(0xFF070B14);
  static const Color darkSurface = Color(0xFF0E1626);
  static const Color darkCard = Color(0xFF141E33);
  static const Color darkCardHover = Color(0xFF1A2844);
  static const Color darkGlass = Color(0x990E1626);
  static const Color darkBorder = Color(0x2E6366F1);
  static const Color darkBorderHover = Color(0x666366F1);

  // Light Theme Backgrounds & Surfaces
  static const Color lightBg = Color(0xFFF4F6FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardHover = Color(0xFFF8FAFC);
  static const Color lightGlass = Color(0xF8FFFFFF);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightBorderHover = Color(0xFF6366F1);

  // Brand Accent Colors
  static const Color primary = Color(0xFF6366F1); // Indigo / Electric Violet
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color primaryDark = Color(0xFF4F46E5);

  static const Color secondary = Color(0xFF06B6D4); // Cyan / Teal
  static const Color secondaryLight = Color(0xFF22D3EE);

  static const Color accent = Color(0xFF10B981); // Emerald Green
  static const Color accentOrange = Color(0xFFF59E0B);
  static const Color accentPink = Color(0xFFEC4899);
  static const Color accentPurple = Color(0xFF8B5CF6);

  // Text Colors
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color textMutedDark = Color(0xFF64748B);

  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF334155);
  static const Color textMutedLight = Color(0xFF64748B);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF06B6D4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cyanEmeraldGradient = LinearGradient(
    colors: [Color(0xFF06B6D4), Color(0xFF10B981)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glowGradient = LinearGradient(
    colors: [Color(0x336366F1), Color(0x3306B6D4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
