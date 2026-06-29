import 'package:flutter/material.dart';
import '../domain/repositories/schedule_repository.dart';

class ScheduleProvider extends ChangeNotifier {
  final ScheduleRepository repository;
  
  ScheduleProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<List<dynamic>> fetchDoctorSchedules(int doctorId) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchDoctorSchedules(doctorId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<List<String>> fetchAvailableTimes(int doctorId, String date) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchAvailableTimes(doctorId, date);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
