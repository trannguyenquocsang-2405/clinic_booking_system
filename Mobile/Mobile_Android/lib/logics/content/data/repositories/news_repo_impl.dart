import '../../domain/repositories/news_repository.dart';
import '../datasources/news_remote_data_source.dart';

class NewsRepoImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;
  NewsRepoImpl(this.remoteDataSource);

  @override
  Future<List<dynamic>> fetchNews({int page = 1, int limit = 10}) async {
    return await remoteDataSource.fetchNews(page: page, limit: limit);
  }
}
