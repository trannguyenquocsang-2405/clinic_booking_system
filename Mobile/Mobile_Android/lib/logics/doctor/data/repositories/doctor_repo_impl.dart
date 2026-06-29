import '../../domain/entities/doctor.dart';
import '../../domain/repositories/doctor_repository.dart';
import '../datasources/doctor_remote_data_source.dart';

class DoctorRepoImpl implements DoctorRepository {
  final DoctorRemoteDataSource remoteDataSource;
  DoctorRepoImpl(this.remoteDataSource);

  @override
  Future<bool> applyForDoctor(Map<String, dynamic> data) async {
    return await remoteDataSource.applyForDoctor(data);
  }
  @override
  Future<bool> registerGuestDoctor(Map<String, dynamic> data) async {
    return await remoteDataSource.registerGuestDoctor(data);
  }

  @override
  Future<List<Doctor>> fetchTopRatedDoctors() async {
    final models = await remoteDataSource.fetchTopRatedDoctors();
    return models.map((m) => Doctor(
      id: m.id,
      userId: m.userId,
      specialty: m.specialty,
      hospitalId: m.hospitalId,
      experienceYears: m.experienceYears,
      rating: m.rating,
      bio: m.bio,
      consultationFee: m.consultationFee,
      isVerified: m.isVerified,
    )).toList();
  }
}
