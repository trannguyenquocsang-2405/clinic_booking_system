import '../../domain/repositories/service_package_repository.dart';
import '../datasources/service_package_remote_data_source.dart';

class ServicePackageRepoImpl implements ServicePackageRepository {
  final ServicePackageRemoteDataSource remoteDataSource;
  ServicePackageRepoImpl(this.remoteDataSource);

  @override
  Future<List<dynamic>> fetchPackages() async {
    return await remoteDataSource.fetchPackages();
  }
  @override
  Future<List<dynamic>> fetchPopularPackages() async {
    return await remoteDataSource.fetchPopularPackages();
  }
  @override
  Future<Map<String, dynamic>?> fetchPackageById(int id) async {
    return await remoteDataSource.fetchPackageById(id);
  }
}
