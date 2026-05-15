import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/prompt_repository_impl.dart';
import '../../domain/entities/prompt_entity.dart';
import 'database_provider.dart';

class PromptListNotifier extends StateNotifier<AsyncValue<List<PromptEntity>>> {
  PromptListNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadPrompts();
  }

  final Ref _ref;

  Future<PromptRepositoryImpl> _getRepository() async {
    final database = await _ref.read(localDatabaseProvider.future);
    return PromptRepositoryImpl(database);
  }

  Future<void> loadPrompts() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = await _getRepository();
      return repository.getAllPrompts();
    });
  }

  Future<void> addPrompt(PromptEntity prompt) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _getRepository();
      await repository.addPrompt(prompt);
      await loadPrompts();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> toggleFavorite(String id, bool isFavorite) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _getRepository();
      await repository.toggleFavorite(id, isFavorite);
      await loadPrompts();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> archivePrompt(String id, bool isArchived) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _getRepository();
      await repository.archivePrompt(id, isArchived);
      await loadPrompts();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deletePrompt(String id) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _getRepository();
      await repository.deletePrompt(id);
      await loadPrompts();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updatePrompt(PromptEntity prompt) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _getRepository();
      await repository.updatePrompt(prompt);
      await loadPrompts();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

final promptListProvider =
    StateNotifierProvider<PromptListNotifier, AsyncValue<List<PromptEntity>>>(
  (ref) => PromptListNotifier(ref),
);
