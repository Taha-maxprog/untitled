import '../entities/prompt_entity.dart';

/// Repository contract for prompt data access.
abstract class PromptRepository {
  Future<void> addPrompt(PromptEntity prompt);
  Future<PromptEntity?> getPromptById(String id);
  Future<List<PromptEntity>> getAllPrompts();
  Future<List<PromptEntity>> getFavoritePrompts();
  Future<void> updatePrompt(PromptEntity prompt);
  Future<void> deletePrompt(String id);
  Future<void> toggleFavorite(String id, bool isFavorite);
  Future<void> archivePrompt(String id, bool isArchived);
}
