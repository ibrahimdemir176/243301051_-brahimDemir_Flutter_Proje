import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1E88E5);
  static const Color primaryDark = Color(0xFF1565C0);
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color border = Color(0xFFE5E7EB);

  // Randevu durum renkleri
  static const Color statusPending = Color(0xFFF59E0B);    // Onay Bekliyor
  static const Color statusApproved = Color(0xFF3B82F6);   // Onaylandi
  static const Color statusRejected = Color(0xFFEF4444);   // Reddedildi
  static const Color statusCancelled = Color(0xFF9CA3AF);  // Iptal Edildi
  static const Color statusCompleted = Color(0xFF10B981);  // Tamamlandi

  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF10B981);
}