import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/prompt_entity.dart';
import '../../domain/entities/category_entity.dart';
import '../../config/app_info.dart';
import 'prompt_screen.dart';
import 'category_screen.dart';
import 'history_screen.dart';
import 'settings_screen.dart';
import '../widgets/prompt_editor_dialog.dart';
import '../widgets/category_editor_dialog.dart';
import '../widgets/search_bar.dart';
import '../widgets/update_dialog.dart';
import '../../config/theme/app_colors.dart';
import '../../localization/locale_provider.dart';
import '../providers/prompt_list_provider.dart';
import '../providers/category_list_provider.dart';
import '../providers/update_provider.dart';
import '../widgets/floating_quick_note.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkForUpdates();
    });
  }

  Future<void> _checkForUpdates() async {
    final updateState = ref.read(updateNotifierProvider);
    final updateInfo = updateState.value;
    final isArabic = ref.read(isArabicProvider);

    if (updateInfo != null && updateInfo.isNewerThan(appVersion)) {
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => UpdateDialog(
            updateInfo: updateInfo,
            isArabic: isArabic,
          ),
        );
      }
    }
  }

  Future<void> _showPromptDialog() async {
    final prompt = await showDialog<PromptEntity>(
      context: context,
      builder: (context) => PromptEditorDialog(
        onSave: (_) {},
      ),
    );

    if (prompt != null) {
      await ref.read(promptListProvider.notifier).addPrompt(prompt);
    }
  }

  Future<void> _showCategoryDialog() async {
    final category = await showDialog<CategoryEntity>(
      context: context,
      builder: (context) => CategoryEditorDialog(
        onSave: (_) {},
      ),
    );

    if (category != null) {
      await ref.read(categoryListProvider.notifier).addCategory(category);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = ref.watch(isArabicProvider);

    final titles = [
      isArabic ? 'الأوامر' : 'Prompts',
      isArabic ? 'الفئات' : 'Categories',
      isArabic ? 'السجل' : 'History',
      isArabic ? 'الإعدادات' : 'Settings',
    ];

    final body = [
      PromptScreen(searchQuery: _searchQuery),
      const CategoryScreen(),
      const HistoryScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0, right: 4.0),
          child: Hero(
            tag: 'app-logo',
            child: Image.asset(
              'assets/images/logo.png',
              width: 36,
              height: 36,
            ),
          ),
        ),
        title: Text(titles[_selectedIndex]),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () async {
              await ref.read(localeProvider.notifier).toggleLanguage();
            },
            tooltip: isArabic ? 'English' : 'العربية',
          ),
          IconButton(
            icon: const Icon(Icons.sticky_note_2_outlined),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => const FloatingQuickNote(),
              );
            },
            tooltip: isArabic ? 'ملاحظة سريعة' : 'Quick Note',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
        child: Column(
          children: [
            if (_selectedIndex == 0) ...[
              PromptSearchBar(
                value: _searchQuery,
                onChanged: (value) => setState(() => _searchQuery = value),
                hintText: isArabic ? 'ابحث في الأوامر' : 'Search prompts',
              ),
              const SizedBox(height: 12),
            ],
            Expanded(child: body[_selectedIndex]),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(isArabic),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primaryPurple,
        unselectedItemColor: AppColors.textSecondary,
        backgroundColor: AppColors.bgCard,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.lightbulb_outline),
            label: isArabic ? 'الأوامر' : 'Prompts',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.category_outlined),
            label: isArabic ? 'الفئات' : 'Categories',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.history),
            label: isArabic ? 'السجل' : 'History',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: isArabic ? 'الإعدادات' : 'Settings',
          ),
        ],
        onTap: (index) => setState(() {
          _selectedIndex = index;
          if (_selectedIndex != 0) {
            _searchQuery = '';
          }
        }),
      ),
    );
  }

  Widget? _buildFloatingActionButton(bool isArabic) {
    switch (_selectedIndex) {
      case 0:
        return FloatingActionButton.extended(
          onPressed: _showPromptDialog,
          backgroundColor: AppColors.primaryPurple,
          icon: const Icon(Icons.add),
          label: Text(isArabic ? 'أضف أمر' : 'Add Prompt'),
        );
      case 1:
        return FloatingActionButton.extended(
          onPressed: _showCategoryDialog,
          backgroundColor: AppColors.primaryPurple,
          icon: const Icon(Icons.add),
          label: Text(isArabic ? 'أضف فئة' : 'Add Category'),
        );
      default:
        return null;
    }
  }
}
