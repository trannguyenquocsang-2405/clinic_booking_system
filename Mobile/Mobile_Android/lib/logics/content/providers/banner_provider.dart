import 'package:flutter/material.dart';
import '../domain/entities/banner.dart';
import '../domain/repositories/banner_repository.dart';

class BannerProvider extends ChangeNotifier {
  final BannerRepository repository;

  BannerProvider({required this.repository});

  bool _isLoading = false;
  String? _errorMessage;
  List<AppBanner> _banners = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<AppBanner> get banners => _banners;

  Future<void> fetchBanners() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _banners = await repository.fetchBanners();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
