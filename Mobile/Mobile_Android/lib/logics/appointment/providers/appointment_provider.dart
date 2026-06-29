import 'package:flutter/material.dart';
import '../domain/repositories/appointment_repository.dart';

class AppointmentProvider extends ChangeNotifier {
  final AppointmentRepository repository;
  
  AppointmentProvider({required this.repository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<int> getOrCreateUserId({      required String email,      required String fullName,      required String phone,    }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.getOrCreateUserId(email: email, fullName: fullName, phone: phone);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<Map<String, dynamic>?> createAppointment({      required int doctorId,      required int hospitalId,      required String date,      required String time,      required String symptoms,      required String patientEmail,      required String patientName,      required String patientPhone,      String? patientGender,      String? patientDob,      String? relationship,      String? patientAddress,      String? currentUserId,    }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.createAppointment(doctorId: doctorId, hospitalId: hospitalId, date: date, time: time, symptoms: symptoms, patientEmail: patientEmail, patientName: patientName, patientPhone: patientPhone, patientGender: patientGender, patientDob: patientDob, relationship: relationship, patientAddress: patientAddress, currentUserId: currentUserId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<List<dynamic>> fetchUserAppointments(int userId) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchUserAppointments(userId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<List<dynamic>> fetchDoctorAppointments({required int doctorId, String? date}) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.fetchDoctorAppointments(doctorId: doctorId, date: date);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<bool> updateAppointmentStatus({      required int appointmentId,      required String status,      String? reason,      String? bankName,      String? bankAccount,      String? accountName,    }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.updateAppointmentStatus(appointmentId: appointmentId, status: status, reason: reason, bankName: bankName, bankAccount: bankAccount, accountName: accountName);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<bool> requestRefund({      required int appointmentId,      required String bankName,      required String bankAccount,      required String accountName,    }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.requestRefund(appointmentId: appointmentId, bankName: bankName, bankAccount: bankAccount, accountName: accountName);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<bool> rescheduleAppointment({      required int appointmentId,      required int scheduleId,      required int doctorId,      required int hospitalId,      required String appointmentDate,      required String appointmentTime,      String? doctorNameSnapshot,      String? hospitalNameSnapshot,    }) async {
    _isLoading = true;
    notifyListeners();
    try {
      return await repository.rescheduleAppointment(appointmentId: appointmentId, scheduleId: scheduleId, doctorId: doctorId, hospitalId: hospitalId, appointmentDate: appointmentDate, appointmentTime: appointmentTime, doctorNameSnapshot: doctorNameSnapshot, hospitalNameSnapshot: hospitalNameSnapshot);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
