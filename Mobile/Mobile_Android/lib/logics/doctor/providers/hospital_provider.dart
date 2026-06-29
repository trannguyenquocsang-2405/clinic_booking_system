import 'package:flutter/material.dart';
import '../domain/repositories/hospital_repository.dart';

class HospitalProvider extends ChangeNotifier {
  final HospitalRepository repository;
  
  HospitalProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<List<dynamic>> fetchHospitals({String? city}) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchHospitals(city: city);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
