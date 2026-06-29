import '../../domain/repositories/social_repository.dart';
import '../datasources/social_remote_data_source.dart';

class SocialRepoImpl implements SocialRepository {
  final SocialRemoteDataSource remoteDataSource;
  SocialRepoImpl(this.remoteDataSource);

  @override
  Future<List<dynamic>> fetchPosts({int page = 1, int limit = 10}) async {
    return await remoteDataSource.fetchPosts(page: page, limit: limit);
  }
  @override
  Future<bool> likePost(int postId) async {
    return await remoteDataSource.likePost(postId);
  }
  @override
  Future<bool> checkLikeStatus(int postId) async {
    return await remoteDataSource.checkLikeStatus(postId);
  }
  @override
  Future<List<dynamic>> fetchComments(int postId) async {
    return await remoteDataSource.fetchComments(postId);
  }
  @override
  Future<bool> commentPost(int postId, String content) async {
    return await remoteDataSource.commentPost(postId, content);
  }
  @override
  Future<Map<String, dynamic>?> fetchFanpageDetail(int hospitalId) async {
    return await remoteDataSource.fetchFanpageDetail(hospitalId);
  }
  @override
  Future<List<dynamic>> fetchPostsByFanpage(int hospitalId, {int page = 1, int limit = 10}) async {
    return await remoteDataSource.fetchPostsByFanpage(hospitalId, page: page, limit: limit);
  }
}
