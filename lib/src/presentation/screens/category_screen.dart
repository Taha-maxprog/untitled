import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/category_entity.dart';
import '../providers/category_list_provider.dart';
import '../widgets/category_editor_dialog.dart';
import '../widgets/empty_state.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_typography.dart';
import '../../localization/locale_provider.dart';

class CategoryScreen extends ConsumerWidget {
  const CategoryScreen({super.key});

  Future<void> _showCategoryDialog(BuildContext context, WidgetRef ref,
      [CategoryEntity? category]) async {
    await showDialog<void>(
      context: context,
      builder: (context) => CategoryEditorDialog(
        category: category,
        onSave: (value) {
          final notifier = ref.read(categoryListProvider.notifier);
          if (category == null) {
            notifier.addCategory(value);
          } else {
            notifier.updateCategory(value);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isArabic = ref.watch(isArabicProvider);
    final state = ref.watch(categoryListProvider);

    return state.when(
      data: (categories) {
        if (categories.isEmpty) {
          return EmptyState(
            icon: Icons.category_outlined,
            title: isArabic ? 'لا توجد فئات' : 'No categories yet',
            description: isArabic
                ? 'أنشئ فئة لتصنيف أوامرك بسرعة.'
                : 'Create a category to organize prompts quickly.',
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: categories.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final category = categories[index];
            return Card(
              color: AppColors.bgCard,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18)),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      AppColors.getCategoryColor(category.colorIndex),
                ),
                title: Text(category.name,
                    style: AppTypography.headingMedium(isArabic: isArabic)),
                subtitle: Text(
                  '${isArabic ? 'أُنشئت' : 'Created'}: ${category.createdAt.toLocal().toString().split(' ').first}',
                  style: AppTypography.bodySmall(
                      isArabic: isArabic, color: AppColors.textTertiary),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () =>
                          _showCategoryDialog(context, ref, category),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => ref
                          .read(categoryListProvider.notifier)
                          .deleteCategory(category.id),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(child: Text(error.toString())),
    );
  }
}
