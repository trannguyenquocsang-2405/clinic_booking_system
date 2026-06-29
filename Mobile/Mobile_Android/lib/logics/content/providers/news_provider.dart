import 'package:flutter/material.dart';
import '../domain/entities/news.dart';
import '../domain/repositories/news_repository.dart';

class NewsProvider extends ChangeNotifier {
  final NewsRepository repository;

  NewsProvider({required this.repository});

  bool _isLoading = false;
  String? _errorMessage;
  List<News> _newsList = [];
  bool _hasMore = true;
  int _currentPage = 1;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<News> get newsList => _newsList;
  bool get hasMore => _hasMore;

  Future<void> fetchNews({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _newsList.clear();
      _hasMore = true;
    }

    if (!_hasMore || _isLoading) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final newItems = await repository.fetchNews(page: _currentPage, limit: 10);
      if (newItems.isEmpty) {
        _hasMore = false;
      } else {
        _newsList.addAll(newItems);
        _currentPage++;
        if (newItems.length < 10) {
          _hasMore = false;
        }
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
