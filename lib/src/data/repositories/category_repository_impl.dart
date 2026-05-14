import '../../data/datasources/local_database.dart';
import '../../data/models/category_model.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/repositories/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final LocalDatabase localDatabase;

  CategoryRepositoryImpl(this.localDatabase);

  @override
  Future<void> addCategory(CategoryEntity category) async {
    final model = CategoryModel.fromEntity(category);
    await localDatabase.insertCategory(model.toMap());
  }

  @override
  Future<void> deleteCategory(String id) async {
    await localDatabase.deleteCategory(id);
  }

  @override
  Future<List<CategoryEntity>> getAllCategories() async {
    final rows = await localDatabase.getAllCategories();
    return rows.map((row) => CategoryModel.fromMap(row).toEntity()).toList();
  }

  @override
  Future<CategoryEntity?> getCategoryById(String id) async {
    final row = await localDatabase.getCategoryById(id);
    if (row == null) return null;
    return CategoryModel.fromMap(row).toEntity();
  }

  @override
  Future<void> updateCategory(CategoryEntity category) async {
    final model = CategoryModel.fromEntity(category);
    await localDatabase.updateCategory(category.id, model.toMap());
  }
}
