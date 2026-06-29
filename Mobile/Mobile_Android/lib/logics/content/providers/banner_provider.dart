import 'package:flutter/material.dart';
import '../domain/repositories/banner_repository.dart';

class BannerProvider extends ChangeNotifier {
  final BannerRepository repository;
  
  BannerProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<List<dynamic>> fetchBanners() async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchBanners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
