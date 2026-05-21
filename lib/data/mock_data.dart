import '../models/user_profile.dart';
import '../models/vehicle.dart';
import '../models/service_package.dart';
import '../models/branch.dart';
import '../models/appointment.dart';
import '../models/activity_log.dart';

// TODO: Supabase'e gecince bu dosya kaldirilacak. Veriler ilgili tablolardan cekilecek.

class MockData {
  static final List<UserProfile> users = [
    UserProfile(
      id: 'user-customer-1',
      fullName: 'İbrahim Demir',
      email: 'ibrahim@test.com',
      phone: '05551112233',
      role: UserRole.customer,
      createdAt: DateTime(2025, 10, 1),
    ),
    UserProfile(
      id: 'user-admin-1',
      fullName: 'Demir ibrahim',
      email: 'demir@test.com',
      phone: '05554445566',
      role: UserRole.admin,
      createdAt: DateTime(2025, 9, 15),
    ),
  ];

  static final List<Vehicle> vehicles = [
    Vehicle(
      id: 'vehicle-1',
      userId: 'user-customer-1',
      brand: 'Volkswagen',
      model: 'Passat',
      year: 2019,
      plate: '42 ABC 123',
      fuelType: 'Dizel',
      transmission: 'Otomatik',
      mileage: 85000,
      createdAt: DateTime(2025, 10, 5),
    ),
    Vehicle(
      id: 'vehicle-2',
      userId: 'user-customer-1',
      brand: 'Renault',
      model: 'Megane',
      year: 2017,
      plate: '42 XYZ 789',
      fuelType: 'Benzin',
      transmission: 'Manuel',
      mileage: 120000,
      createdAt: DateTime(2025, 10, 10),
    ),
  ];

  static final List<ServicePackage> packages = [
    ServicePackage(
      id: 'package-standart',
      name: 'Standart Paket',
      description: 'Kaporta, boya ve motor genel kontrolu',
      price: 1500.00,
      estimatedDuration: 60,
    ),
    ServicePackage(
      id: 'package-full',
      name: 'Full Paket',
      description: 'Motor, kaporta, boya, fren, suspansiyon ve elektronik kontrol',
      price: 2500.00,
      estimatedDuration: 120,
    ),
    ServicePackage(
      id: 'package-premium',
      name: 'Premium Paket',
      description: 'Full paket + detayli rapor ve dyno testi',
      price: 4000.00,
      estimatedDuration: 180,
    ),
  ];

  static final List<Branch> branches = [
    Branch(
      id: 'branch-1',
      name: 'Konya Merkez Sube',
      address: 'Selcuklu, Konya',
      phone: '03321112233',
    ),
    Branch(
      id: 'branch-2',
      name: 'Konya Meram Sube',
      address: 'Meram, Konya',
      phone: '03324445566',
    ),
  ];

  static final List<Appointment> appointments = [
    Appointment(
      id: 'appointment-1',
      customerId: 'user-customer-1',
      vehicleId: 'vehicle-1',
      packageId: 'package-standart',
      branchId: 'branch-1',
      appointmentDate: DateTime(2026, 5, 25),
      appointmentTime: '10:00',
      status: AppointmentStatus.pending,
      customerNote: 'Motor sesi farkli geliyor',
      createdAt: DateTime(2026, 5, 18),
      updatedAt: DateTime(2026, 5, 18),
    ),
    Appointment(
      id: 'appointment-2',
      customerId: 'user-customer-1',
      vehicleId: 'vehicle-2',
      packageId: 'package-full',
      branchId: 'branch-2',
      appointmentDate: DateTime(2026, 5, 15),
      appointmentTime: '14:30',
      status: AppointmentStatus.completed,
      customerNote: null,
      expertNote: 'Genel durum iyi, fren balatasi degisecek',
      createdAt: DateTime(2026, 5, 10),
      updatedAt: DateTime(2026, 5, 15),
    ),
  ];

  static final List<ActivityLog> logs = [
    ActivityLog(
      id: 'log-1',
      userId: 'user-customer-1',
      action: 'create_appointment',
      targetTable: 'appointments',
      targetId: 'appointment-1',
      description: 'Yeni randevu olusturuldu',
      createdAt: DateTime(2026, 5, 18),
    ),
  ];
}