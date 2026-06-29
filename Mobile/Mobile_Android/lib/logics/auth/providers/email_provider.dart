import 'package:flutter/material.dart';
import '../domain/repositories/email_repository.dart';

class EmailProvider extends ChangeNotifier {
  final EmailRepository repository;
  
  EmailProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> sendOtpEmail(String email) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.sendOtpEmail(email);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
