import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/utils/api_config.dart';

abstract class NewsRemoteDataSource {
  Future<List<dynamic>> fetchNews({int page = 1, int limit = 10});
}





class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final Dio dio;
  NewsRemoteDataSourceImpl(this.dio);
  /// Lấy danh sách tin tức (báo) với phân trang
  Future<List<dynamic>> fetchNews({int page = 1, int limit = 10}) async {
    try {
      final url = '/news?page=$page&limit=$limit';
      
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final decoded = response.data;
        if (decoded is List) return decoded;
        // Nếu backend trả về object { data: [], total: ... }
        if (decoded is Map && decoded.containsKey('data')) {
          return decoded['data'] as List<dynamic>;
        }
        return [];
      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      print('Lỗi gọi API News: $e');
      throw e;
    }
  }
}


