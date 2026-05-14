import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/prompt_entity.dart';

part 'prompt_model.g.dart';

@JsonSerializable()
class PromptModel {
  final String id;
  final String title;
  final String content;
  final String? categoryId;
  final List<String> tags;
  final bool isFavorite;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;

  PromptModel({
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

  factory PromptModel.fromJson(Map<String, dynamic> json) =>
      _$PromptModelFromJson(json);
  Map<String, dynamic> toJson() => _$PromptModelToJson(this);

  factory PromptModel.fromEntity(PromptEntity entity) {
    return PromptModel(
      id: entity.id,
      title: entity.title,
      content: entity.content,
      categoryId: entity.categoryId,
      tags: entity.tags,
      isFavorite: entity.isFavorite,
      isArchived: entity.isArchived,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  PromptEntity toEntity() {
    return PromptEntity(
      id: id,
      title: title,
      content: content,
      categoryId: categoryId,
      tags: tags,
      isFavorite: isFavorite,
      isArchived: isArchived,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  PromptModel copyWith({
    String? id,
    String? title,
    String? content,
    String? categoryId,
    List<String>? tags,
    bool? isFavorite,
    bool? isArchived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PromptModel(
      id: id ?? this.id,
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

  factory PromptModel.fromMap(Map<String, dynamic> map) {
    return PromptModel(
      id: map['id'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
      categoryId: map['category_id'] as String?,
      tags: map['tags'] == null || (map['tags'] as String).isEmpty
          ? []
          : List<String>.from(
              jsonDecode(map['tags'] as String) as List<dynamic>),
      isFavorite: (map['is_favorite'] as int) == 1,
      isArchived: (map['is_archived'] as int) == 1,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'category_id': categoryId,
      'tags': jsonEncode(tags),
      'is_favorite': isFavorite ? 1 : 0,
      'is_archived': isArchived ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
