import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/prompt_entity.dart';
import '../../presentation/providers/category_list_provider.dart';
import '../../localization/locale_provider.dart';

class PromptEditorDialog extends ConsumerStatefulWidget {
  final PromptEntity? prompt;
  final void Function(PromptEntity prompt) onSave;

  const PromptEditorDialog({
    super.key,
    this.prompt,
    required this.onSave,
  });

  @override
  ConsumerState<PromptEditorDialog> createState() => _PromptEditorDialogState();
}

class _PromptEditorDialogState extends ConsumerState<PromptEditorDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late TextEditingController _tagsController;
  String? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    final prompt = widget.prompt;
    _titleController = TextEditingController(text: prompt?.title ?? '');
    _contentController = TextEditingController(text: prompt?.content ?? '');
    _tagsController =
        TextEditingController(text: prompt?.tags.join(', ') ?? '');
    _selectedCategoryId = prompt?.categoryId;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  void _savePrompt() {
    if (!_formKey.currentState!.validate()) return;
    final now = DateTime.now();
    final prompt = widget.prompt;
    final entity = PromptEntity(
      id: prompt?.id ?? const Uuid().v4(),
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      categoryId: _selectedCategoryId,
      tags: _tagsController.text
          .split(',')
          .map((tag) => tag.trim())
          .where((tag) => tag.isNotEmpty)
          .toList(),
      isFavorite: prompt?.isFavorite ?? false,
      isArchived: prompt?.isArchived ?? false,
      createdAt: prompt?.createdAt ?? now,
      updatedAt: now,
    );
    widget.onSave(entity);
    Navigator.of(context).pop(entity);
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = ref.watch(isArabicProvider);
    final categoriesState = ref.watch(categoryListProvider);
    final categories = categoriesState.value ?? [];
    final categoryLabel = isArabic ? 'التصنيف' : 'Category';
    final titleLabel = isArabic ? 'العنوان' : 'Title';
    final contentLabel = isArabic ? 'المحتوى' : 'Content';
    final tagsLabel =
        isArabic ? 'العلامات (مفصولة بفواصل)' : 'Tags (comma-separated)';
    final saveLabel = isArabic ? 'حفظ' : 'Save';
    final cancelLabel = isArabic ? 'إلغاء' : 'Cancel';
    final heading = widget.prompt == null
        ? (isArabic ? 'أضف أمر جديد' : 'Add New Prompt')
        : (isArabic ? 'تعديل الأمر' : 'Edit Prompt');

    return AlertDialog(
      title: Text(heading),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: titleLabel),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return isArabic
                        ? 'الرجاء إدخال العنوان'
                        : 'Please enter a title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _contentController,
                decoration: InputDecoration(labelText: contentLabel),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return isArabic
                        ? 'الرجاء إدخال المحتوى'
                        : 'Please enter content';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String?>(
                value: _selectedCategoryId,
                decoration: InputDecoration(labelText: categoryLabel),
                items: [
                  DropdownMenuItem<String?>(
                    value: null,
                    child: Text(isArabic ? 'بدون تصنيف' : 'No category'),
                  ),
                  ...categories.map(
                    (category) => DropdownMenuItem<String?>(
                      value: category.id,
                      child: Text(category.name),
                    ),
                  )
                ],
                onChanged: (value) =>
                    setState(() => _selectedCategoryId = value),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _tagsController,
                decoration: InputDecoration(labelText: tagsLabel),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(cancelLabel),
        ),
        ElevatedButton(
          onPressed: _savePrompt,
          child: Text(saveLabel),
        ),
      ],
    );
  }
}
