import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/history_list_provider.dart';
import '../widgets/empty_state.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_typography.dart';
import '../../localization/locale_provider.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isArabic = ref.watch(isArabicProvider);
    final state = ref.watch(historyListProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            icon: const Icon(Icons.delete_forever),
            label: Text(isArabic ? 'مسح السجل' : 'Clear History'),
            onPressed: () =>
                ref.read(historyListProvider.notifier).clearHistory(),
          ),
        ),
        Expanded(
          child: state.when(
            data: (historyItems) {
              if (historyItems.isEmpty) {
                return EmptyState(
                  icon: Icons.history,
                  title: isArabic ? 'السجل فارغ' : 'No history yet',
                  description: isArabic
                      ? 'عندما تنسخ أمرًا، سيظهر هنا.'
                      : 'Copied prompts will appear here.',
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: historyItems.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final history = historyItems[index];
                  return Card(
                    color: AppColors.bgCard,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18)),
                    child: ListTile(
                      title: Text(
                        history.promptId,
                        style: AppTypography.headingSmall(isArabic: isArabic),
                      ),
                      subtitle: Text(
                        '${isArabic ? 'نسخ في' : 'Copied at'} ${history.copiedAt.toLocal().toString().split('.').first}',
                        style: AppTypography.bodySmall(
                            isArabic: isArabic, color: AppColors.textTertiary),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => ref
                            .read(historyListProvider.notifier)
                            .deleteHistory(history.id),
                      ),
                    ),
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
