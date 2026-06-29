abstract class ServicePackageRepository {
  Future<List<dynamic>> fetchPackages();
  Future<List<dynamic>> fetchPopularPackages();
  Future<Map<String, dynamic>?> fetchPackageById(int id);
}
