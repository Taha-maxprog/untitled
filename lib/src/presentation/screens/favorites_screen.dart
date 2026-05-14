import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:prompt_pocket/src/localization/locale_provider.dart';
import 'package:prompt_pocket/src/config/theme/app_colors.dart';
import 'package:prompt_pocket/src/config/theme/app_typography.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = ref.watch(appLocalizationsProvider);
    final textDirection = ref.watch(textDirectionProvider);

    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        appBar: AppBar(
          title: Text(appLocalizations.favorites),
          backgroundColor: AppColors.deepPurple,
        ),
        body: Center(
          child: Text(
            appLocalizations.favoritesScreen,
            style: AppTypography.displaySmall.copyWith(
              color: AppColors.primaryText,
            ),
          ),
        ),
      ),
    );
  }
}
