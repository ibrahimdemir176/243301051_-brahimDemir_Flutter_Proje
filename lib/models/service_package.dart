class ServicePackage {
  final String id;
  final String name;
  final String description;
  final double price;
  final int estimatedDuration;
  final bool isActive;

  ServicePackage({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.estimatedDuration,
    this.isActive = true,
  });

  ServicePackage copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    int? estimatedDuration,
    bool? isActive,
  }) {
    return ServicePackage(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'estimated_duration': estimatedDuration,
      'is_active': isActive,
    };
  }

  factory ServicePackage.fromMap(Map<String, dynamic> map) {
    return ServicePackage(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      price: (map['price'] as num).toDouble(),
      estimatedDuration: map['estimated_duration'] as int,
      isActive: map['is_active'] as bool? ?? true,
    );
  }
}