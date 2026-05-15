import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/history_repository_impl.dart';
import '../../domain/entities/history_entity.dart';
import 'database_provider.dart';

class HistoryListNotifier
    extends StateNotifier<AsyncValue<List<HistoryEntity>>> {
  HistoryListNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadHistory();
  }

  final Ref _ref;

  Future<HistoryRepositoryImpl> _getRepository() async {
    final database = await _ref.read(localDatabaseProvider.future);
    return HistoryRepositoryImpl(database);
  }

  Future<void> loadHistory() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = await _getRepository();
      return repository.getAllHistory();
    });
  }

  Future<List<HistoryEntity>> loadHistoryForPrompt(String promptId) async {
    final repository = await _getRepository();
    return repository.getHistoryForPrompt(promptId);
  }

  Future<void> addHistory(HistoryEntity history) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _getRepository();
      await repository.addHistory(history);
      await loadHistory();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteHistory(String id) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _getRepository();
      await repository.deleteHistory(id);
      await loadHistory();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> clearHistory() async {
    state = const AsyncValue.loading();
    try {
      final repository = await _getRepository();
      await repository.clearHistory();
      await loadHistory();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

final historyListProvider =
    StateNotifierProvider<HistoryListNotifier, AsyncValue<List<HistoryEntity>>>(
  (ref) => HistoryListNotifier(ref),
);
