import 'package:flutter/foundation.dart';

/// Business entity representing a category tag for prompts.
@immutable
class CategoryEntity {
  final String id;
  final String name;
  final int colorIndex;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.colorIndex = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  CategoryEntity copyWith({
    String? name,
    int? colorIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CategoryEntity(
      id: id,
      name: name ?? this.name,
      colorIndex: colorIndex ?? this.colorIndex,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
