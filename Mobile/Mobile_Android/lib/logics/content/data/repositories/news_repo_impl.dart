import '../../domain/entities/news.dart';
import '../../domain/repositories/news_repository.dart';
import '../datasources/news_remote_data_source.dart';

class NewsRepoImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;
  NewsRepoImpl(this.remoteDataSource);

  @override
  Future<List<News>> fetchNews({int page = 1, int limit = 10}) async {
    final newsModels = await remoteDataSource.fetchNews(page: page, limit: limit);
    return newsModels.map((model) => News(
      id: model.id,
      title: model.title,
      slug: model.slug,
      thumbnailUrl: model.thumbnailUrl,
      authorId: model.authorId,
      isPublished: model.isPublished,
      publishedAt: model.publishedAt,
      viewsCount: model.viewsCount,
      content: model.content,
      tags: model.tags,
      authorName: model.authorName,
      authorAvatar: model.authorAvatar,
    )).toList();
  }
}
