import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'dart:convert';

// ============================================================================
// LOCALE NOTIFIER - Manages locale state with persistence
// ============================================================================

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(const Locale('en'));

  /// Initialize locale from local storage
  Future<void> initialize() async {
    try {
      final savedLocale = await _loadLocaleFromStorage();
      if (savedLocale != null) {
        state = savedLocale;
      }
    } catch (e) {
      debugPrint('Error loading locale from storage: $e');
    }
  }

  /// Change locale and persist to storage
  Future<void> changeLocale(String languageCode) async {
    final locale = Locale(languageCode);
    state = locale;
    await _saveLocaleToStorage(languageCode);
  }

  /// Toggle between English and Arabic
  Future<void> toggleLanguage() async {
    final newCode = state.languageCode == 'en' ? 'ar' : 'en';
    await changeLocale(newCode);
  }

  /// Get text direction based on current locale
  TextDirection get textDirection {
    return state.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr;
  }

  /// Check if current locale is Arabic
  bool get isArabic => state.languageCode == 'ar';

  /// Check if current locale is English
  bool get isEnglish => state.languageCode == 'en';

  // ========================================================================
  // PRIVATE METHODS - Storage Operations
  // ========================================================================

  /// Save locale preference to local file
  Future<void> _saveLocaleToStorage(String languageCode) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/locale_preference.json');

      final data = {'locale': languageCode};
      await file.writeAsString(jsonEncode(data));

      debugPrint('Locale saved to storage: $languageCode');
    } catch (e) {
      debugPrint('Error saving locale to storage: $e');
    }
  }

  /// Load locale preference from local file
  Future<Locale?> _loadLocaleFromStorage() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/locale_preference.json');

      if (await file.exists()) {
        final content = await file.readAsString();
        final data = jsonDecode(content) as Map<String, dynamic>;
        final locale = data['locale'] as String?;

        if (locale != null && ['en', 'ar'].contains(locale)) {
          debugPrint('Locale loaded from storage: $locale');
          return Locale(locale);
        }
      }
    } catch (e) {
      debugPrint('Error loading locale from storage: $e');
    }
    return null;
  }
}

// ============================================================================
// RIVERPOD PROVIDERS
// ============================================================================

/// Locale state provider
final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});

/// Text direction provider (derived from locale)
final textDirectionProvider = Provider<TextDirection>((ref) {
  final locale = ref.watch(localeProvider);
  return locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr;
});

/// Language code provider (derived from locale)
final languageCodeProvider = Provider<String>((ref) {
  final locale = ref.watch(localeProvider);
  return locale.languageCode;
});

/// Is Arabic provider (derived from locale)
final isArabicProvider = Provider<bool>((ref) {
  final locale = ref.watch(localeProvider);
  return locale.languageCode == 'ar';
});

/// Is English provider (derived from locale)
final isEnglishProvider = Provider<bool>((ref) {
  final locale = ref.watch(localeProvider);
  return locale.languageCode == 'en';
});

// ============================================================================
// LOCALIZATION DELEGATE
// ============================================================================

/// AppLocalizations - Generated class for accessing localized strings
class AppLocalizations {
  /// Initialize localizations with string data
  static Future<void> init() async {
    // This will be called after ARB generation
    // The generated file will populate localized strings
  }

  /// Get current AppLocalizations instance
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  /// Translate key to localized string
  String translate(String key) {
    return key; // Placeholder - will be replaced by generated code
  }
}

/// AppLocalizationsDelegate - Implements LocalizationsDelegate
class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  @override
  bool isSupported(Locale locale) {
    return ['en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    // TODO: Load strings for locale
    return AppLocalizations();
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
