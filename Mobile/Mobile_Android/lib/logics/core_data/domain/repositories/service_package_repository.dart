import '../entities/service_package.dart';

abstract class ServicePackageRepository {
  Future<List<ServicePackage>> fetchPackages();
  Future<List<ServicePackage>> fetchPopularPackages();
  Future<ServicePackage?> fetchPackageById(String id);
}
