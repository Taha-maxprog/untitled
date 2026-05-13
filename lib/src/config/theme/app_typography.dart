import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Prompt Pocket Typography System
/// Elegant hierarchy with Tajawal (Arabic) and Google Fonts (English)
class AppTypography {
  // Private constructor to prevent instantiation
  AppTypography._();

  // ============================================================================
  // FONT FAMILIES
  // ============================================================================

  /// Default font family for English (from Google Fonts)
  static String get fontFamilyEnglish =>
      GoogleFonts.inter().fontFamily ?? 'Inter';

  /// Font family for Arabic (Tajawal)
  static const String fontFamilyArabic = 'Tajawal';

  // ============================================================================
  // HELPER METHOD
  // ============================================================================

  /// Get base Google Fonts style
  static TextStyle _getGoogleFontsStyle({
    required double fontSize,
    required FontWeight fontWeight,
    required double height,
    required Color color,
    bool isArabic = false,
  }) {
    final baseStyle = GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      color: color,
    );

    // If Arabic, use system Arabic font (will use appropriate font based on OS)
    // Tajawal font will be added in Stage 1 completion after downloading
    if (isArabic) {
      return baseStyle.copyWith(
        fontFamily: null, // Use system font which has Arabic support
      );
    }
    return baseStyle;
  }

  // ============================================================================
  // TEXT STYLES - DISPLAY (Large headings)
  // ============================================================================

  /// Display Large - App title, hero sections
  static TextStyle displayLarge({
    bool isArabic = false,
    Color color = AppColors.textPrimary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      height: 1.2,
      color: color,
      isArabic: isArabic,
    );
  }

  /// Display Medium
  static TextStyle displayMedium({
    bool isArabic = false,
    Color color = AppColors.textPrimary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      height: 1.3,
      color: color,
      isArabic: isArabic,
    );
  }

  /// Display Small
  static TextStyle displaySmall({
    bool isArabic = false,
    Color color = AppColors.textPrimary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 1.4,
      color: color,
      isArabic: isArabic,
    );
  }

  // ============================================================================
  // TEXT STYLES - HEADING
  // ============================================================================

  /// Heading Large - Screen titles
  static TextStyle headingLarge({
    bool isArabic = false,
    Color color = AppColors.textPrimary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      height: 1.4,
      color: color,
      isArabic: isArabic,
    );
  }

  /// Heading Medium - Section titles
  static TextStyle headingMedium({
    bool isArabic = false,
    Color color = AppColors.textPrimary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.4,
      color: color,
      isArabic: isArabic,
    );
  }

  /// Heading Small - Subsection titles
  static TextStyle headingSmall({
    bool isArabic = false,
    Color color = AppColors.textPrimary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 1.5,
      color: color,
      isArabic: isArabic,
    );
  }

  // ============================================================================
  // TEXT STYLES - BODY (Regular content)
  // ============================================================================

  /// Body Large - Main content
  static TextStyle bodyLarge({
    bool isArabic = false,
    Color color = AppColors.textPrimary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: color,
      isArabic: isArabic,
    );
  }

  /// Body Medium - Regular text
  static TextStyle bodyMedium({
    bool isArabic = false,
    Color color = AppColors.textSecondary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: color,
      isArabic: isArabic,
    );
  }

  /// Body Small - Secondary content
  static TextStyle bodySmall({
    bool isArabic = false,
    Color color = AppColors.textTertiary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: color,
      isArabic: isArabic,
    );
  }

  // ============================================================================
  // TEXT STYLES - LABEL
  // ============================================================================

  /// Label Large - Buttons, important labels
  static TextStyle labelLarge({
    bool isArabic = false,
    Color color = AppColors.textPrimary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.4,
      color: color,
      isArabic: isArabic,
    );
  }

  /// Label Medium - Regular labels
  static TextStyle labelMedium({
    bool isArabic = false,
    Color color = AppColors.textSecondary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      height: 1.4,
      color: color,
      isArabic: isArabic,
    );
  }

  /// Label Small - Small labels, tags
  static TextStyle labelSmall({
    bool isArabic = false,
    Color color = AppColors.textTertiary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 11,
      fontWeight: FontWeight.w600,
      height: 1.4,
      color: color,
      isArabic: isArabic,
    );
  }

  // ============================================================================
  // TEXT STYLES - CAPTION (Small text, metadata)
  // ============================================================================

  /// Caption Large
  static TextStyle captionLarge({
    bool isArabic = false,
    Color color = AppColors.textTertiary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: color,
      isArabic: isArabic,
    );
  }

  /// Caption Medium
  static TextStyle captionMedium({
    bool isArabic = false,
    Color color = AppColors.textTertiary,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 11,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: color,
      isArabic: isArabic,
    );
  }

  /// Caption Small
  static TextStyle captionSmall({
    bool isArabic = false,
    Color color = AppColors.textDisabled,
  }) {
    return _getGoogleFontsStyle(
      fontSize: 10,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: color,
      isArabic: isArabic,
    );
  }

  // ============================================================================
  // TEXT STYLES - MONOSPACE (For code, IDs, etc)
  // ============================================================================

  /// Monospace - Code, identifiers
  static TextStyle monospace({
    bool isArabic = false,
    Color color = AppColors.textSecondary,
    double fontSize = 13,
  }) {
    return TextStyle(
      fontFamily: 'JetBrains Mono',
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: color,
    );
  }

  // ============================================================================
  // SPECIAL STYLES
  // ============================================================================

  /// Bold text
  static TextStyle bold({
    required TextStyle baseStyle,
  }) {
    return baseStyle.copyWith(fontWeight: FontWeight.w700);
  }

  /// Italic text
  static TextStyle italic({
    required TextStyle baseStyle,
  }) {
    return baseStyle.copyWith(fontStyle: FontStyle.italic);
  }

  /// With letter spacing
  static TextStyle withLetterSpacing({
    required TextStyle baseStyle,
    double letterSpacing = 0.5,
  }) {
    return baseStyle.copyWith(letterSpacing: letterSpacing);
  }

  /// With line height
  static TextStyle withLineHeight({
    required TextStyle baseStyle,
    double lineHeight = 1.5,
  }) {
    return baseStyle.copyWith(height: lineHeight);
  }
}
