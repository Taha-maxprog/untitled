import '../../data/datasources/local_database.dart';
import '../../data/models/history_model.dart';
import '../../domain/entities/history_entity.dart';
import '../../domain/repositories/history_repository.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  final LocalDatabase localDatabase;

  HistoryRepositoryImpl(this.localDatabase);

  @override
  Future<void> addHistory(HistoryEntity history) async {
    final model = HistoryModel.fromEntity(history);
    await localDatabase.insertHistory(model.toMap());
  }

  @override
  Future<void> clearHistory() async {
    await localDatabase.clearHistory();
  }

  @override
  Future<void> deleteHistory(String id) async {
    await localDatabase.deleteHistory(id);
  }

  @override
  Future<List<HistoryEntity>> getAllHistory() async {
    final rows = await localDatabase.getAllHistory();
    return rows.map((row) => HistoryModel.fromMap(row).toEntity()).toList();
  }

  @override
  Future<List<HistoryEntity>> getHistoryForPrompt(String promptId) async {
    final rows = await localDatabase.getHistoryForPrompt(promptId);
    return rows.map((row) => HistoryModel.fromMap(row).toEntity()).toList();
  }
}
