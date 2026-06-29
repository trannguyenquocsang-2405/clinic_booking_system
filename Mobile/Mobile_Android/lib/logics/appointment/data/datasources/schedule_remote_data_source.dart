import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/utils/api_config.dart';

abstract class ScheduleRemoteDataSource {
  Future<List<dynamic>> fetchDoctorSchedules(int doctorId);
  Future<List<String>> fetchAvailableTimes(int doctorId, String date);
}





class ScheduleRemoteDataSourceImpl implements ScheduleRemoteDataSource {
  final Dio dio;
  ScheduleRemoteDataSourceImpl(this.dio);
  Future<List<dynamic>> fetchDoctorSchedules(int doctorId) async {
    try {
      final url = '/schedules/public/doctor/$doctorId';
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        return response.data as List<dynamic>;
      } else {
        print('Lỗi lấy lịch khám: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('🔥 ScheduleService Error: $e');
      return [];
    }
  }

  Future<List<String>> fetchAvailableTimes(int doctorId, String date) async {
    try {
      final url = '/appointments/available-times?doctorId=$doctorId&date=$date';
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.cast<String>();
      } else {
        print('Lỗi lấy giờ trống: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('🔥 fetchAvailableTimes Error: $e');
      return [];
    }
  }
}


