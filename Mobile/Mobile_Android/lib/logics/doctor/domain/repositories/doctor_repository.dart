abstract class DoctorRepository {
  Future<List<dynamic>> fetchDoctors({      int? hospitalId,      int? categoryId,      DateTime? date,      String? timeSlot,    });
  Future<Map<String, dynamic>?> fetchDoctorProfile();
  Future<List<dynamic>> fetchTopRatedDoctors();
  Future<bool> applyForDoctor(Map<String, dynamic> data);
  Future<List<dynamic>> fetchMyApplications();
  Future<bool> registerGuestDoctor(Map<String, dynamic> data);
}
