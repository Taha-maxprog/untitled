import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui' as ui;

/// Preloads and configures fonts for the app (Tajawal + Google Fonts fallback).
final fontsProvider = Provider<FontsLoader>((ref) => FontsLoader());

class FontsLoader {
  bool _loaded = false;

  Future<void> ensureLoaded() async {
    if (_loaded) return;
    // Pre-cache Tajawal and Roboto as fallback
    await GoogleFonts.tajawalTextTheme();
    await GoogleFonts.robotoTextTheme();
    _loaded = true;
  }

  /// Provides a TextStyle family fallback list for Arabic/English
  String getArabicFamily() => 'Tajawal';
  String getEnglishFamily() => GoogleFonts.roboto().fontFamily ?? 'Roboto';
}
