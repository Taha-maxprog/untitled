import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_colors.dart';
import 'app_typography.dart';

/// Riverpod provider for theme data
/// Manages dark purple premium theme for Prompt Pocket
final themeProvider = Provider<ThemeData>((ref) {
  return _buildPromptPocketTheme();
});

/// Build the complete Prompt Pocket theme
ThemeData _buildPromptPocketTheme() {
  const primaryColor = AppColors.primaryPurple;
  const backgroundColor = AppColors.bgDark;
  const surfaceColor = AppColors.bgCard;
  const errorColor = AppColors.error;

  return ThemeData(
    // ========================================================================
    // CORE THEME PROPERTIES
    // ========================================================================
    useMaterial3: true,
    brightness: Brightness.dark,

    // Primary color scheme
    colorScheme: ColorScheme.dark(
      primary: primaryColor,
      onPrimary: Colors.white,
      secondary: AppColors.accentPurple,
      onSecondary: Colors.white,
      surface: surfaceColor,
      onSurface: AppColors.textPrimary,
      error: errorColor,
      onError: Colors.white,
      outline: AppColors.borderPrimary,
      outlineVariant: AppColors.borderSecondary,
      scrim: Colors.black.withOpacity(0.5),
    ),

    scaffoldBackgroundColor: backgroundColor,
    canvasColor: backgroundColor,

    // ========================================================================
    // TEXT THEME
    // ========================================================================
    textTheme: TextTheme(
      displayLarge: AppTypography.displayLarge(),
      displayMedium: AppTypography.displayMedium(),
      displaySmall: AppTypography.displaySmall(),
      headlineLarge: AppTypography.headingLarge(),
      headlineMedium: AppTypography.headingMedium(),
      headlineSmall: AppTypography.headingSmall(),
      bodyLarge: AppTypography.bodyLarge(),
      bodyMedium: AppTypography.bodyMedium(),
      bodySmall: AppTypography.bodySmall(),
      labelLarge: AppTypography.labelLarge(),
      labelMedium: AppTypography.labelMedium(),
      labelSmall: AppTypography.labelSmall(),
      titleLarge: AppTypography.headingLarge(),
      titleMedium: AppTypography.headingMedium(),
      titleSmall: AppTypography.headingSmall(),
    ),

    // ========================================================================
    // APP BAR
    // ========================================================================
    appBarTheme: AppBarTheme(
      backgroundColor: backgroundColor,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: AppTypography.headingLarge(),
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      actionsIconTheme: const IconThemeData(color: AppColors.textPrimary),
    ),

    // ========================================================================
    // CARD & SURFACE
    // ========================================================================
    cardTheme: CardTheme(
      color: surfaceColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.all(0),
    ),

    // ========================================================================
    // INPUT DECORATION
    // ========================================================================
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.bgCard,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderPrimary),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderPrimary, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: errorColor, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: errorColor, width: 2),
      ),
      hintStyle: AppTypography.bodyMedium(color: AppColors.textTertiary),
      labelStyle: AppTypography.labelMedium(),
      helperStyle: AppTypography.bodySmall(color: AppColors.textTertiary),
      errorStyle: AppTypography.bodySmall(color: errorColor),
      prefixIconColor: AppColors.textTertiary,
      suffixIconColor: AppColors.textTertiary,
    ),

    // ========================================================================
    // BUTTON STYLES
    // ========================================================================
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: AppTypography.labelLarge(),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryColor,
        side: const BorderSide(color: AppColors.borderPrimary),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: AppTypography.labelLarge(),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        textStyle: AppTypography.labelLarge(),
      ),
    ),

    // ========================================================================
    // FLOATING ACTION BUTTON
    // ========================================================================
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      elevation: 4,
      highlightElevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    // ========================================================================
    // ICON THEME
    // ========================================================================
    iconTheme: const IconThemeData(
      color: AppColors.textSecondary,
      size: 24,
    ),

    // ========================================================================
    // DIALOG THEME
    // ========================================================================
    dialogTheme: DialogTheme(
      backgroundColor: AppColors.bgCard,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      surfaceTintColor: AppColors.bgCard,
    ),

    // ========================================================================
    // BOTTOM SHEET THEME
    // ========================================================================
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.bgCard,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      constraints: BoxConstraints(minWidth: double.infinity),
    ),

    // ========================================================================
    // SNACKBAR THEME
    // ========================================================================
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.bgElevated,
      contentTextStyle: AppTypography.bodyMedium(),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 4,
      behavior: SnackBarBehavior.floating,
    ),

    // ========================================================================
    // CHIP THEME
    // ========================================================================
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.bgCard,
      selectedColor: primaryColor,
      labelStyle: AppTypography.labelMedium(),
      secondaryLabelStyle: AppTypography.labelMedium(color: Colors.white),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: AppColors.borderPrimary),
      ),
      side: const BorderSide(color: AppColors.borderPrimary),
    ),

    // ========================================================================
    // PROGRESS INDICATORS
    // ========================================================================
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primaryColor,
      linearTrackColor: AppColors.borderPrimary,
    ),

    // ========================================================================
    // SWITCH & CHECKBOX
    // ========================================================================
    switchTheme: SwitchThemeData(
      thumbColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return primaryColor;
        }
        return AppColors.textTertiary;
      }),
      trackColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return primaryColor.withOpacity(0.5);
        }
        return AppColors.borderPrimary;
      }),
    ),

    checkboxTheme: CheckboxThemeData(
      fillColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return primaryColor;
        }
        return Colors.transparent;
      }),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
      side: const BorderSide(color: AppColors.borderPrimary),
    ),

    // ========================================================================
    // DIVIDER
    // ========================================================================
    dividerTheme: const DividerThemeData(
      color: AppColors.divider,
      thickness: 1,
      space: 16,
    ),

    // ========================================================================
    // OTHER THEME PROPERTIES
    // ========================================================================
    popupMenuTheme: PopupMenuThemeData(
      color: AppColors.bgCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 8,
      textStyle: AppTypography.bodyMedium(),
    ),

    scrollbarTheme: ScrollbarThemeData(
      thumbColor: MaterialStateProperty.all(AppColors.borderPrimary),
      trackColor: MaterialStateProperty.all(AppColors.bgCard),
      trackBorderColor: MaterialStateProperty.all(Colors.transparent),
      radius: const Radius.circular(4),
      thickness: MaterialStateProperty.all(6),
    ),

    shadowColor: AppColors.shadowColor,
    highlightColor: primaryColor.withOpacity(0.1),
    splashColor: primaryColor.withOpacity(0.2),
    disabledColor: AppColors.textDisabled,
    indicatorColor: primaryColor,
  );
}
