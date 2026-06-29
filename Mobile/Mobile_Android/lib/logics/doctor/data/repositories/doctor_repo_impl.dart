import '../../domain/repositories/doctor_repository.dart';
import '../datasources/doctor_remote_data_source.dart';

class DoctorRepoImpl implements DoctorRepository {
  final DoctorRemoteDataSource remoteDataSource;
  DoctorRepoImpl(this.remoteDataSource);

  @override
  Future<List<dynamic>> fetchDoctors({      int? hospitalId,      int? categoryId,      DateTime? date,      String? timeSlot,    }) async {
    return await remoteDataSource.fetchDoctors(hospitalId: hospitalId, categoryId: categoryId, date: date, timeSlot: timeSlot);
  }
  @override
  Future<Map<String, dynamic>?> fetchDoctorProfile() async {
    return await remoteDataSource.fetchDoctorProfile();
  }
  @override
  Future<List<dynamic>> fetchTopRatedDoctors() async {
    return await remoteDataSource.fetchTopRatedDoctors();
  }
  @override
  Future<bool> applyForDoctor(Map<String, dynamic> data) async {
    return await remoteDataSource.applyForDoctor(data);
  }
  @override
  Future<List<dynamic>> fetchMyApplications() async {
    return await remoteDataSource.fetchMyApplications();
  }
  @override
  Future<bool> registerGuestDoctor(Map<String, dynamic> data) async {
    return await remoteDataSource.registerGuestDoctor(data);
  }
}
