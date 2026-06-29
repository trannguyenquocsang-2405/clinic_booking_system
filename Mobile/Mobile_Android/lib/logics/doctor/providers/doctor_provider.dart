import 'package:flutter/material.dart';
import '../domain/repositories/doctor_repository.dart';

class DoctorProvider extends ChangeNotifier {
  final DoctorRepository repository;
  
  DoctorProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<List<dynamic>> fetchDoctors({      int? hospitalId,      int? categoryId,      DateTime? date,      String? timeSlot,    }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchDoctors(hospitalId: hospitalId, categoryId: categoryId, date: date, timeSlot: timeSlot);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<Map<String, dynamic>?> fetchDoctorProfile() async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchDoctorProfile();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<List<dynamic>> fetchTopRatedDoctors() async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchTopRatedDoctors();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<bool> applyForDoctor(Map<String, dynamic> data) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.applyForDoctor(data);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<List<dynamic>> fetchMyApplications() async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchMyApplications();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<bool> registerGuestDoctor(Map<String, dynamic> data) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.registerGuestDoctor(data);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
