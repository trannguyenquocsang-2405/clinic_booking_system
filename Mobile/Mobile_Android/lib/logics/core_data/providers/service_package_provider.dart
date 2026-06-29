import 'package:flutter/material.dart';
import '../domain/repositories/service_package_repository.dart';

class ServicePackageProvider extends ChangeNotifier {
  final ServicePackageRepository repository;
  
  ServicePackageProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<List<dynamic>> fetchPackages() async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchPackages();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<List<dynamic>> fetchPopularPackages() async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchPopularPackages();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<Map<String, dynamic>?> fetchPackageById(int id) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchPackageById(id);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
