import '../data/mock_data.dart';
import '../models/activity_log.dart';

class LogService {
  // TODO: Supabase'e gecince activity_logs tablosuna insert yapilacak.
  Future<void> addLog({
    required String userId,
    required String action,
    required String targetTable,
    String? targetId,
    required String description,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final log = ActivityLog(
      id: 'log-${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      action: action,
      targetTable: targetTable,
      targetId: targetId,
      description: description,
      createdAt: DateTime.now(),
    );
    MockData.logs.add(log);
  }

  // TODO: Supabase'e gecince activity_logs tablosundan select yapilacak.
  Future<List<ActivityLog>> getLogs() async {
    await Future.delayed(const Duration(milliseconds: 200));
    final sorted = [...MockData.logs]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }
}