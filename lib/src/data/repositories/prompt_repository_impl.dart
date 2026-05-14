import '../../data/datasources/local_database.dart';
import '../../data/models/prompt_model.dart';
import '../../domain/entities/prompt_entity.dart';
import '../../domain/repositories/prompt_repository.dart';

class PromptRepositoryImpl implements PromptRepository {
  final LocalDatabase localDatabase;

  PromptRepositoryImpl(this.localDatabase);

  @override
  Future<void> addPrompt(PromptEntity prompt) async {
    final model = PromptModel.fromEntity(prompt);
    await localDatabase.insertPrompt(model.toMap());
  }

  @override
  Future<void> archivePrompt(String id, bool isArchived) async {
    final existing = await localDatabase.getPromptById(id);
    if (existing != null) {
      final prompt = PromptModel.fromMap(existing);
      final updated = prompt.copyWith(
        isArchived: isArchived,
        updatedAt: DateTime.now(),
      );
      await localDatabase.updatePrompt(id, updated.toMap());
    }
  }

  @override
  Future<void> deletePrompt(String id) async {
    await localDatabase.deletePrompt(id);
  }

  @override
  Future<List<PromptEntity>> getAllPrompts() async {
    final rows = await localDatabase.getAllPrompts();
    return rows.map((row) => PromptModel.fromMap(row).toEntity()).toList();
  }

  @override
  Future<PromptEntity?> getPromptById(String id) async {
    final row = await localDatabase.getPromptById(id);
    if (row == null) return null;
    return PromptModel.fromMap(row).toEntity();
  }

  @override
  Future<List<PromptEntity>> getFavoritePrompts() async {
    final rows = await localDatabase.getFavoritePrompts();
    return rows.map((row) => PromptModel.fromMap(row).toEntity()).toList();
  }

  @override
  Future<void> toggleFavorite(String id, bool isFavorite) async {
    final existing = await localDatabase.getPromptById(id);
    if (existing != null) {
      final prompt = PromptModel.fromMap(existing);
      final updated = prompt.copyWith(
        isFavorite: isFavorite,
        updatedAt: DateTime.now(),
      );
      await localDatabase.updatePrompt(id, updated.toMap());
    }
  }

  @override
  Future<void> updatePrompt(PromptEntity prompt) async {
    final model = PromptModel.fromEntity(prompt);
    await localDatabase.updatePrompt(prompt.id, model.toMap());
  }
}
