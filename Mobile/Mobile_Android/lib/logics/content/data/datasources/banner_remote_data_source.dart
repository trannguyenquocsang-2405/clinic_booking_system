import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/utils/api_config.dart';

abstract class BannerRemoteDataSource {
  Future<List<dynamic>> fetchBanners();
}





class BannerRemoteDataSourceImpl implements BannerRemoteDataSource {
  final Dio dio;
  BannerRemoteDataSourceImpl(this.dio);
  Future<List<dynamic>> fetchBanners() async {
    try {
      final url = '/hospital-admin/banners/active';
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final decoded = response.data;
        if (decoded is List) return decoded;
        if (decoded is Map && decoded.containsKey('data')) {
          return decoded['data'] as List<dynamic>;
        }
      }
      return [];
    } catch (e) {
      print('🔥 Lỗi fetchBanners: $e');
      return [];
    }
  }
}


