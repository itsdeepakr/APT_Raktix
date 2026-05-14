import 'dart:ui';
import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Premium decorations — glassmorphism, shadows, and card styles
class AppDecorations {
  AppDecorations._();

  // ─── Glassmorphism ───────────────────────────────
  static BoxDecoration glassCard({
    double opacity = 0.08,
    double borderRadius = 20,
    double blurAmount = 24,
  }) {
    return BoxDecoration(
      color: Colors.white.withOpacity(opacity),
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: Colors.white.withOpacity(0.12),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.15),
          blurRadius: 30,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }

  static BoxDecoration glassCardLight({
    double borderRadius = 20,
  }) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: AppColors.lightBorder,
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.04),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  // ─── Card Styles ─────────────────────────────────
  static BoxDecoration darkCard({double borderRadius = 16}) {
    return BoxDecoration(
      color: AppColors.darkCard,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: AppColors.darkBorder, width: 0.5),
    );
  }

  static BoxDecoration elevatedCard({double borderRadius = 16}) {
    return BoxDecoration(
      color: AppColors.darkElevated,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: AppColors.darkBorder, width: 0.5),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.3),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }

  // ─── Gradient Decorations ────────────────────────
  static BoxDecoration primaryGradientCard({double borderRadius = 16}) {
    return BoxDecoration(
      gradient: AppColors.primaryGradient,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.3),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }

  static BoxDecoration premiumGradientCard({double borderRadius = 20}) {
    return BoxDecoration(
      gradient: AppColors.premiumGradient,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: [
        BoxShadow(
          color: AppColors.accent.withOpacity(0.2),
          blurRadius: 25,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }

  // ─── Input Decoration ────────────────────────────
  static InputDecoration textFieldDecoration({
    required String hint,
    IconData? prefixIcon,
    Widget? suffix,
    bool isDark = true,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
        fontSize: 14,
      ),
      prefixIcon: prefixIcon != null
          ? Icon(prefixIcon,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
              size: 20)
          : null,
      suffixIcon: suffix,
      filled: true,
      fillColor: isDark ? AppColors.darkCard : AppColors.lightCard,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          width: 0.5,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.error, width: 1),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  // ─── Shadows ─────────────────────────────────────
  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 20,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> glowShadow(Color color) => [
        BoxShadow(
          color: color.withOpacity(0.25),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: color.withOpacity(0.1),
          blurRadius: 40,
          offset: const Offset(0, 8),
        ),
      ];
}
