import 'package:flutter/material.dart';

/// Application color palette
class AppColors {
  AppColors._();

  // Primary colors (matching the design - lime green)
  static const Color primary = Color(0xFFC1DF2F); // Updated to match design
  static const Color primaryDark = Color(0xFFA3BE28);
  static const Color primaryLight = Color(0xFFD4F040);

  // Secondary colors
  static const Color secondary = Color(0xFF2D9CDB);
  static const Color secondaryDark = Color(0xFF2680B8);
  static const Color secondaryLight = Color(0xFF4FB3E8);

  // Neutral colors
  static const Color background = Color(0xFFF8F8F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF9F9F9);
  static const Color surfaceDark = Color(0xFFF0F0F0);
  static const Color surfaceLight = Color(0xFFeff1f3);

  // Text colors
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  static const Color textLight = Color(0xFF9E9E9E);
  static const Color textOnPrimary = Color(
    0xFF1A1A1A,
  ); // Dark text on lime background

  // Functional colors
  static const Color error = Color(0xFFE53935);
  static const Color success = Color(0xFF43A047);
  static const Color warning = Color(0xFFFFA726);
  static const Color info = Color(0xFF42A5F5);

  // Border and divider
  static const Color border = Color(0xFFE0E0E0);
  static const Color borderLight = Color(0xFFEEEEEE);
  static const Color divider = Color(0xFFEEEEEE);

  // Icon colors
  static const Color iconPrimary = Color(0xFF424242);
  static const Color iconSecondary = Color(0xFF9E9E9E);
  static const Color iconLight = Color(0xFFBDBDBD);

  // Rating star
  static const Color ratingStar = Color(0xFFFFC107);

  // Special UI elements
  static const Color discount = Color(0xFFFF5252);
  static const Color badge = Color(0xFFFF6B6B);
  static const Color shadow = Color(0x1A000000); // 10% black
  static const Color shadowLight = Color(0x0D000000); // 5% black

  // Glassmorphism effect
  static const Color glassBackground = Color(0xCCFFFFFF); // 80% white
  static const Color glassBorder = Color(0x33FFFFFF); // 20% white

  // Category icons background
  static const Color categoryBg = Color(0xFFF5F5F5);

  // Timer/countdown background
  static const Color timerBg = Color(0xFFFFF9C4);
  static const Color timerText = Color(0xFF1A1A1A);
}
