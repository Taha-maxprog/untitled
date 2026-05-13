import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_typography.dart';
import '../../localization/locale_provider.dart';

/// Placeholder home screen for Stage 1
/// This will be replaced with the full home screen in Stage 3
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isArabic = ref.watch(isArabicProvider);
    final languageCode = ref.watch(languageCodeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(isArabic ? 'جيب الأوامر' : 'Prompt Pocket'),
        actions: [
          // Language toggle button
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () async {
              await ref.read(localeProvider.notifier).toggleLanguage();
            },
            tooltip: isArabic ? 'English' : 'العربية',
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Icon Placeholder
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.primaryPurple,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryPurple.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Icon(
                Icons.note_alt_rounded,
                size: 60,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),

            // Welcome Text
            Text(
              isArabic ? 'مرحبا بك في جيب الأوامر' : 'Welcome to Prompt Pocket',
              style: AppTypography.headingLarge(isArabic: isArabic),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),

            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                isArabic
                    ? 'مدير أوامر محمول وفاخر مصمم لزيادة إنتاجيتك'
                    : 'A premium compact prompt manager for desktop',
                style: AppTypography.bodyMedium(
                  isArabic: isArabic,
                  color: AppColors.textTertiary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),

            // Current Settings Display
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderPrimary),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'إعدادات المرحلة الأولى' : 'Stage 1 Settings',
                    style: AppTypography.labelLarge(isArabic: isArabic),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${isArabic ? 'اللغة' : 'Language'}: $languageCode',
                    style: AppTypography.bodySmall(isArabic: isArabic),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isArabic ? 'الاتجاه: RTL' : 'Direction: LTR',
                    style: AppTypography.bodySmall(isArabic: isArabic),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isArabic ? 'المظهر: مظلم' : 'Theme: Dark',
                    style: AppTypography.bodySmall(isArabic: isArabic),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Get Started Button
            ElevatedButton(
              onPressed: () {
                // This will navigate to the prompt creation screen in Stage 4
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isArabic
                          ? 'قريباً: إنشاء أول أمر'
                          : 'Coming Soon: Create your first prompt',
                    ),
                  ),
                );
              },
              child: Text(
                isArabic ? 'إنشاء أول أمر' : 'Create Your First Prompt',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
