import '../../domain/entities/service_package.dart';
import '../../domain/repositories/service_package_repository.dart';
import '../datasources/service_package_remote_data_source.dart';

class ServicePackageRepoImpl implements ServicePackageRepository {
  final ServicePackageRemoteDataSource remoteDataSource;

  ServicePackageRepoImpl(this.remoteDataSource);

  @override
  Future<List<ServicePackage>> fetchPackages() async {
    final models = await remoteDataSource.fetchPackages();
    return models.map((m) => _mapToEntity(m)).toList();
  }

  @override
  Future<List<ServicePackage>> fetchPopularPackages() async {
    final models = await remoteDataSource.fetchPopularPackages();
    return models.map((m) => _mapToEntity(m)).toList();
  }

  @override
  Future<ServicePackage?> fetchPackageById(String id) async {
    final m = await remoteDataSource.fetchPackageById(id);
    if (m == null) return null;
    return _mapToEntity(m);
  }

  ServicePackage _mapToEntity(dynamic m) {
    return ServicePackage(
      id: m.id,
      name: m.name,
      description: m.description,
      price: m.price,
      hospitalId: m.hospitalId,
      imageUrl: m.imageUrl,
      bookingCount: m.bookingCount,
    );
  }
}
