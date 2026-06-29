import '../entities/news.dart';

abstract class NewsRepository {
  Future<List<News>> fetchNews({int page = 1, int limit = 10});
}
