import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:prompt_pocket/src/data/datasources/local_database.dart';
import 'package:prompt_pocket/src/data/repositories/prompt_repository_impl.dart';
import 'package:prompt_pocket/src/domain/entities/prompt_entity.dart';
import 'package:uuid/uuid.dart';

void main() {
  group('LocalDatabase and PromptRepository', () {
    late Directory tempDir;
    late String dbPath;
    late LocalDatabase database;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('prompt_pocket_test_');
      dbPath = '${tempDir.path}${Platform.pathSeparator}prompt_pocket_test.db';
      database = LocalDatabase(customPath: dbPath);
      await database.initialize();
    });

    tearDown(() async {
      await database.close();
      final dbFile = File(dbPath);
      if (await dbFile.exists()) {
        await dbFile.delete();
      }
      await tempDir.delete(recursive: true);
    });

    test('persists and retrieves a prompt', () async {
      final repository = PromptRepositoryImpl(database);
      final prompt = PromptEntity(
        id: const Uuid().v4(),
        title: 'Test Prompt',
        content: 'Sample prompt body',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await repository.addPrompt(prompt);
      final retrieved = await repository.getPromptById(prompt.id);

      expect(retrieved, isNotNull);
      expect(retrieved!.title, equals(prompt.title));
      expect(retrieved.content, equals(prompt.content));
      expect(retrieved.isFavorite, isFalse);
      expect(await repository.getAllPrompts(), hasLength(1));
    });
  });
}
