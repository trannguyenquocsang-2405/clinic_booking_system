import '../entities/category.dart';

abstract class CategoryRepository {
  Future<List<Category>> fetchCategories({String? hospitalId});
}
