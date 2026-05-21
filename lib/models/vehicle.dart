class Vehicle {
  final String id;
  final String userId;
  final String brand;
  final String model;
  final int year;
  final String plate;
  final String fuelType;
  final String transmission;
  final int mileage;
  final DateTime createdAt;

  Vehicle({
    required this.id,
    required this.userId,
    required this.brand,
    required this.model,
    required this.year,
    required this.plate,
    required this.fuelType,
    required this.transmission,
    required this.mileage,
    required this.createdAt,
  });

  Vehicle copyWith({
    String? id,
    String? userId,
    String? brand,
    String? model,
    int? year,
    String? plate,
    String? fuelType,
    String? transmission,
    int? mileage,
    DateTime? createdAt,
  }) {
    return Vehicle(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      plate: plate ?? this.plate,
      fuelType: fuelType ?? this.fuelType,
      transmission: transmission ?? this.transmission,
      mileage: mileage ?? this.mileage,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'brand': brand,
      'model': model,
      'year': year,
      'plate': plate,
      'fuel_type': fuelType,
      'transmission': transmission,
      'mileage': mileage,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory Vehicle.fromMap(Map<String, dynamic> map) {
    return Vehicle(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      brand: map['brand'] as String,
      model: map['model'] as String,
      year: map['year'] as int,
      plate: map['plate'] as String,
      fuelType: map['fuel_type'] as String,
      transmission: map['transmission'] as String,
      mileage: map['mileage'] as int,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}