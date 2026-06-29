import '../../domain/repositories/schedule_repository.dart';
import '../datasources/schedule_remote_data_source.dart';

class ScheduleRepoImpl implements ScheduleRepository {
  final ScheduleRemoteDataSource remoteDataSource;
  ScheduleRepoImpl(this.remoteDataSource);

  @override
  Future<List<dynamic>> fetchDoctorSchedules(int doctorId) async {
    return await remoteDataSource.fetchDoctorSchedules(doctorId);
  }
  @override
  Future<List<String>> fetchAvailableTimes(int doctorId, String date) async {
    return await remoteDataSource.fetchAvailableTimes(doctorId, date);
  }
}
