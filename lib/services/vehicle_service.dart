import '../data/mock_data.dart';
import '../models/vehicle.dart';

class VehicleService {
  // TODO: Supabase'e gecince vehicles tablosundan user_id filtreli select yapilacak.
  Future<List<Vehicle>> getVehiclesByUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final filtered =
        MockData.vehicles.where((v) => v.userId == userId).toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return filtered;
  }

  // TODO: Supabase'e gecince vehicles tablosuna insert yapilacak.
  Future<Vehicle> addVehicle(Vehicle vehicle) async {
    await Future.delayed(const Duration(milliseconds: 300));
    MockData.vehicles.add(vehicle);
    return vehicle;
  }

  // TODO: Supabase'e gecince vehicles tablosunda update yapilacak.
  Future<Vehicle?> updateVehicle(Vehicle vehicle) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = MockData.vehicles.indexWhere((v) => v.id == vehicle.id);
    if (index == -1) return null;
    MockData.vehicles[index] = vehicle;
    return vehicle;
  }

  // TODO: Supabase'e gecince vehicles tablosundan delete yapilacak.
  Future<bool> deleteVehicle(String vehicleId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final initialLength = MockData.vehicles.length;
    MockData.vehicles.removeWhere((v) => v.id == vehicleId);
    return MockData.vehicles.length < initialLength;
  }
} 