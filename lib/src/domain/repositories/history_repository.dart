import '../entities/history_entity.dart';

/// Repository contract for history data access.
abstract class HistoryRepository {
  Future<void> addHistory(HistoryEntity history);
  Future<List<HistoryEntity>> getAllHistory();
  Future<List<HistoryEntity>> getHistoryForPrompt(String promptId);
  Future<void> deleteHistory(String id);
  Future<void> clearHistory();
}
