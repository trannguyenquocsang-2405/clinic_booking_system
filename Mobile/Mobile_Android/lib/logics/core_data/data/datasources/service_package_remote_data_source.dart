import 'package:dio/dio.dart';
import '../../../../core/utils/api_config.dart';
import '../models/service_package_model.dart';

abstract class ServicePackageRemoteDataSource {
  Future<List<ServicePackageModel>> fetchPackages();
  Future<List<ServicePackageModel>> fetchPopularPackages();
  Future<ServicePackageModel?> fetchPackageById(String id);
}

class ServicePackageRemoteDataSourceImpl implements ServicePackageRemoteDataSource {
  final Dio dio;

  ServicePackageRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ServicePackageModel>> fetchPackages() async {
    try {
      final response = await dio.get('${ApiConfig.baseUrl}/service-packages');
      if (response.statusCode == 200) {
        final decoded = response.data;
        List<dynamic> list = [];
        if (decoded is List) list = decoded;
        else if (decoded is Map && decoded.containsKey('data')) list = decoded['data'];
        return list.map((e) => ServicePackageModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      throw Exception('Lỗi fetchPackages: $e');
    }
  }

  @override
  Future<List<ServicePackageModel>> fetchPopularPackages() async {
    try {
      final models = await fetchPackages();
      models.sort((a, b) {
        final countA = a.bookingCount ?? 0;
        final countB = b.bookingCount ?? 0;
        return countB.compareTo(countA);
      });
      return models.take(6).toList();
    } catch (e) {
      throw Exception('Lỗi fetchPopularPackages: $e');
    }
  }

  @override
  Future<ServicePackageModel?> fetchPackageById(String id) async {
    try {
      final response = await dio.get('${ApiConfig.baseUrl}/service-packages/$id');
      if (response.statusCode == 200) {
        return ServicePackageModel.fromJson(response.data);
      }
      return null;
    } catch (e) {
      throw Exception('Lỗi fetchPackageById: $e');
    }
  }
}
