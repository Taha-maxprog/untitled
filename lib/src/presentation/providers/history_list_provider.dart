import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/history_entity.dart';
import 'database_provider.dart';

class HistoryListNotifier
    extends StateNotifier<AsyncValue<List<HistoryEntity>>> {
  HistoryListNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadHistory();
  }

  final Ref _ref;

  Future<void> loadHistory() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = _ref.read(historyRepositoryProvider);
      return repository.getAllHistory();
    });
  }

  Future<List<HistoryEntity>> loadHistoryForPrompt(String promptId) async {
    final repository = _ref.read(historyRepositoryProvider);
    return repository.getHistoryForPrompt(promptId);
  }

  Future<void> addHistory(HistoryEntity history) async {
    state = const AsyncValue.loading();
    try {
      final repository = _ref.read(historyRepositoryProvider);
      await repository.addHistory(history);
      await loadHistory();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteHistory(String id) async {
    state = const AsyncValue.loading();
    try {
      final repository = _ref.read(historyRepositoryProvider);
      await repository.deleteHistory(id);
      await loadHistory();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> clearHistory() async {
    state = const AsyncValue.loading();
    try {
      final repository = _ref.read(historyRepositoryProvider);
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
