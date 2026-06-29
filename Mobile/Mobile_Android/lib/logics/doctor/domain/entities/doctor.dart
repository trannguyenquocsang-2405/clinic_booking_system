class Doctor {
  final String? id;
  final String? userId;
  final String? specialty;
  final String? hospitalId;
  final int? experienceYears;
  final double? rating;
  final String? bio;
  final double? consultationFee;
  final bool? isVerified;
  final Map<String, dynamic> rawMap;

  Doctor({
    this.id,
    this.userId,
    this.specialty,
    this.hospitalId,
    this.experienceYears,
    this.rating,
    this.bio,
    this.consultationFee,
    this.isVerified,
    this.rawMap = const {},
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'specialty': specialty,
      'hospital_id': hospitalId,
      'experience_years': experienceYears,
      'rating': rating,
      'bio': bio,
      'consultation_fee': consultationFee,
      'is_verified': isVerified,
    };
  }
}
