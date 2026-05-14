import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/history_entity.dart';
import '../../domain/entities/prompt_entity.dart';
import '../providers/history_list_provider.dart';
import '../providers/prompt_list_provider.dart';
import '../providers/category_list_provider.dart';
import '../widgets/prompt_card.dart';
import '../widgets/prompt_editor_dialog.dart';
import '../widgets/empty_state.dart';
import '../../localization/locale_provider.dart';

enum PromptFilter { all, favorites, archived }

class PromptScreen extends ConsumerStatefulWidget {
  final String searchQuery;

  const PromptScreen({super.key, required this.searchQuery});

  @override
  ConsumerState<PromptScreen> createState() => _PromptScreenState();
}

class _PromptScreenState extends ConsumerState<PromptScreen> {
  PromptFilter _filter = PromptFilter.all;

  Future<void> _onEditPrompt(PromptEntity existing) async {
    final updated = await showDialog<PromptEntity>(
      context: context,
      builder: (context) => PromptEditorDialog(
        prompt: existing,
        onSave: (prompt) {},
      ),
    );

    if (updated != null) {
      await ref.read(promptListProvider.notifier).updatePrompt(updated);
    }
  }

  Future<void> _onCopyPrompt(PromptEntity prompt) async {
    await Clipboard.setData(ClipboardData(text: prompt.content));
    await ref.read(historyListProvider.notifier).addHistory(
          HistoryEntity(
            id: const Uuid().v4(),
            promptId: prompt.id,
            copiedAt: DateTime.now(),
          ),
        );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(ref.watch(isArabicProvider)
              ? 'تم نسخ النص إلى الحافظة'
              : 'Copied to clipboard'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = ref.watch(isArabicProvider);
    final promptState = ref.watch(promptListProvider);
    final categoriesState = ref.watch(categoryListProvider);
    final categories = categoriesState.value ?? [];

    final promptList = promptState.maybeWhen(
      data: (prompts) {
        return prompts.where((prompt) {
          final query = widget.searchQuery.toLowerCase();
          final matchesSearch = query.isEmpty ||
              prompt.title.toLowerCase().contains(query) ||
              prompt.content.toLowerCase().contains(query) ||
              prompt.tags.any((tag) => tag.toLowerCase().contains(query));

          final matchesFilter = switch (_filter) {
            PromptFilter.favorites => prompt.isFavorite && !prompt.isArchived,
            PromptFilter.archived => prompt.isArchived,
            PromptFilter.all => true,
          };

          return matchesSearch && matchesFilter;
        }).toList();
      },
      orElse: () => [],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: Text(isArabic ? 'الكل' : 'All'),
                  selected: _filter == PromptFilter.all,
                  onSelected: (_) => setState(() => _filter = PromptFilter.all),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ChoiceChip(
                  label: Text(isArabic ? 'المفضلة' : 'Favorites'),
                  selected: _filter == PromptFilter.favorites,
                  onSelected: (_) =>
                      setState(() => _filter = PromptFilter.favorites),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ChoiceChip(
                  label: Text(isArabic ? 'المؤرشفة' : 'Archived'),
                  selected: _filter == PromptFilter.archived,
                  onSelected: (_) =>
                      setState(() => _filter = PromptFilter.archived),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Expanded(
          child: promptState.when(
            data: (_) {
              if (promptList.isEmpty) {
                return EmptyState(
                  icon: Icons.note_alt_outlined,
                  title: isArabic ? 'لا يوجد أوامر' : 'No prompts yet',
                  description: isArabic
                      ? 'اضغط على زر الإضافة لإنشاء أول أمر.'
                      : 'Tap the add button to create your first prompt.',
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: promptList.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final prompt = promptList[index];
                  final categoryIndex = categories.indexWhere(
                    (category) => category.id == prompt.categoryId,
                  );
                  final category =
                      categoryIndex >= 0 ? categories[categoryIndex] : null;
                  final hasCategory =
                      prompt.categoryId != null && category != null;

                  return PromptCard(
                    prompt: prompt,
                    category: hasCategory ? category : null,
                    isArabic: isArabic,
                    onToggleFavorite: () => ref
                        .read(promptListProvider.notifier)
                        .toggleFavorite(prompt.id, !prompt.isFavorite),
                    onToggleArchive: () => ref
                        .read(promptListProvider.notifier)
                        .archivePrompt(prompt.id, !prompt.isArchived),
                    onEdit: () => _onEditPrompt(prompt),
                    onDelete: () => ref
                        .read(promptListProvider.notifier)
                        .deletePrompt(prompt.id),
                    onCopy: () => _onCopyPrompt(prompt),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => Center(child: Text(error.toString())),
          ),
        ),
      ],
    );
  }
}
