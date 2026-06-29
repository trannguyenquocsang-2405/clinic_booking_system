import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/utils/api_config.dart';

abstract class CategoryRemoteDataSource {
  Future<List<dynamic>> fetchCategories({int? hospitalId});
}





class CategoryRemoteDataSourceImpl implements CategoryRemoteDataSource {
  final Dio dio;
  CategoryRemoteDataSourceImpl(this.dio);
  Future<List<dynamic>> fetchCategories({int? hospitalId}) async {
    try {
      final urlStr = hospitalId != null 
          ? '/categories?hospitalId=$hospitalId' 
          : '/categories';
      
      final response = await dio.get(urlStr);

      if (response.statusCode == 200) {
        return response.data as List<dynamic>;
      } else {
        throw Exception('Lỗi tải danh mục: ${response.statusCode}');
      }
    } catch (e) {
      print('🔥 CategoryService Error: $e');
      return [];
    }
  }
}


