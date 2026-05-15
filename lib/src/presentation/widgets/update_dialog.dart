import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../config/app_info.dart';
import '../../core/utils/update_service.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_typography.dart';

class UpdateDialog extends StatelessWidget {
  final UpdateInfo updateInfo;
  final bool isArabic;

  const UpdateDialog({
    super.key,
    required this.updateInfo,
    required this.isArabic,
  });

  Future<void> _openRelease() async {
    final url = updateInfo.htmlUrl;
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.bgCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  Icons.system_update,
                  color: AppColors.primaryPurple,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isArabic ? 'تحديث جديد متاح!' : 'New update available!',
                        style: AppTypography.headingMedium(isArabic: isArabic),
                      ),
                      Text(
                        isArabic
                            ? 'الإصدار: ${updateInfo.latestVersion}'
                            : 'Version: ${updateInfo.latestVersion}',
                        style: AppTypography.bodySmall(
                          isArabic: isArabic,
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Current vs New version
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.bgElevated,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isArabic ? 'الإصدار الحالي' : 'Current version',
                          style: AppTypography.bodySmall(
                            isArabic: isArabic,
                            color: AppColors.textTertiary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          appVersion,
                          style: AppTypography.headingSmall(isArabic: isArabic),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward, color: AppColors.primaryPurple),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          isArabic ? 'النسخة الجديدة' : 'New version',
                          style: AppTypography.bodySmall(
                            isArabic: isArabic,
                            color: AppColors.success,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          updateInfo.latestVersion,
                          style: AppTypography.headingSmall(
                            isArabic: isArabic,
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Release notes
            if (updateInfo.body.isNotEmpty) ...[
              Text(
                isArabic ? 'ملاحظات الإصدار' : 'Release notes',
                style: AppTypography.bodySmall(
                  isArabic: isArabic,
                  color: AppColors.textTertiary,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                constraints: const BoxConstraints(maxHeight: 150),
                decoration: BoxDecoration(
                  color: AppColors.bgElevated,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      updateInfo.body,
                      style: AppTypography.bodySmall(
                        isArabic: isArabic,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Release date
            Row(
              children: [
                Icon(Icons.calendar_today, 
                  color: AppColors.textTertiary, 
                  size: 16
                ),
                const SizedBox(width: 8),
                Text(
                  updateInfo.publishedAt.toString().split(' ')[0],
                  style: AppTypography.bodySmall(
                    isArabic: isArabic,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    isArabic ? 'لاحقاً' : 'Later',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryPurple,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                  onPressed: () {
                    _openRelease();
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.download),
                  label: Text(isArabic ? 'تحميل' : 'Download'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
