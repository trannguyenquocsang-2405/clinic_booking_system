abstract class ReviewRepository {
  Future<bool> createReview({      required int userId,      required int doctorId,      required int appointmentId,      required int rating,      String? comment,    });
  Future<List<dynamic>> fetchDoctorReviews(int doctorId);
  Future<bool> updateReview({      required int reviewId,      required int rating,      String? comment,    });
}
