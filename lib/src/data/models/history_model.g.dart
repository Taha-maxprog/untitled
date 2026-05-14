// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoryModel _$HistoryModelFromJson(Map<String, dynamic> json) => HistoryModel(
      id: json['id'] as String,
      promptId: json['promptId'] as String,
      copiedAt: DateTime.parse(json['copiedAt'] as String),
    );

Map<String, dynamic> _$HistoryModelToJson(HistoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'promptId': instance.promptId,
      'copiedAt': instance.copiedAt.toIso8601String(),
    };
