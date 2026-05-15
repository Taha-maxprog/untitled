import 'dart:io';
import 'dart:convert';

import 'package:archive/archive_io.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path/path.dart' as p;

void main() {
  runApp(const ReleasePackagerApp());
}

class ReleasePackagerApp extends StatelessWidget {
  const ReleasePackagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prompt Pocket - Release Packager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF10101A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A1A2E),
          elevation: 2,
          centerTitle: true,
        ),
        cardColor: const Color(0xFF1F1F2F),
        primaryColor: const Color(0xFF8B5CF6),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1F1F2F),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2F2F3F)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2F2F3F)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF8B5CF6)),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF8B5CF6),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const ReleasePackagerPage(),
    );
  }
}

class ReleasePackagerPage extends StatefulWidget {
  const ReleasePackagerPage({super.key});

  @override
  State<ReleasePackagerPage> createState() => _ReleasePackagerPageState();
}

class _ReleasePackagerPageState extends State<ReleasePackagerPage> {
  final _versionController = TextEditingController(text: '0.1.0');
  final _buildNumberController = TextEditingController(text: '1');
  final _titleController =
      TextEditingController(text: 'Prompt Pocket Release');
  final _notesController =
      TextEditingController(text: 'Release notes go here.');

  final _buildTargets = ['windows', 'linux', 'macos'];
  String _selectedTarget = 'windows';
  String _status = 'Ready';
  String _statusType = 'info'; // info, success, error, warning
  List<String> _files = [];
  bool _isLoading = false;
  String _buildPath = '';

  String get _rootPath => p.normalize(p.join(Directory.current.path, '..'));
  String get _releasePath => p.join(_rootPath, 'releases');

  @override
  void initState() {
    super.initState();
    _refreshFileList();
  }

  void _setStatus(String message, String type) {
    setState(() {
      _status = message;
      _statusType = type;
    });
  }

  Future<void> _refreshFileList() async {
    _buildPath = p.join(_rootPath, 'build', _selectedTarget);
    final folder = Directory(_buildPath);

    setState(() {
      _isLoading = true;
    });

    try {
      if (!await folder.exists()) {
        _setStatus(
          'لم يتم العثور على ملفات بناء لـ $_selectedTarget',
          'warning',
        );
        setState(() {
          _files = [];
          _isLoading = false;
        });
        return;
      }

      final entries = <String>[];
      await for (final entity
          in folder.list(recursive: true, followLinks: false)) {
        if (entity is File) {
          entries.add(p.relative(entity.path, from: folder.path));
        }
      }

      setState(() {
        _files = entries..sort();
        _isLoading = false;
        _setStatus('تم العثور على ${_files.length} ملف', 'success');
      });
    } catch (e) {
      _setStatus('خطأ: $e', 'error');
      setState(() {
        _files = [];
        _isLoading = false;
      });
    }
  }

