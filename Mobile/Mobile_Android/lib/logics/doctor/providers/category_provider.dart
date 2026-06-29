import 'package:flutter/material.dart';
import '../domain/entities/category.dart';
import '../domain/repositories/category_repository.dart';

class CategoryProvider extends ChangeNotifier {
  final CategoryRepository repository;

  CategoryProvider({required this.repository});

  bool _isLoading = false;
  String? _errorMessage;
  List<Category> _categories = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Category> get categories => _categories;

  Future<void> fetchCategories({String? hospitalId}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _categories = await repository.fetchCategories(hospitalId: hospitalId);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
