import 'package:flutter/foundation.dart';

/// Business entity representing prompt copy history.
@immutable
class HistoryEntity {
  final String id;
  final String promptId;
  final DateTime copiedAt;

  const HistoryEntity({
    required this.id,
    required this.promptId,
    required this.copiedAt,
  });

  HistoryEntity copyWith({
    String? promptId,
    DateTime? copiedAt,
  }) {
    return HistoryEntity(
      id: id,
      promptId: promptId ?? this.promptId,
      copiedAt: copiedAt ?? this.copiedAt,
    );
  }
}
