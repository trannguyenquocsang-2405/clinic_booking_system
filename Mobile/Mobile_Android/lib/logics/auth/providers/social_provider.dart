import 'package:flutter/material.dart';
import '../domain/repositories/social_repository.dart';

class SocialProvider extends ChangeNotifier {
  final SocialRepository repository;
  
  SocialProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<List<dynamic>> fetchPosts({int page = 1, int limit = 10}) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchPosts(page: page, limit: limit);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<bool> likePost(int postId) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.likePost(postId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<bool> checkLikeStatus(int postId) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.checkLikeStatus(postId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<List<dynamic>> fetchComments(int postId) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchComments(postId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<bool> commentPost(int postId, String content) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.commentPost(postId, content);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<Map<String, dynamic>?> fetchFanpageDetail(int hospitalId) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchFanpageDetail(hospitalId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<List<dynamic>> fetchPostsByFanpage(int hospitalId, {int page = 1, int limit = 10}) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchPostsByFanpage(hospitalId, page: page, limit: limit);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
