import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_database.dart';
import '../../data/repositories/category_repository_impl.dart';
import '../../data/repositories/history_repository_impl.dart';
import '../../data/repositories/prompt_repository_impl.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/repositories/history_repository.dart';
import '../../domain/repositories/prompt_repository.dart';

/// Provides a initialized local SQLite database instance.
final localDatabaseProvider = FutureProvider<LocalDatabase>((ref) async {
  final database = LocalDatabase();
  await database.initialize();
  ref.onDispose(() async {
    await database.close();
  });
  return database;
});

/// Provides the prompt repository once the database is initialized.
final promptRepositoryProvider = Provider<PromptRepository>((ref) {
  final database = ref.watch(localDatabaseProvider).maybeWhen(
        data: (db) => db,
        orElse: () =>
            throw StateError('Prompt Pocket database is not ready yet.'),
      );
  return PromptRepositoryImpl(database);
});

/// Provides the category repository once the database is initialized.
final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  final database = ref.watch(localDatabaseProvider).maybeWhen(
        data: (db) => db,
        orElse: () =>
            throw StateError('Prompt Pocket database is not ready yet.'),
      );
  return CategoryRepositoryImpl(database);
});

/// Provides the history repository once the database is initialized.
final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  final database = ref.watch(localDatabaseProvider).maybeWhen(
        data: (db) => db,
        orElse: () =>
            throw StateError('Prompt Pocket database is not ready yet.'),
      );
  return HistoryRepositoryImpl(database);
});
