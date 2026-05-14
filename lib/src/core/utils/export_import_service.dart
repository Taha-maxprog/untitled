import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import '../../domain/entities/prompt_entity.dart';

class ExportImportService {
  Future<String> _getExportDirectory() async {
    final dir = await getApplicationDocumentsDirectory();
    final exportDir = Directory('${dir.path}/PromptPocket_exports');
    if (!await exportDir.exists()) await exportDir.create(recursive: true);
    return exportDir.path;
  }

  /// Public accessor for the export directory path.
  Future<String> getExportDirectoryPath() async => _getExportDirectory();

  Future<File> exportPromptsToJson(List<PromptEntity> prompts,
      {String? filename}) async {
    final dir = await _getExportDirectory();
    final file = File('$dir/${filename ?? 'prompts_export'}.json');
    final jsonList = prompts.map((p) => {
          'id': p.id,
          'title': p.title,
          'content': p.content,
          'categoryId': p.categoryId,
          'tags': p.tags,
          'isFavorite': p.isFavorite,
          'isArchived': p.isArchived,
          'createdAt': p.createdAt.toIso8601String(),
          'updatedAt': p.updatedAt.toIso8601String(),
        }).toList();
    await file.writeAsString(JsonEncoder.withIndent('  ').convert(jsonList));
    return file;
  }

  Future<File> exportPromptsToMarkdown(List<PromptEntity> prompts,
      {String? filename}) async {
    final dir = await _getExportDirectory();
    final file = File('$dir/${filename ?? 'prompts_export'}.md');
    final buffer = StringBuffer();
    for (final p in prompts) {
      buffer.writeln('## ${p.title}\n');
      buffer.writeln('${p.content}\n');
      if (p.tags.isNotEmpty) buffer.writeln('_Tags_: ${p.tags.join(', ')}\n');
      buffer.writeln('---\n');
    }
    await file.writeAsString(buffer.toString());
    return file;
  }

  Future<File> exportPromptsToTxt(List<PromptEntity> prompts,
      {String? filename}) async {
    final dir = await _getExportDirectory();
    final file = File('$dir/${filename ?? 'prompts_export'}.txt');
    final buffer = StringBuffer();
    for (final p in prompts) {
      buffer.writeln('${p.title}\n');
      buffer.writeln('${p.content}\n');
      buffer.writeln('Tags: ${p.tags.join(', ')}\n');
      buffer.writeln('---\n');
    }
    await file.writeAsString(buffer.toString());
    return file;
  }

  Future<List<PromptEntity>> importFromJson(File file) async {
    final content = await file.readAsString();
    final decoded = jsonDecode(content) as List<dynamic>;
    return decoded.map((m) {
      return PromptEntity(
        id: m['id'] as String,
        title: m['title'] as String,
        content: m['content'] as String,
        categoryId: m['categoryId'] as String?,
        tags: (m['tags'] as List<dynamic>).map((e) => e as String).toList(),
        isFavorite: m['isFavorite'] as bool,
        isArchived: m['isArchived'] as bool,
        createdAt: DateTime.parse(m['createdAt'] as String),
        updatedAt: DateTime.parse(m['updatedAt'] as String),
      );
    }).toList();
  }
}
