import 'package:flutter/material.dart';

/// Raktix premium color palette
/// Designed for Indian market — vibrant yet sophisticated
class AppColors {
  AppColors._();

  // ─── Brand Colors ────────────────────────────────
  static const Color primary = Color(0xFFDC2626);        // Raktix Red
  static const Color primaryLight = Color(0xFFEF4444);
  static const Color primaryDark = Color(0xFFB91C1C);
  static const Color primarySurface = Color(0x1ADC2626); // 10% red

  static const Color secondary = Color(0xFF4F46E5);      // Rich Indigo
  static const Color secondaryLight = Color(0xFF6366F1);
  static const Color secondaryDark = Color(0xFF3730A3);

  static const Color accent = Color(0xFFF59E0B);          // Warm Gold
  static const Color accentLight = Color(0xFFFBBF24);
  static const Color accentDark = Color(0xFFD97706);

  // ─── Dark Theme ──────────────────────────────────
  static const Color darkBg = Color(0xFF0A0A0F);
  static const Color darkSurface = Color(0xFF12121A);
  static const Color darkCard = Color(0xFF1A1A24);
  static const Color darkElevated = Color(0xFF22222E);
  static const Color darkBorder = Color(0xFF2A2A38);
  static const Color darkDivider = Color(0xFF1E1E2A);

  // ─── Light Theme ─────────────────────────────────
  static const Color lightBg = Color(0xFFF8F9FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFF1F5F9);
  static const Color lightElevated = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightDivider = Color(0xFFF1F5F9);

  // ─── Text Colors ─────────────────────────────────
  static const Color textPrimaryDark = Color(0xFFF1F5F9);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color textTertiaryDark = Color(0xFF64748B);

  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF475569);
  static const Color textTertiaryLight = Color(0xFF94A3B8);

  // ─── Semantic Colors ─────────────────────────────
  static const Color success = Color(0xFF10B981);
  static const Color successLight = Color(0xFF34D399);
  static const Color successSurface = Color(0x1A10B981);

  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFBBF24);
  static const Color warningSurface = Color(0x1AF59E0B);

  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFF87171);
  static const Color errorSurface = Color(0x1AEF4444);

  static const Color info = Color(0xFF3B82F6);
  static const Color infoLight = Color(0xFF60A5FA);
  static const Color infoSurface = Color(0x1A3B82F6);

  // ─── Gradients ───────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFFE11D48)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, Color(0xFFEF4444)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [darkBg, Color(0xFF0F0F1A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient premiumGradient = LinearGradient(
    colors: [Color(0xFFF59E0B), Color(0xFFEF4444), Color(0xFF8B5CF6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glassGradient = LinearGradient(
    colors: [Color(0x1AFFFFFF), Color(0x0DFFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ─── Category Colors ─────────────────────────────
  static const Color categoryDoctor = Color(0xFF3B82F6);
  static const Color categorySalon = Color(0xFFEC4899);
  static const Color categoryTattoo = Color(0xFF8B5CF6);
  static const Color categoryLab = Color(0xFF06B6D4);
  static const Color categoryHome = Color(0xFF10B981);

  // ─── Glassmorphism ───────────────────────────────
  static Color glassWhite = Colors.white.withOpacity(0.08);
  static Color glassBorder = Colors.white.withOpacity(0.12);
  static Color glassHighlight = Colors.white.withOpacity(0.15);
}
