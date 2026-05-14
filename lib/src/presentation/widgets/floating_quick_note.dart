import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/prompt_entity.dart';
import '../providers/prompt_list_provider.dart';
import '../../localization/locale_provider.dart';

class FloatingQuickNote extends ConsumerStatefulWidget {
  const FloatingQuickNote({super.key});

  @override
  ConsumerState<FloatingQuickNote> createState() => _FloatingQuickNoteState();
}

class _FloatingQuickNoteState extends ConsumerState<FloatingQuickNote> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _saveQuickNote() async {
    final now = DateTime.now();
    final entity = PromptEntity(
      id: const Uuid().v4(),
      title: _titleController.text.trim().isEmpty
          ? 'Quick Note'
          : _titleController.text.trim(),
      content: _contentController.text.trim(),
      createdAt: now,
      updatedAt: now,
    );
    await ref.read(promptListProvider.notifier).addPrompt(entity);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = ref.watch(isArabicProvider);
    return Dialog(
      backgroundColor: const Color(0xFF111018).withOpacity(0.95),
      insetPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: isArabic ? 'عنوان الملاحظة' : 'Note title',
                border: InputBorder.none,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _contentController,
              decoration: InputDecoration(
                hintText: isArabic ? 'أكتب ملاحظتك هنا...' : 'Write your note...',
                border: InputBorder.none,
              ),
              maxLines: 6,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(isArabic ? 'إلغاء' : 'Cancel'),
                ),
                ElevatedButton(
                  onPressed: _saveQuickNote,
                  child: Text(isArabic ? 'حفظ' : 'Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
