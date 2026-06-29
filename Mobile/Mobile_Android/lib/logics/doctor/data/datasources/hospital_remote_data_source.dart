import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/utils/api_config.dart';

abstract class HospitalRemoteDataSource {
  Future<List<dynamic>> fetchHospitals({String? city});
}





class HospitalRemoteDataSourceImpl implements HospitalRemoteDataSource {
  final Dio dio;
  HospitalRemoteDataSourceImpl(this.dio);
  Future<List<dynamic>> fetchHospitals({String? city}) async {
    try {
      String urlStr = '/hospitals';
      if (city != null && city.isNotEmpty) {
        urlStr += '?city=${Uri.encodeComponent(city)}';
      }
      
      final response = await dio.get(urlStr);

      if (response.statusCode == 200) {
        return response.data as List<dynamic>;
      } else {
        throw Exception('Lỗi tải danh sách bệnh viện: ${response.statusCode}');
      }
    } catch (e) {
      print('🔥 HospitalService Error: $e');
      // Trả về mảng rỗng khi lỗi kết nối để UI không crash
      return [];
    }
  }
}


