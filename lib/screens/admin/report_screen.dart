import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/appointment.dart';
import '../../models/user_profile.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totalCustomers = MockData.users
        .where((u) => u.role == UserRole.customer)
        .length;
    final totalVehicles = MockData.vehicles.length;
    final totalAppointments = MockData.appointments.length;
    final pendingAppointments = MockData.appointments
        .where((a) => a.status == AppointmentStatus.pending)
        .length;
    final completedAppointments = MockData.appointments
        .where((a) => a.status == AppointmentStatus.completed)
        .length;
    final approvedAppointments = MockData.appointments
        .where((a) => a.status == AppointmentStatus.approved)
        .length;
    final cancelledAppointments = MockData.appointments
        .where((a) => a.status == AppointmentStatus.cancelled)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Raporlar'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Genel Bakış',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.25,
                children: [
                  _buildStatCard(
                    icon: Icons.people_outline,
                    label: 'Toplam Müşteri',
                    value: totalCustomers,
                    color: AppColors.primary,
                  ),
                  _buildStatCard(
                    icon: Icons.directions_car_outlined,
                    label: 'Toplam Araç',
                    value: totalVehicles,
                    color: AppColors.statusApproved,
                  ),
                  _buildStatCard(
                    icon: Icons.event_note_outlined,
                    label: 'Toplam Randevu',
                    value: totalAppointments,
                    color: AppColors.statusCompleted,
                  ),
                  _buildStatCard(
                    icon: Icons.hourglass_empty,
                    label: 'Bekleyen Randevu',
                    value: pendingAppointments,
                    color: AppColors.statusPending,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Randevu Durumları',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              _buildStatusRow(
                label: 'Onay Bekleyen',
                value: pendingAppointments,
                color: AppColors.statusPending,
              ),
              const SizedBox(height: 10),
              _buildStatusRow(
                label: 'Onaylanan',
                value: approvedAppointments,
                color: AppColors.statusApproved,
              ),
              const SizedBox(height: 10),
              _buildStatusRow(
                label: 'Tamamlanan',
                value: completedAppointments,
                color: AppColors.statusCompleted,
              ),
              const SizedBox(height: 10),
              _buildStatusRow(
                label: 'İptal Edilen',
                value: cancelledAppointments,
                color: AppColors.statusCancelled,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required int value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$value',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusRow({
    required String label,
    required int value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$value',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
