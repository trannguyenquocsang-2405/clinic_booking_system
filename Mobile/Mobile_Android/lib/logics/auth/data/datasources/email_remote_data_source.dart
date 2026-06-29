import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/utils/api_config.dart';

abstract class EmailRemoteDataSource {
  Future<void> sendOtpEmail(String email);
}






class EmailRemoteDataSourceImpl implements EmailRemoteDataSource {
  final Dio dio;
  EmailRemoteDataSourceImpl(this.dio);
  Future<void> sendOtpEmail(String email) async {
    final url = '/auth/send-registration-otp';
    final response = await dio.post(
      url,
      data: {'email': email},
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Gửi OTP thất bại: ${response.data}');
    }
  }
}


