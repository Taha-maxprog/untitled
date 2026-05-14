import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/category_entity.dart';
import 'database_provider.dart';

class CategoryListNotifier
    extends StateNotifier<AsyncValue<List<CategoryEntity>>> {
  CategoryListNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadCategories();
  }

  final Ref _ref;

  Future<void> loadCategories() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = _ref.read(categoryRepositoryProvider);
      return repository.getAllCategories();
    });
  }

  Future<void> addCategory(CategoryEntity category) async {
    state = const AsyncValue.loading();
    try {
      final repository = _ref.read(categoryRepositoryProvider);
      await repository.addCategory(category);
      await loadCategories();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateCategory(CategoryEntity category) async {
    state = const AsyncValue.loading();
    try {
      final repository = _ref.read(categoryRepositoryProvider);
      await repository.updateCategory(category);
      await loadCategories();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteCategory(String id) async {
    state = const AsyncValue.loading();
    try {
      final repository = _ref.read(categoryRepositoryProvider);
      await repository.deleteCategory(id);
      await loadCategories();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

final categoryListProvider = StateNotifierProvider<CategoryListNotifier,
    AsyncValue<List<CategoryEntity>>>(
  (ref) => CategoryListNotifier(ref),
);
