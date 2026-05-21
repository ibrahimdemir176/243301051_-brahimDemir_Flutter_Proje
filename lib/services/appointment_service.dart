import '../data/mock_data.dart';
import '../models/appointment.dart';

class AppointmentService {
  // TODO: Supabase'e gecince appointments tablosundan select yapilacak.
  Future<List<Appointment>> getAppointments() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final sorted = [...MockData.appointments]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }

  // TODO: Supabase'e gecince customer_id filtreli select yapilacak.
  Future<List<Appointment>> getAppointmentsByCustomer(String customerId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final filtered = MockData.appointments
        .where((a) => a.customerId == customerId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return filtered;
  }

  // TODO: Supabase'e gecince appointments tablosuna insert yapilacak.
  Future<Appointment> createAppointment(Appointment appointment) async {
    await Future.delayed(const Duration(milliseconds: 400));
    MockData.appointments.add(appointment);
    return appointment;
  }

  // TODO: Supabase'e gecince appointments tablosunda update yapilacak.
  Future<Appointment?> updateAppointmentStatus(
    String appointmentId,
    AppointmentStatus status, {
    String? expertNote,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index =
        MockData.appointments.indexWhere((a) => a.id == appointmentId);
    if (index == -1) return null;
    final updated = MockData.appointments[index].copyWith(
      status: status,
      expertNote: expertNote ?? MockData.appointments[index].expertNote,
      updatedAt: DateTime.now(),
    );
    MockData.appointments[index] = updated;
    return updated;
  }

  // TODO: Supabase'e gecince appointments tablosunda status=cancelled update yapilacak.
  Future<Appointment?> cancelAppointment(String appointmentId) async {
    return updateAppointmentStatus(
      appointmentId,
      AppointmentStatus.cancelled,
    );
  }
}