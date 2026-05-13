import 'package:flutter/material.dart';

/// Prompt Pocket Color System
/// Premium dark purple theme with neon highlights
/// Inspired by ChatGPT, Notion, and Obsidian
class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  // ============================================================================
  // PRIMARY COLORS
  // ============================================================================

  /// Primary purple - Main brand color
  static const Color primaryPurple = Color(0xFF7C3AED);

  /// Bright accent purple - Highlights and CTAs
  static const Color accentPurple = Color(0xFFA855F7);

  /// Deep purple - Hover and press states
  static const Color deepPurple = Color(0xFF6D28D9);

  // ============================================================================
  // BACKGROUND COLORS
  // ============================================================================

  /// Deep dark background - Primary app background
  static const Color bgDark = Color(0xFF0F0F1F);

  /// Card/Surface background
  static const Color bgCard = Color(0xFF1A1A2E);

  /// Elevated surface - For modals, tooltips
  static const Color bgElevated = Color(0xFF252540);

  /// Hover state background
  static const Color bgHover = Color(0xFF2D2D45);

  // ============================================================================
  // TEXT COLORS
  // ============================================================================

  /// Primary text - High contrast
  static const Color textPrimary = Color(0xFFFFFFFF);

  /// Secondary text - Medium contrast
  static const Color textSecondary = Color(0xFFE0E0E0);

  /// Tertiary text - Low contrast, placeholders
  static const Color textTertiary = Color(0xFFA0A0A0);

  /// Disabled text
  static const Color textDisabled = Color(0xFF6B7280);

  // ============================================================================
  // SEMANTIC COLORS
  // ============================================================================

  /// Success/positive state
  static const Color success = Color(0xFF10B981);

  /// Success light variant
  static const Color successLight = Color(0xFFD1FAE5);

  /// Warning/attention state
  static const Color warning = Color(0xFFF59E0B);

  /// Warning light variant
  static const Color warningLight = Color(0xFFFEF3C7);

  /// Error/negative state
  static const Color error = Color(0xFFEF4444);

  /// Error light variant
  static const Color errorLight = Color(0xFFFEE2E2);

  /// Info state
  static const Color info = Color(0xFF3B82F6);

  /// Info light variant
  static const Color infoLight = Color(0xFFDEEBFF);

  // ============================================================================
  // CATEGORY COLORS (Prompt Categories)
  // ============================================================================

  static const Color categoryRed = Color(0xFFEF4444);
  static const Color categoryOrange = Color(0xFFF97316);
  static const Color categoryYellow = Color(0xFFEAB308);
  static const Color categoryGreen = Color(0xFF22C55E);
  static const Color categoryBlue = Color(0xFF3B82F6);
  static const Color categoryPurple = Color(0xFFA855F7);
  static const Color categoryPink = Color(0xFFEC4899);
  static const Color categoryIndigo = Color(0xFF6366F1);

  // ============================================================================
  // BORDER & DIVIDER COLORS
  // ============================================================================

  /// Primary border
  static const Color borderPrimary = Color(0xFF3D3D5C);

  /// Secondary border
  static const Color borderSecondary = Color(0xFF2D2D45);

  /// Subtle divider
  static const Color divider = Color(0xFF1F1F35);

  // ============================================================================
  // SHADOW & GLASSMORPHISM
  // ============================================================================

  /// Shadow color for soft shadows
  static const Color shadowColor = Color(0x1A000000);

  /// Glass overlay for glassmorphism
  static const Color glassOverlay = Color(0x0DFFFFFF);

  // ============================================================================
  // GRADIENT COLORS
  // ============================================================================

  /// Primary gradient: Light purple to dark purple
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFA855F7), // Bright purple
      Color(0xFF7C3AED), // Primary purple
    ],
  );

  /// Background gradient: Deep dark with purple tint
  static const LinearGradient bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF1A1A2E),
      Color(0xFF0F0F1F),
    ],
  );

  // ============================================================================
  // UTILITY METHODS
  // ============================================================================

  /// Get category color by index
  static Color getCategoryColor(int index) {
    const categoryColors = [
      categoryRed,
      categoryOrange,
      categoryYellow,
      categoryGreen,
      categoryBlue,
      categoryPurple,
      categoryPink,
      categoryIndigo,
    ];
    return categoryColors[index % categoryColors.length];
  }

  /// Convert hex string to Color
  static Color hexToColor(String hex) {
    hex = hex.replaceFirst('#', '');
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    return Color(int.parse('0x$hex'));
  }

  /// Get transparent version of color
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
}
