abstract class MedicalRecordRepository {
  Future<List<dynamic>> fetchMyRecords();
  Future<Map<String, dynamic>?> fetchRecordByAppointment(int appointmentId);
}
