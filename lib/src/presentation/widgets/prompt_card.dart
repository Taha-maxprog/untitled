import 'package:flutter/material.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_typography.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/prompt_entity.dart';

class PromptCard extends StatelessWidget {
  final PromptEntity prompt;
  final CategoryEntity? category;
  final bool isArabic;
  final VoidCallback onToggleFavorite;
  final VoidCallback onToggleArchive;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onCopy;

  const PromptCard({
    super.key,
    required this.prompt,
    this.category,
    required this.isArabic,
    required this.onToggleFavorite,
    required this.onToggleArchive,
    required this.onEdit,
    required this.onDelete,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    final subtitle = prompt.content.length > 120
        ? '${prompt.content.substring(0, 120)}...'
        : prompt.content;

    return Card(
      color: AppColors.bgCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    prompt.title,
                    style: AppTypography.headingMedium(isArabic: isArabic),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: Icon(
                    prompt.isFavorite ? Icons.star : Icons.star_border,
                    color: prompt.isFavorite
                        ? AppColors.success
                        : AppColors.textSecondary,
                  ),
                  onPressed: onToggleFavorite,
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (category != null)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.getCategoryColor(category!.colorIndex)
                      .withOpacity(0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  category!.name,
                  style: AppTypography.labelLarge(isArabic: isArabic),
                ),
              ),
            if (category != null) const SizedBox(height: 10),
            Text(subtitle,
                style: AppTypography.bodyMedium(
                    isArabic: isArabic, color: AppColors.textSecondary)),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                ...prompt.tags.map(
                  (tag) => Chip(
                    backgroundColor: AppColors.primaryPurple.withOpacity(0.12),
                    label: Text(tag,
                        style: AppTypography.bodySmall(
                            isArabic: isArabic,
                            color: AppColors.primaryPurple)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Text(
                  prompt.isArchived
                      ? (isArabic ? 'مؤرشف' : 'Archived')
                      : (isArabic ? 'نشط' : 'Active'),
                  style: AppTypography.labelSmall(
                      isArabic: isArabic, color: AppColors.textTertiary),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: onCopy,
                  tooltip: isArabic ? 'نسخ' : 'Copy',
                ),
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: onEdit,
                  tooltip: isArabic ? 'تعديل' : 'Edit',
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: onDelete,
                  tooltip: isArabic ? 'حذف' : 'Delete',
                ),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: prompt.isArchived
                    ? AppColors.info
                    : AppColors.primaryPurple,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: onToggleArchive,
              child: Text(
                prompt.isArchived
                    ? (isArabic ? 'إلغاء الأرشفة' : 'Unarchive')
                    : (isArabic ? 'أرشفة' : 'Archive'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
