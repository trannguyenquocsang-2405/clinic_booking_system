import 'package:flutter/material.dart';
import '../domain/repositories/payment_repository.dart';

class PaymentProvider extends ChangeNotifier {
  final PaymentRepository repository;
  
  PaymentProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<String?> createVnpayUrl({      required int appointmentId,      required double amount,      required String orderInfo,    }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.createVnpayUrl(appointmentId: appointmentId, amount: amount, orderInfo: orderInfo);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<String?> createPayosUrl({      required int appointmentId,      required double amount,      required String orderInfo,    }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.createPayosUrl(appointmentId: appointmentId, amount: amount, orderInfo: orderInfo);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<Map<String, dynamic>?> checkPaymentStatus(int appointmentId) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.checkPaymentStatus(appointmentId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
