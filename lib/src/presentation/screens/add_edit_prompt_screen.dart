import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:prompt_pocket/src/localization/locale_provider.dart';
import 'package:prompt_pocket/src/config/theme/app_colors.dart';
import 'package:prompt_pocket/src/config/theme/app_typography.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AddEditPromptScreen extends ConsumerWidget {
  final String? promptId;
  const AddEditPromptScreen({super.key, this.promptId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = ref.watch(appLocalizationsProvider);
    final textDirection = ref.watch(textDirectionProvider);

    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        appBar: AppBar(
          title: Text(promptId == null
              ? appLocalizations.addPrompt
              : appLocalizations.editPrompt),
          backgroundColor: AppColors.deepPurple,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                promptId == null
                    ? appLocalizations.addPromptScreen
                    : appLocalizations.editPromptScreen,
                style: AppTypography.displaySmall.copyWith(
                  color: AppColors.primaryText,
                ),
              ),
              if (promptId != null)
                Text(
                  'Prompt ID: $promptId',
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.secondaryText,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
