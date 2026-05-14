import 'package:flutter/foundation.dart';

/// Business entity representing a prompt in Prompt Pocket.
@immutable
class PromptEntity {
  final String id;
  final String title;
  final String content;
  final String? categoryId;
  final List<String> tags;
  final bool isFavorite;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PromptEntity({
    required this.id,
    required this.title,
    required this.content,
    this.categoryId,
    this.tags = const [],
    this.isFavorite = false,
    this.isArchived = false,
    required this.createdAt,
    required this.updatedAt,
  });

  PromptEntity copyWith({
    String? title,
    String? content,
    String? categoryId,
    List<String>? tags,
    bool? isFavorite,
    bool? isArchived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PromptEntity(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      categoryId: categoryId ?? this.categoryId,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
