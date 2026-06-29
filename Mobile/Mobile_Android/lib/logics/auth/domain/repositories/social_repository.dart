abstract class SocialRepository {
  Future<List<dynamic>> fetchPosts({int page = 1, int limit = 10});
  Future<bool> likePost(int postId);
  Future<bool> checkLikeStatus(int postId);
  Future<List<dynamic>> fetchComments(int postId);
  Future<bool> commentPost(int postId, String content);
  Future<Map<String, dynamic>?> fetchFanpageDetail(int hospitalId);
  Future<List<dynamic>> fetchPostsByFanpage(int hospitalId, {int page = 1, int limit = 10});
}
