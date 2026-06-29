import 'package:dio/dio.dart';
import '../../../../core/utils/api_config.dart';
import '../models/doctor_model.dart';

abstract class DoctorRemoteDataSource {
  Future<bool> applyForDoctor(Map<String, dynamic> data);
  Future<bool> registerGuestDoctor(Map<String, dynamic> data);
  Future<List<DoctorModel>> fetchTopRatedDoctors();
}

class DoctorRemoteDataSourceImpl implements DoctorRemoteDataSource {
  final Dio dio;
  DoctorRemoteDataSourceImpl(this.dio);

  @override
  Future<bool> applyForDoctor(Map<String, dynamic> data) async {
    try {
      final response = await dio.post('', data: data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        return data as bool;
      } else {
        throw Exception('Failed to load');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
  @override
  Future<bool> registerGuestDoctor(Map<String, dynamic> data) async {
    try {
      final response = await dio.post('', data: data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        return data as bool;
      } else {
        throw Exception('Failed to load');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<List<DoctorModel>> fetchTopRatedDoctors() async {
    try {
      final response = await dio.get('${ApiConfig.baseUrl}/doctors/top-rated');
      if (response.statusCode == 200) {
        final data = response.data;
        List<dynamic> listData = [];
        if (data is List) {
          listData = data;
        } else if (data is Map && data.containsKey('data')) {
          listData = data['data'] as List<dynamic>;
        }
        return listData.map((e) => DoctorModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      throw Exception('Error fetchTopRatedDoctors: $e');
    }
  }
}

