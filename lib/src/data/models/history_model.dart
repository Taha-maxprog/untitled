import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/history_entity.dart';

part 'history_model.g.dart';

@JsonSerializable()
class HistoryModel {
  final String id;
  final String promptId;
  final DateTime copiedAt;

  HistoryModel({
    required this.id,
    required this.promptId,
    required this.copiedAt,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) =>
      _$HistoryModelFromJson(json);
  Map<String, dynamic> toJson() => _$HistoryModelToJson(this);

  factory HistoryModel.fromEntity(HistoryEntity entity) {
    return HistoryModel(
      id: entity.id,
      promptId: entity.promptId,
      copiedAt: entity.copiedAt,
    );
  }

  HistoryEntity toEntity() {
    return HistoryEntity(
      id: id,
      promptId: promptId,
      copiedAt: copiedAt,
    );
  }

  factory HistoryModel.fromMap(Map<String, dynamic> map) {
    return HistoryModel(
      id: map['id'] as String,
      promptId: map['prompt_id'] as String,
      copiedAt: DateTime.parse(map['copied_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'prompt_id': promptId,
      'copied_at': copiedAt.toIso8601String(),
    };
  }
}
