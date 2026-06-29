import '../../domain/repositories/medical_record_repository.dart';
import '../datasources/medical_record_remote_data_source.dart';

class MedicalRecordRepoImpl implements MedicalRecordRepository {
  final MedicalRecordRemoteDataSource remoteDataSource;
  MedicalRecordRepoImpl(this.remoteDataSource);

  @override
  Future<List<dynamic>> fetchMyRecords() async {
    return await remoteDataSource.fetchMyRecords();
  }
  @override
  Future<Map<String, dynamic>?> fetchRecordByAppointment(int appointmentId) async {
    return await remoteDataSource.fetchRecordByAppointment(appointmentId);
  }
}
