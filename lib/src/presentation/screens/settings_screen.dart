import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../config/app_info.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/app_typography.dart';
import '../../core/utils/export_import_service.dart';
import '../../data/repositories/prompt_repository_impl.dart';
import '../../localization/locale_provider.dart';
import '../providers/database_provider.dart';
import '../providers/update_provider.dart';
import '../../domain/entities/prompt_entity.dart';


Future<void> openUrl(String url) async {
  if (await canLaunchUrl(Uri.parse(url))) {
    await launchUrl(Uri.parse(url));
  }
}

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isArabic = ref.watch(isArabicProvider);
    final locale = ref.watch(localeProvider);
    final updateState = ref.watch(updateNotifierProvider);
    final updateInfo = updateState.value;
    final updateAvailable = updateInfo != null && updateInfo.isNewerThan(appVersion);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
      child: ListView(
        children: [
          Text(
            isArabic ? 'الإعدادات' : 'Settings',
            style: AppTypography.headingLarge(isArabic: isArabic),
          ),
          const SizedBox(height: 24),
          Card(
            color: AppColors.bgCard,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: ListTile(
              leading:
                  const Icon(Icons.language, color: AppColors.primaryPurple),
              title: Text(isArabic ? 'اللغة' : 'Language',
                  style: AppTypography.headingSmall(isArabic: isArabic)),
              subtitle: Text(locale.languageCode.toUpperCase(),
                  style: AppTypography.bodySmall(
                      isArabic: isArabic, color: AppColors.textTertiary)),
              trailing: Switch(
                value: locale.languageCode == 'ar',
                onChanged: (_) =>
                    ref.read(localeProvider.notifier).toggleLanguage(),
                activeColor: AppColors.primaryPurple,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: AppColors.bgCard,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: ListTile(
              leading: const Icon(Icons.upload_file,
                  color: AppColors.primaryPurple),
              title: Text(isArabic ? 'تصدير الأوامر' : 'Export Prompts',
                  style: AppTypography.headingSmall(isArabic: isArabic)),
              subtitle: Text(isArabic
                  ? 'حفظ ملف JSON/MD/TXT في مجلد التصدير'
                  : 'Save JSON/MD/TXT file to exports folder'),
              trailing: PopupMenuButton<String>(
                onSelected: (value) async {
                  final db = await ref.read(localDatabaseProvider.future);
                  final repo = PromptRepositoryImpl(db);
                  final prompts = await repo.getAllPrompts();
                  final service = ExportImportService();
                  File exported;
                  if (value == 'json') {
                    exported = await service.exportPromptsToJson(prompts);
                  } else if (value == 'md') {
                    exported = await service.exportPromptsToMarkdown(prompts);
                  } else {
                    exported = await service.exportPromptsToTxt(prompts);
                  }
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(isArabic
                        ? 'تم التصدير إلى: ${p.basename(exported.path)}'
                        : 'Exported: ${p.basename(exported.path)}'),
                  ));
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'json', child: Text('JSON')),
                  const PopupMenuItem(value: 'md', child: Text('Markdown')),
                  const PopupMenuItem(value: 'txt', child: Text('TXT')),
                ],
                child: const Icon(Icons.more_vert),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: AppColors.bgCard,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: ListTile(
              leading:
                  const Icon(Icons.download, color: AppColors.primaryPurple),
              title: Text(isArabic ? 'استيراد الأوامر' : 'Import Prompts',
                  style: AppTypography.headingSmall(isArabic: isArabic)),
              subtitle: Text(isArabic
                  ? 'اختر ملف JSON من مجلد التصدير لاستيراد الأوامر'
                  : 'Pick a JSON from exports folder to import prompts'),
              trailing: IconButton(
                icon: const Icon(Icons.folder_open),
                onPressed: () async {
                  final service = ExportImportService();
                  final dir = await service.getExportDirectoryPath();
                  final exportDir = Directory(dir);
                  if (!await exportDir.exists()) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(isArabic
                            ? 'مجلد التصدير فارغ' : 'No export folder found')));
                    return;
                  }
                  final files = exportDir
                      .listSync()
                      .whereType<File>()
                      .where((f) => f.path.endsWith('.json'))
                      .toList();
                  if (files.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(isArabic
                            ? 'لا توجد ملفات JSON في المجلد' : 'No JSON files found')));
                    return;
                  }
                  final chosen = await showDialog<File?>(
                    context: context,
                    builder: (ctx) => SimpleDialog(
                      title: Text(isArabic ? 'اختر ملف' : 'Choose file'),
                      children: files
                          .map((f) => SimpleDialogOption(
                                child: Text(p.basename(f.path)),
                                onPressed: () => Navigator.of(ctx).pop(f),
                              ))
                          .toList(),
                    ),
                  );
                  if (chosen != null) {
                    final imported = await service.importFromJson(chosen);
                    final db = await ref.read(localDatabaseProvider.future);
                    final repo = PromptRepositoryImpl(db);
                    for (final pEntity in imported) {
                      await repo.addPrompt(pEntity);
                    }
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(isArabic
                        ? 'تم الاستيراد بنجاح' : 'Import completed')));
                  }
                },
              ),
            ),
          ),
          Card(
            color: AppColors.bgCard,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: ListTile(
              leading:
                  const Icon(Icons.system_update, color: AppColors.primaryPurple),
              title: Text(isArabic ? 'التحديثات' : 'Updates',
                  style: AppTypography.headingSmall(isArabic: isArabic)),
              subtitle: Text(
                updateState.isLoading
                    ? (isArabic ? 'جارٍ البحث عن التحديثات...' : 'Checking for updates...')
                    : updateAvailable
                        ? (isArabic ? 'تحديث متاح' : 'Update available')
                        : (isArabic ? 'أحدث إصدار مثبت' : 'Up to date'),
                style: AppTypography.bodySmall(
                    isArabic: isArabic, color: AppColors.textTertiary),
              ),
              trailing: updateAvailable
                  ? TextButton(
                      onPressed: () => openUrl(githubLatestReleasePageUrl),
                      child: Text(isArabic ? 'فتح' : 'Open'),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: AppColors.bgCard,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: ListTile(
              leading: const Icon(Icons.info_outline,
                  color: AppColors.primaryPurple),
              title: Text(isArabic ? 'حول التطبيق' : 'About',
                  style: AppTypography.headingSmall(isArabic: isArabic)),
              subtitle: Text(
                isArabic
                    ? 'جيب الأوامر: مدير الأوامر الذكي للمبتدئين والمحترفين.'
                    : 'Prompt Pocket: Smart prompt manager for productivity.',
                style: AppTypography.bodySmall(
                    isArabic: isArabic, color: AppColors.textTertiary),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: AppColors.bgCard,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: ListTile(
              leading: const Icon(Icons.build, color: AppColors.primaryPurple),
              title: Text(isArabic ? 'أدوات الإصدار' : 'Release Tools',
                  style: AppTypography.headingSmall(isArabic: isArabic)),
              subtitle: Text(isArabic ? 'مدير الإصدار (Velopack scaffold)' : 'Release Manager (Velopack scaffold)',
                  style: AppTypography.bodySmall(isArabic: isArabic, color: AppColors.textTertiary)),
              trailing: IconButton(
                icon: const Icon(Icons.open_in_new),
                onPressed: () {
                  GoRouter.of(context).push('/release');
                },
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.info,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            icon: const Icon(Icons.star),
            label: Text(isArabic ? 'تقييم التطبيق' : 'Rate App'),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
