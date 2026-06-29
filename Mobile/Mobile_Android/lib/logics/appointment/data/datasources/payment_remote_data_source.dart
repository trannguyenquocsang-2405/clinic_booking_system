import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/utils/api_config.dart';

abstract class PaymentRemoteDataSource {
  Future<String?> createVnpayUrl({      required int appointmentId,      required double amount,      required String orderInfo,    });
  Future<String?> createPayosUrl({      required int appointmentId,      required double amount,      required String orderInfo,    });
  Future<Map<String, dynamic>?> checkPaymentStatus(int appointmentId);
}






class PaymentRemoteDataSourceImpl implements PaymentRemoteDataSource {
  final Dio dio;
  PaymentRemoteDataSourceImpl(this.dio);
  

  Future<String?> createVnpayUrl({
    required int appointmentId,
    required double amount,
    required String orderInfo,
  }) async {
    try {
      final payload = {
        'appointment_id': appointmentId,
        'amount': amount,
        'orderInfo': orderInfo,
      };

      print('🚀 Gọi API tạo URL VNPAY: $payload');

      final response = await dio.post(
        '/payments/vnpay/create-url',
        data: payload,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        return data['url'] as String?;
      } else {
        print('🔥 Lỗi từ backend VNPAY: ${response.data}');
        return null;
      }
    } catch (e) {
      print('🔥 PaymentService Error (VNPAY): $e');
      return null;
    }
  }

  Future<String?> createPayosUrl({
    required int appointmentId,
    required double amount,
    required String orderInfo,
  }) async {
    try {
      final payload = {
        'appointment_id': appointmentId,
        'amount': amount,
        'orderInfo': orderInfo,
      };

      print('🚀 Gọi API tạo URL PayOS: $payload');

      final response = await dio.post(
        '/payments/payos/create-url',
        data: payload,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        return data['url'] as String?;
      } else {
        print('🔥 Lỗi từ backend PayOS: ${response.data}');
        return null;
      }
    } catch (e) {
      print('🔥 PaymentService Error (PayOS): $e');
      return null;
    }
  }

  /// Lấy thông tin thanh toán của lịch hẹn
  Future<Map<String, dynamic>?> checkPaymentStatus(int appointmentId) async {
    try {
      final response = await dio.get(
        '/payments/appointment/$appointmentId',
      );

      if (response.statusCode == 200) {
        return response.data as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print('🔥 Check Payment Error: $e');
      return null;
    }
  }
}


