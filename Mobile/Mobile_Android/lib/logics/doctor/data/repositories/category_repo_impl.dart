import '../../domain/repositories/category_repository.dart';
import '../datasources/category_remote_data_source.dart';

class CategoryRepoImpl implements CategoryRepository {
  final CategoryRemoteDataSource remoteDataSource;
  CategoryRepoImpl(this.remoteDataSource);

  @override
  Future<List<dynamic>> fetchCategories({int? hospitalId}) async {
    return await remoteDataSource.fetchCategories(hospitalId: hospitalId);
  }
}
