import '../../domain/repositories/appointment_repository.dart';
import '../datasources/appointment_remote_data_source.dart';

class AppointmentRepoImpl implements AppointmentRepository {
  final AppointmentRemoteDataSource remoteDataSource;
  AppointmentRepoImpl(this.remoteDataSource);

  @override
  Future<int> getOrCreateUserId({      required String email,      required String fullName,      required String phone,    }) async {
    return await remoteDataSource.getOrCreateUserId(email: email, fullName: fullName, phone: phone);
  }
  @override
  Future<Map<String, dynamic>?> createAppointment({      required int doctorId,      required int hospitalId,      required String date,      required String time,      required String symptoms,      required String patientEmail,      required String patientName,      required String patientPhone,      String? patientGender,      String? patientDob,      String? relationship,      String? patientAddress,      String? currentUserId,    }) async {
    return await remoteDataSource.createAppointment(doctorId: doctorId, hospitalId: hospitalId, date: date, time: time, symptoms: symptoms, patientEmail: patientEmail, patientName: patientName, patientPhone: patientPhone, patientGender: patientGender, patientDob: patientDob, relationship: relationship, patientAddress: patientAddress, currentUserId: currentUserId);
  }
  @override
  Future<List<dynamic>> fetchUserAppointments(int userId) async {
    return await remoteDataSource.fetchUserAppointments(userId);
  }
  @override
  Future<List<dynamic>> fetchDoctorAppointments({required int doctorId, String? date}) async {
    return await remoteDataSource.fetchDoctorAppointments(doctorId: doctorId, date: date);
  }
  @override
  Future<bool> updateAppointmentStatus({      required int appointmentId,      required String status,      String? reason,      String? bankName,      String? bankAccount,      String? accountName,    }) async {
    return await remoteDataSource.updateAppointmentStatus(appointmentId: appointmentId, status: status, reason: reason, bankName: bankName, bankAccount: bankAccount, accountName: accountName);
  }
  @override
  Future<bool> requestRefund({      required int appointmentId,      required String bankName,      required String bankAccount,      required String accountName,    }) async {
    return await remoteDataSource.requestRefund(appointmentId: appointmentId, bankName: bankName, bankAccount: bankAccount, accountName: accountName);
  }
  @override
  Future<bool> rescheduleAppointment({      required int appointmentId,      required int scheduleId,      required int doctorId,      required int hospitalId,      required String appointmentDate,      required String appointmentTime,      String? doctorNameSnapshot,      String? hospitalNameSnapshot,    }) async {
    return await remoteDataSource.rescheduleAppointment(appointmentId: appointmentId, scheduleId: scheduleId, doctorId: doctorId, hospitalId: hospitalId, appointmentDate: appointmentDate, appointmentTime: appointmentTime, doctorNameSnapshot: doctorNameSnapshot, hospitalNameSnapshot: hospitalNameSnapshot);
  }
}
