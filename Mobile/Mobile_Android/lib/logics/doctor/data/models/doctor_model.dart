import '../../domain/entities/doctor.dart';

class DoctorModel extends Doctor {
  DoctorModel({
    super.id,
    super.userId,
    super.specialty,
    super.hospitalId,
    super.experienceYears,
    super.rating,
    super.bio,
    super.consultationFee,
    super.isVerified,
    super.rawMap,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['_id'] ?? json['id'],
      userId: json['user_id'],
      specialty: json['specialty'],
      hospitalId: json['hospital_id'],
      experienceYears: json['experience_years'],
      rating: json['rating'] != null ? double.tryParse(json['rating'].toString()) : null,
      bio: json['bio'],
      consultationFee: json['consultation_fee'] != null ? double.tryParse(json['consultation_fee'].toString()) : null,
      isVerified: json['is_verified'],
      rawMap: json,
    );
  }
}
