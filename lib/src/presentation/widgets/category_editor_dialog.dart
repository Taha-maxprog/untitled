import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/category_entity.dart';
import '../../localization/locale_provider.dart';

class CategoryEditorDialog extends ConsumerStatefulWidget {
  final CategoryEntity? category;
  final void Function(CategoryEntity category) onSave;

  const CategoryEditorDialog({
    super.key,
    this.category,
    required this.onSave,
  });

  @override
  ConsumerState<CategoryEditorDialog> createState() =>
      _CategoryEditorDialogState();
}

class _CategoryEditorDialogState extends ConsumerState<CategoryEditorDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  int _colorIndex = 0;

  @override
  void initState() {
    super.initState();
    final category = widget.category;
    _nameController = TextEditingController(text: category?.name ?? '');
    _colorIndex = category?.colorIndex ?? 0;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _saveCategory() {
    if (!_formKey.currentState!.validate()) return;
    final now = DateTime.now();
    final category = widget.category;
    final entity = CategoryEntity(
      id: category?.id ?? const Uuid().v4(),
      name: _nameController.text.trim(),
      colorIndex: _colorIndex,
      createdAt: category?.createdAt ?? now,
      updatedAt: now,
    );
    widget.onSave(entity);
    Navigator.of(context).pop(entity);
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = ref.watch(isArabicProvider);
    final titleLabel = isArabic ? 'الفئة' : 'Category';
    final nameLabel = isArabic ? 'الاسم' : 'Name';
    final saveLabel = isArabic ? 'حفظ' : 'Save';
    final cancelLabel = isArabic ? 'إلغاء' : 'Cancel';
    final heading = widget.category == null
        ? (isArabic ? 'أضف فئة جديدة' : 'Add New Category')
        : (isArabic ? 'تعديل الفئة' : 'Edit Category');

    return AlertDialog(
      title: Text(heading),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(labelText: nameLabel),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return isArabic
                      ? 'الرجاء إدخال اسم الفئة'
                      : 'Please enter a category name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<int>(
              value: _colorIndex,
              decoration: InputDecoration(labelText: titleLabel),
              items: List.generate(
                8,
                (index) => DropdownMenuItem<int>(
                  value: index,
                  child: Text('${isArabic ? 'لون' : 'Color'} ${index + 1}'),
                ),
              ),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _colorIndex = value);
                }
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(cancelLabel),
        ),
        ElevatedButton(
          onPressed: _saveCategory,
          child: Text(saveLabel),
        ),
      ],
    );
  }
}
