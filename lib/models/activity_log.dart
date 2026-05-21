class ActivityLog {
  final String id;
  final String userId;
  final String action;
  final String targetTable;
  final String? targetId;
  final String description;
  final DateTime createdAt;

  ActivityLog({
    required this.id,
    required this.userId,
    required this.action,
    required this.targetTable,
    this.targetId,
    required this.description,
    required this.createdAt,
  });

  ActivityLog copyWith({
    String? id,
    String? userId,
    String? action,
    String? targetTable,
    String? targetId,
    String? description,
    DateTime? createdAt,
  }) {
    return ActivityLog(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      action: action ?? this.action,
      targetTable: targetTable ?? this.targetTable,
      targetId: targetId ?? this.targetId,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'action': action,
      'target_table': targetTable,
      'target_id': targetId,
      'description': description,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory ActivityLog.fromMap(Map<String, dynamic> map) {
    return ActivityLog(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      action: map['action'] as String,
      targetTable: map['target_table'] as String,
      targetId: map['target_id'] as String?,
      description: map['description'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}