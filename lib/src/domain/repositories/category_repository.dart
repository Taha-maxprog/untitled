import '../entities/category_entity.dart';

/// Repository contract for category data access.
abstract class CategoryRepository {
  Future<void> addCategory(CategoryEntity category);
  Future<CategoryEntity?> getCategoryById(String id);
  Future<List<CategoryEntity>> getAllCategories();
  Future<void> updateCategory(CategoryEntity category);
  Future<void> deleteCategory(String id);
}
