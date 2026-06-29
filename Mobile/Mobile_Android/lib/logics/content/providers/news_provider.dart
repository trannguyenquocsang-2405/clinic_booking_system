import 'package:flutter/material.dart';
import '../domain/repositories/news_repository.dart';

class NewsProvider extends ChangeNotifier {
  final NewsRepository repository;
  
  NewsProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<List<dynamic>> fetchNews({int page = 1, int limit = 10}) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchNews(page: page, limit: limit);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
