import 'package:flutter/material.dart';
import '../domain/entities/service_package.dart';
import '../domain/repositories/service_package_repository.dart';

class ServicePackageProvider extends ChangeNotifier {
  final ServicePackageRepository repository;

  ServicePackageProvider({required this.repository});

  bool _isLoading = false;
  String? _errorMessage;
  List<ServicePackage> _packages = [];
  List<ServicePackage> _popularPackages = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<ServicePackage> get packages => _packages;
  List<ServicePackage> get popularPackages => _popularPackages;

  Future<void> fetchPackages() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _packages = await repository.fetchPackages();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchPopularPackages() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _popularPackages = await repository.fetchPopularPackages();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
