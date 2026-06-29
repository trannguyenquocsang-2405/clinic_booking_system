import 'package:flutter/material.dart';
import '../domain/repositories/category_repository.dart';

class CategoryProvider extends ChangeNotifier {
  final CategoryRepository repository;
  
  CategoryProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<List<dynamic>> fetchCategories({int? hospitalId}) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchCategories(hospitalId: hospitalId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
