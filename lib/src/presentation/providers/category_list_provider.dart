import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/category_repository_impl.dart';
import '../../domain/entities/category_entity.dart';
import 'database_provider.dart';

class CategoryListNotifier
    extends StateNotifier<AsyncValue<List<CategoryEntity>>> {
  CategoryListNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadCategories();
  }

  final Ref _ref;

  Future<CategoryRepositoryImpl> _getRepository() async {
    final database = await _ref.read(localDatabaseProvider.future);
    return CategoryRepositoryImpl(database);
  }

  Future<void> loadCategories() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = await _getRepository();
      return repository.getAllCategories();
    });
  }

  Future<void> addCategory(CategoryEntity category) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _getRepository();
      await repository.addCategory(category);
      await loadCategories();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateCategory(CategoryEntity category) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _getRepository();
      await repository.updateCategory(category);
      await loadCategories();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteCategory(String id) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _getRepository();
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
