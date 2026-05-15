import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:window_size/window_size.dart';
import 'src/config/app_info.dart';
import 'src/config/theme/theme_provider.dart';
import 'src/localization/locale_provider.dart';
import 'src/config/routes/app_router.dart';
import 'src/presentation/providers/update_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    setWindowTitle(appName);
    setWindowMinSize(const Size(500, 850));
    setWindowMaxSize(const Size(500, 850));
  }

  runApp(
    const ProviderScope(
      child: PromptPocketApp(),
    ),
  );
}

/// Main Application Widget
/// Sets up theme, localization, and responsive window size
class PromptPocketApp extends ConsumerStatefulWidget {
  const PromptPocketApp({super.key});

  @override
  ConsumerState<PromptPocketApp> createState() => _PromptPocketAppState();
}

class _PromptPocketAppState extends ConsumerState<PromptPocketApp> {
  @override
  void initState() {
    super.initState();
    _initializeLocale();
    ref.read(updateNotifierProvider.notifier).checkForUpdates();
  }

  /// Initialize locale preference from storage
  Future<void> _initializeLocale() async {
    final notifier = ref.read(localeProvider.notifier);
    await notifier.initialize();
  }

  @override
  Widget build(BuildContext context) {
    // Watch theme and locale providers
    final theme = ref.watch(themeProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      // ==================================================================
      // BASIC CONFIGURATION
      // ==================================================================
      title: 'Prompt Pocket',
      debugShowCheckedModeBanner: false,

      // ==================================================================
      // THEMING
      // ==================================================================
      theme: theme,

      // ==================================================================
      // LOCALIZATION
      // ==================================================================
      locale: locale,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('ar', 'SA'),
      ],

      // ==================================================================
      // HOME & NAVIGATION
      // ==================================================================
      routerConfig: AppRouter.router,

      // ==================================================================
      // RESPONSIVE CONFIGURATION (Desktop)
      // ==================================================================
      builder: (context, child) {
        // Set window size constraints for desktop (430x850)
        // This creates a mobile-like experience on desktop
        return Center(
          child: SizedBox(
            width: 430,
            height: 850,
            child: child,
          ),
        );
      },
    );
  }
}
