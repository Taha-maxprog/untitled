import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Local SQLite database manager for Prompt Pocket.
class LocalDatabase {
  static const String _databaseName = 'prompt_pocket.db';
  static const int _databaseVersion = 1;
  late final Database _database;
  final String? customPath;

  LocalDatabase({this.customPath});

  /// Initialize the SQLite database.
  Future<void> initialize() async {
    sqfliteFfiInit();
    final databaseFactory = databaseFactoryFfi;
    final path = customPath ?? await _getDatabasePath();
    _database = await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: _databaseVersion,
        onCreate: _onCreate,
        onConfigure: _onConfigure,
      ),
    );
  }

  Future<String> _getDatabasePath() async {
    final directory = await getApplicationDocumentsDirectory();
    final dbDirectory = Directory(directory.path);
    if (!await dbDirectory.exists()) {
      await dbDirectory.create(recursive: true);
    }
    return join(directory.path, _databaseName);
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE prompts (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        category_id TEXT,
        tags TEXT,
        is_favorite INTEGER NOT NULL DEFAULT 0,
        is_archived INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY(category_id) REFERENCES categories(id) ON DELETE SET NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE categories (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        color_index INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE history (
        id TEXT PRIMARY KEY,
        prompt_id TEXT NOT NULL,
        copied_at TEXT NOT NULL,
        FOREIGN KEY(prompt_id) REFERENCES prompts(id) ON DELETE CASCADE
      )
    ''');

    await db.execute(
        'CREATE INDEX idx_prompts_category_id ON prompts(category_id)');
    await db
        .execute('CREATE INDEX idx_history_prompt_id ON history(prompt_id)');
  }

  Future<void> insertPrompt(Map<String, dynamic> promptData) async {
    await _database.insert(
      'prompts',
      promptData,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, dynamic>?> getPromptById(String id) async {
    final result = await _database.query(
      'prompts',
      where: 'id = ?',
      whereArgs: [id],
    );
    return result.isEmpty ? null : result.first;
  }

  Future<List<Map<String, dynamic>>> getAllPrompts() async {
    return await _database.query(
      'prompts',
      orderBy: 'created_at DESC',
    );
  }

  Future<List<Map<String, dynamic>>> getFavoritePrompts() async {
    return await _database.query(
      'prompts',
      where: 'is_favorite = ?',
      whereArgs: [1],
      orderBy: 'updated_at DESC',
    );
  }

  Future<void> updatePrompt(String id, Map<String, dynamic> promptData) async {
    await _database.update(
      'prompts',
      promptData,
      where: 'id = ?',
      whereArgs: [id],
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deletePrompt(String id) async {
    await _database.delete(
      'prompts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> insertCategory(Map<String, dynamic> categoryData) async {
    await _database.insert(
      'categories',
      categoryData,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, dynamic>?> getCategoryById(String id) async {
    final result = await _database.query(
      'categories',
      where: 'id = ?',
      whereArgs: [id],
    );
    return result.isEmpty ? null : result.first;
  }

  Future<List<Map<String, dynamic>>> getAllCategories() async {
    return await _database.query(
      'categories',
      orderBy: 'name COLLATE NOCASE ASC',
    );
  }

  Future<void> updateCategory(
      String id, Map<String, dynamic> categoryData) async {
    await _database.update(
      'categories',
      categoryData,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> deleteCategory(String id) async {
    await _database.delete(
      'categories',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> insertHistory(Map<String, dynamic> historyData) async {
    await _database.insert(
      'history',
      historyData,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getAllHistory() async {
    return await _database.query(
      'history',
      orderBy: 'copied_at DESC',
    );
  }

  Future<List<Map<String, dynamic>>> getHistoryForPrompt(
      String promptId) async {
    return await _database.query(
      'history',
      where: 'prompt_id = ?',
      whereArgs: [promptId],
      orderBy: 'copied_at DESC',
    );
  }

  Future<void> deleteHistory(String id) async {
    await _database.delete(
      'history',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> clearHistory() async {
    await _database.delete('history');
  }

  Future<void> close() async {
    await _database.close();
  }
}
