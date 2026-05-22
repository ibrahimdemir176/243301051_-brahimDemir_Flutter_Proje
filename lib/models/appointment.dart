enum AppointmentStatus {
  pending,
  approved,
  rejected,
  cancelled,
  completed,
}

extension AppointmentStatusLabel on AppointmentStatus {
  String get label {
    switch (this) {
      case AppointmentStatus.pending:
        return 'Onay Bekliyor';
      case AppointmentStatus.approved:
        return 'Onaylandı';
      case AppointmentStatus.rejected:
        return 'Reddedildi';
      case AppointmentStatus.cancelled:
        return 'İptal Edildi';
      case AppointmentStatus.completed:
        return 'Tamamlandı';
    }
  }
}

class Appointment {
  final String id;
  final String customerId;
  final String vehicleId;
  final String packageId;
  final String branchId;
  final DateTime appointmentDate;
  final String appointmentTime;
  final AppointmentStatus status;
  final String? customerNote;
  final String? expertNote;
  final DateTime createdAt;
  final DateTime updatedAt;

  Appointment({
    required this.id,
    required this.customerId,
    required this.vehicleId,
    required this.packageId,
    required this.branchId,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.status,
    this.customerNote,
    this.expertNote,
    required this.createdAt,
    required this.updatedAt,
  });

  Appointment copyWith({
    String? id,
    String? customerId,
    String? vehicleId,
    String? packageId,
    String? branchId,
    DateTime? appointmentDate,
    String? appointmentTime,
    AppointmentStatus? status,
    String? customerNote,
    String? expertNote,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Appointment(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      vehicleId: vehicleId ?? this.vehicleId,
      packageId: packageId ?? this.packageId,
      branchId: branchId ?? this.branchId,
      appointmentDate: appointmentDate ?? this.appointmentDate,
      appointmentTime: appointmentTime ?? this.appointmentTime,
      status: status ?? this.status,
      customerNote: customerNote ?? this.customerNote,
      expertNote: expertNote ?? this.expertNote,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customer_id': customerId,
      'vehicle_id': vehicleId,
      'package_id': packageId,
      'branch_id': branchId,
      'appointment_date': appointmentDate.toIso8601String(),
      'appointment_time': appointmentTime,
      'status': status.name,
      'customer_note': customerNote,
      'expert_note': expertNote,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'] as String,
      customerId: map['customer_id'] as String,
      vehicleId: map['vehicle_id'] as String,
      packageId: map['package_id'] as String,
      branchId: map['branch_id'] as String,
      appointmentDate: DateTime.parse(map['appointment_date'] as String),
      appointmentTime: map['appointment_time'] as String,
      status: AppointmentStatus.values.firstWhere(
        (s) => s.name == map['status'],
        orElse: () => AppointmentStatus.pending,
      ),
      customerNote: map['customer_note'] as String?,
      expertNote: map['expert_note'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }
}