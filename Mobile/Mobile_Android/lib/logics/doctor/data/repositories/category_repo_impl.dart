import '../../domain/entities/category.dart';
import '../../domain/repositories/category_repository.dart';
import '../datasources/category_remote_data_source.dart';

class CategoryRepoImpl implements CategoryRepository {
  final CategoryRemoteDataSource remoteDataSource;
  CategoryRepoImpl(this.remoteDataSource);

  @override
  Future<List<Category>> fetchCategories({String? hospitalId}) async {
    final models = await remoteDataSource.fetchCategories(hospitalId: hospitalId);
    return models.map((model) => Category(
      id: model.id,
      name: model.name,
      description: model.description,
      imageUrl: model.imageUrl,
    )).toList();
  }
}