  Future<void> _packageRelease() async {
    if (_versionController.text.trim().isEmpty) {
      _setStatus('الرجاء إدخال إصدار صحيح', 'error');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final folder = Directory(_buildPath);
      if (!await folder.exists()) {
        _setStatus('لم يتم العثور على ملفات البناء', 'error');
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final releasesDir = Directory(_releasePath);
      if (!await releasesDir.exists()) {
        await releasesDir.create(recursive: true);
      }

      final version = _versionController.text.trim();
      final zipName =
          'prompt_pocket_${version}_${_selectedTarget}.zip';
      final zipFile = File(p.join(releasesDir.path, zipName));

      _setStatus('جاري حزم الملفات...', 'info');

      final encoder = ZipFileEncoder();
      encoder.create(zipFile.path);

      await for (final entity
          in folder.list(recursive: true, followLinks: false)) {
        if (entity is File) {
          encoder.addFile(entity,
              p.relative(entity.path, from: folder.path));
        }
      }
      encoder.close();

      final metadata = {
        'version': version,
        'buildNumber': _buildNumberController.text.trim(),
        'target': _selectedTarget,
        'title': _titleController.text.trim(),
        'notes': _notesController.text.trim(),
        'zipFile': zipName,
        'zipSize': await zipFile.length(),
        'createdAt': DateTime.now().toIso8601String(),
        'filesCount': _files.length,
      };

      await File(p.join(releasesDir.path, '${version}_$_selectedTarget.json'))
          .writeAsString(
        const JsonEncoder.withIndent('  ').convert(metadata),
      );

      _setStatus('تم الحزم بنجاح: $zipName', 'success');
      await _refreshFileList();
    } catch (e) {
      _setStatus('خطأ في الحزم: $e', 'error');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _updateRootVersion() async {
    try {
      final pubspecFile = File(p.join(_rootPath, 'pubspec.yaml'));
      if (!await pubspecFile.exists()) {
        _setStatus('لا يمكن العثور على pubspec.yaml', 'error');
        return;
      }

      setState(() {
        _isLoading = true;
      });

      final contents = await pubspecFile.readAsString();
      final newVersion = _versionController.text.trim();
      final newBuild = _buildNumberController.text.trim();

      final updated = contents.replaceFirstMapped(
        RegExp(r'^version:\s*.+', multiLine: true),
        (match) => 'version: $newVersion+$newBuild',
      );

      await pubspecFile.writeAsString(updated);

      _setStatus('تم تحديث الإصدار إلى $newVersion+$newBuild', 'success');
    } catch (e) {
      _setStatus('خطأ في التحديث: $e', 'error');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _openReleasesFolder() async {
    try {
      final releasesDir = Directory(_releasePath);
      if (!await releasesDir.exists()) {
        await releasesDir.create(recursive: true);
      }

      if (Platform.isWindows) {
        await Process.run('explorer.exe', [releasesDir.path]);
      } else if (Platform.isMacOS) {
        await Process.run('open', [releasesDir.path]);
      } else if (Platform.isLinux) {
        await Process.run('xdg-open', [releasesDir.path]);
      }

      _setStatus('تم فتح مجلد الملفات', 'success');
    } catch (e) {
      _setStatus('خطأ في فتح المجلد: $e', 'error');
    }
  }

  Color _getStatusColor() {
    switch (_statusType) {
      case 'success':
        return const Color(0xFF10B981);
      case 'error':
        return const Color(0xFFEF4444);
      case 'warning':
        return const Color(0xFFFBBF24);
      default:
        return const Color(0xFF8B5CF6);
    }
  }

  IconData _getStatusIcon() {
    switch (_statusType) {
      case 'success':
        return Icons.check_circle;
      case 'error':
        return Icons.error;
      case 'warning':
        return Icons.warning;
      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'مدير الإصدارات - Prompt Pocket',
          style: GoogleFonts.cairo(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Center(
              child: Text(
                'المسار: $_releasePath',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Version Input Section
                Card(
                  color: const Color(0xFF1F1F2F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'معلومات الإصدار',
                          style: GoogleFonts.cairo(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _versionController,
                                decoration: InputDecoration(
                                  labelText: 'إصدار البرنامج',
                                  hintText: '0.1.0',
                                  prefixIcon: const Icon(Icons.version),
                                ),
                                enabled: !_isLoading,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _buildNumberController,
                                decoration: InputDecoration(
                                  labelText: 'رقم البناء',
                                  hintText: '1',
                                  prefixIcon: const Icon(Icons.build),
                                ),
                                enabled: !_isLoading,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                value: _selectedTarget,
                                decoration: InputDecoration(
                                  labelText: 'المنصة',
                                  prefixIcon: const Icon(Icons.computer),
                                ),
                                items: _buildTargets
                                    .map((target) => DropdownMenuItem(
                                          value: target,
                                          child: Text(target),
                                        ))
                                    .toList(),
                                onChanged: _isLoading
                                    ? null
                                    : (value) {
                                        if (value != null) {
                                          setState(() {
                                            _selectedTarget = value;
                                          });
                                          _refreshFileList();
                                        }
                                      },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _titleController,
                          decoration: InputDecoration(
                            labelText: 'عنوان الإصدار',
                            prefixIcon: const Icon(Icons.title),
                          ),
                          enabled: !_isLoading,
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _notesController,
                          decoration: InputDecoration(
                            labelText: 'ملاحظات الإصدار',
                            prefixIcon: const Icon(Icons.note),
                          ),
                          maxLines: 4,
                          enabled: !_isLoading,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Action Buttons
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _isLoading ? null : _packageRelease,
                      icon: const Icon(Icons.archive),
                      label: const Text('حزم الإصدار'),
                    ),
                    ElevatedButton.icon(
                      onPressed: _isLoading ? null : _updateRootVersion,
                      icon: const Icon(Icons.sync),
                      label: const Text('مزامنة الإصدار'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF06B6D4),
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: _isLoading ? null : _refreshFileList,
                      icon: const Icon(Icons.refresh),
                      label: const Text('تحديث الملفات'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _isLoading ? null : _openReleasesFolder,
                      icon: const Icon(Icons.folder_open),
                      label: const Text('فتح مجلد الملفات'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Status Bar
                Card(
                  color: _getStatusColor().withOpacity(0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: _getStatusColor(), width: 1),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        Icon(_getStatusIcon(), color: _getStatusColor()),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _status,
                            style: TextStyle(
                              color: _getStatusColor(),
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Files Preview
                Text(
                  'ملفات البناء (${_files.length} ملف)',
                  style: GoogleFonts.cairo(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  color: const Color(0xFF1F1F2F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SizedBox(
                    height: 300,
                    child: _files.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.folder_off,
                                  size: 48,
                                  color: Colors.grey[600],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'لم يتم العثور على ملفات بناء',
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.separated(
                            itemCount: _files.length,
                            separatorBuilder: (_, __) =>
                                const Divider(height: 1),
                            itemBuilder: (context, index) {
                              final file = _files[index];
                              final fileName =
                                  p.basename(file);
                              final isDir = !fileName.contains('.');

                              return ListTile(
                                leading: Icon(
                                  isDir
                                      ? Icons.folder
                                      : Icons.description,
                                  color: Colors.grey[400],
                                ),
                                title: Text(
                                  fileName,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                subtitle: Text(
                                  file,
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey[600],
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ],
            ),
          ),
          if (_isLoading)
            Container(
              color: Colors.black45,
              child: const Center(
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: CircularProgressIndicator(
                    color: Color(0xFF8B5CF6),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _versionController.dispose();
    _buildNumberController.dispose();
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }
}
