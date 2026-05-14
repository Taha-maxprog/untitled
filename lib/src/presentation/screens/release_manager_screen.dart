import 'dart:io';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_typography.dart';
import '../../localization/locale_provider.dart';

class ReleaseManagerScreen extends ConsumerStatefulWidget {
  const ReleaseManagerScreen({super.key});

  @override
  ConsumerState<ReleaseManagerScreen> createState() => _ReleaseManagerScreenState();
}

class _ReleaseManagerScreenState extends ConsumerState<ReleaseManagerScreen> {
  bool _isBuilding = false;
  String _output = '';

  Future<void> _runBuild(String target) async {
    setState(() {
      _isBuilding = true;
      _output = '';
    });
    try {
      final proc = await Process.start('dart', ['tools/velopack/release_manager.dart', '--build', target, '--version', '0.1.0']);
      await for (final data in proc.stdout.transform(utf8.decoder)) {
        setState(() => _output += data);
      }
      final exit = await proc.exitCode;
      setState(() => _output += '\nExit code: $exit');
    } catch (e) {
      setState(() => _output += '\nError: $e');
    } finally {
      setState(() => _isBuilding = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = ref.watch(isArabicProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(isArabic ? 'إدارة الإصدارات' : 'Release Manager'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(isArabic ? 'بناء وتغليف التطبيق' : 'Build & package the app', style: AppTypography.headingSmall(isArabic: isArabic)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  onPressed: _isBuilding ? null : () => _runBuild('windows'),
                  child: Text(isArabic ? 'بناء Windows' : 'Build Windows'),
                ),
                ElevatedButton(
                  onPressed: _isBuilding ? null : () => _runBuild('linux'),
                  child: Text(isArabic ? 'بناء Linux' : 'Build Linux'),
                ),
                ElevatedButton(
                  onPressed: _isBuilding ? null : () => _runBuild('macos'),
                  child: Text(isArabic ? 'بناء macOS' : 'Build macOS'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.bgCard,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SingleChildScrollView(
                  child: Text(_output, style: const TextStyle(fontFamily: 'monospace')),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
