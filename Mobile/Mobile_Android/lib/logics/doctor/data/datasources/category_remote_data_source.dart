import 'package:dio/dio.dart';
import '../../../../core/utils/api_config.dart';
import '../models/category_model.dart';

abstract class CategoryRemoteDataSource {
  Future<List<CategoryModel>> fetchCategories({String? hospitalId});
}

class CategoryRemoteDataSourceImpl implements CategoryRemoteDataSource {
  final Dio dio;
  CategoryRemoteDataSourceImpl(this.dio);

  @override
  Future<List<CategoryModel>> fetchCategories({String? hospitalId}) async {
    try {
      final url = hospitalId != null 
          ? '${ApiConfig.baseUrl}/categories?hospitalId=$hospitalId'
          : '${ApiConfig.baseUrl}/categories';
      final response = await dio.get(url);
      if (response.statusCode == 200) {
        final data = response.data;
        List<dynamic> listData = [];
        if (data is List) {
          listData = data;
        } else if (data is Map && data.containsKey('data')) {
          listData = data['data'] as List<dynamic>;
        }
        return listData.map((e) => CategoryModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      throw Exception('Lỗi gọi API Categories: $e');
    }
  }
}

