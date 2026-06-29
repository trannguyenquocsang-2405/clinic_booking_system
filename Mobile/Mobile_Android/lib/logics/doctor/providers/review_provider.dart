import 'package:flutter/material.dart';
import '../domain/repositories/review_repository.dart';

class ReviewProvider extends ChangeNotifier {
  final ReviewRepository repository;
  
  ReviewProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<bool> createReview({      required int userId,      required int doctorId,      required int appointmentId,      required int rating,      String? comment,    }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.createReview(userId: userId, doctorId: doctorId, appointmentId: appointmentId, rating: rating, comment: comment);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<List<dynamic>> fetchDoctorReviews(int doctorId) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchDoctorReviews(doctorId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<bool> updateReview({      required int reviewId,      required int rating,      String? comment,    }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.updateReview(reviewId: reviewId, rating: rating, comment: comment);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
