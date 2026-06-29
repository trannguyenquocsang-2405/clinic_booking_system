abstract class ScheduleRepository {
  Future<List<dynamic>> fetchDoctorSchedules(int doctorId);
  Future<List<String>> fetchAvailableTimes(int doctorId, String date);
}
