abstract class AppointmentRepository {
  Future<int> getOrCreateUserId({      required String email,      required String fullName,      required String phone,    });
  Future<Map<String, dynamic>?> createAppointment({      required int doctorId,      required int hospitalId,      required String date,      required String time,      required String symptoms,      required String patientEmail,      required String patientName,      required String patientPhone,      String? patientGender,      String? patientDob,      String? relationship,      String? patientAddress,      String? currentUserId,    });
  Future<List<dynamic>> fetchUserAppointments(int userId);
  Future<List<dynamic>> fetchDoctorAppointments({required int doctorId, String? date});
  Future<bool> updateAppointmentStatus({      required int appointmentId,      required String status,      String? reason,      String? bankName,      String? bankAccount,      String? accountName,    });
  Future<bool> requestRefund({      required int appointmentId,      required String bankName,      required String bankAccount,      required String accountName,    });
  Future<bool> rescheduleAppointment({      required int appointmentId,      required int scheduleId,      required int doctorId,      required int hospitalId,      required String appointmentDate,      required String appointmentTime,      String? doctorNameSnapshot,      String? hospitalNameSnapshot,    });
}
