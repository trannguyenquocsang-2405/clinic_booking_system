import 'package:flutter/material.dart';
import '../domain/repositories/medical_record_repository.dart';

class MedicalRecordProvider extends ChangeNotifier {
  final MedicalRecordRepository repository;
  
  MedicalRecordProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<List<dynamic>> fetchMyRecords() async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchMyRecords();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<Map<String, dynamic>?> fetchRecordByAppointment(int appointmentId) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchRecordByAppointment(appointmentId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
