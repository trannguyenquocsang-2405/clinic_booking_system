abstract class NewsRepository {
  Future<List<dynamic>> fetchNews({int page = 1, int limit = 10});
}
