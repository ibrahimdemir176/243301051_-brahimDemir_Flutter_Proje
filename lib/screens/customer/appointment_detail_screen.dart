import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../constants/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/appointment.dart';
import '../../services/appointment_service.dart';

class AppointmentDetailScreen extends StatefulWidget {
  final Appointment appointment;

  const AppointmentDetailScreen({super.key, required this.appointment});

  @override
  State<AppointmentDetailScreen> createState() =>
      _AppointmentDetailScreenState();
}

class _AppointmentDetailScreenState extends State<AppointmentDetailScreen> {
  final AppointmentService _appointmentService = AppointmentService();
  late Appointment _appointment;
  bool _isCancelling = false;

  @override
  void initState() {
    super.initState();
    _appointment = widget.appointment;
  }

  Future<void> _confirmAndCancel() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Randevuyu İptal Et'),
        content: const Text(
          'Bu randevuyu iptal etmek istediğinize emin misiniz?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Vazgeç'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(
              'İptal Et',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    await _cancelAppointment();
  }

  Future<void> _cancelAppointment() async {
    setState(() => _isCancelling = true);

    final updated =
        await _appointmentService.cancelAppointment(_appointment.id);

    if (!mounted) return;

    if (updated == null) {
      setState(() => _isCancelling = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Randevu iptal edilemedi'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() {
      _appointment = updated;
      _isCancelling = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Randevu iptal edildi'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final a = _appointment;
    final vehicle = MockData.vehicles.firstWhere(
      (v) => v.id == a.vehicleId,
      orElse: () => MockData.vehicles.first,
    );
    final branch = MockData.branches.firstWhere(
      (b) => b.id == a.branchId,
      orElse: () => MockData.branches.first,
    );
    final pkg = MockData.packages.firstWhere(
      (p) => p.id == a.packageId,
      orElse: () => MockData.packages.first,
    );

    final canCancel = a.status == AppointmentStatus.pending;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Randevu Detayı'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildStatusHeader(a.status),
              const SizedBox(height: 16),
              _buildSection(
                title: 'Araç Bilgisi',
                children: [
                  _buildInfoTile(
                    Icons.directions_car_outlined,
                    'Marka / Model',
                    '${vehicle.brand} ${vehicle.model}',
                  ),
                  _buildInfoTile(
                    Icons.confirmation_number_outlined,
                    'Plaka',
                    vehicle.plate,
                  ),
                  _buildInfoTile(
                    Icons.calendar_today_outlined,
                    'Yıl',
                    '${vehicle.year}',
                    isLast: true,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildSection(
                title: 'Hizmet Bilgisi',
                children: [
                  _buildInfoTile(
                    Icons.inventory_2_outlined,
                    'Paket',
                    pkg.name,
                  ),
                  _buildInfoTile(
                    Icons.description_outlined,
                    'Açıklama',
                    pkg.description,
                  ),
                  _buildInfoTile(
                    Icons.attach_money,
                    'Fiyat',
                    '${pkg.price.toStringAsFixed(0)} TL',
                  ),
                  _buildInfoTile(
                    Icons.schedule,
                    'Tahmini Süre',
                    '${pkg.estimatedDuration} dk',
                    isLast: true,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildSection(
                title: 'Randevu Bilgisi',
                children: [
                  _buildInfoTile(
                    Icons.location_on_outlined,
                    'Şube',
                    branch.name,
                  ),
                  _buildInfoTile(
                    Icons.event_outlined,
                    'Tarih',
                    DateFormat('dd.MM.yyyy').format(a.appointmentDate),
                  ),
                  _buildInfoTile(
                    Icons.access_time,
                    'Saat',
                    a.appointmentTime,
                    isLast: true,
                  ),
                ],
              ),
              if (a.customerNote != null && a.customerNote!.isNotEmpty) ...[
                const SizedBox(height: 16),
                _buildNoteCard(
                  title: 'Müşteri Notu',
                  icon: Icons.note_outlined,
                  content: a.customerNote!,
                ),
              ],
              if (a.expertNote != null && a.expertNote!.isNotEmpty) ...[
                const SizedBox(height: 16),
                _buildNoteCard(
                  title: 'Eksper Notu',
                  icon: Icons.engineering_outlined,
                  content: a.expertNote!,
                ),
              ],
              const SizedBox(height: 24),
              if (canCancel) _buildCancelButton(),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusHeader(AppointmentStatus status) {
    final color = _statusColor(status);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              _statusIcon(status),
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Randevu Durumu',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  status.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildInfoTile(
    IconData icon,
    String label,
    String value, {
    bool isLast = false,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          const Divider(
            height: 1,
            thickness: 1,
            color: AppColors.border,
            indent: 16,
            endIndent: 16,
          ),
      ],
    );
  }

  Widget _buildNoteCard({
    required String title,
    required IconData icon,
    required String content,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textPrimary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCancelButton() {
    return OutlinedButton.icon(
      onPressed: _isCancelling ? null : _confirmAndCancel,
      icon: _isCancelling
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                color: AppColors.error,
                strokeWidth: 2.5,
              ),
            )
          : const Icon(Icons.cancel_outlined, color: AppColors.error),
      label: const Text(
        'Randevuyu İptal Et',
        style: TextStyle(
          color: AppColors.error,
          fontWeight: FontWeight.w600,
        ),
      ),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(50),
        side: const BorderSide(color: AppColors.error),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  IconData _statusIcon(AppointmentStatus status) {
    switch (status) {
      case AppointmentStatus.pending:
        return Icons.hourglass_empty;
      case AppointmentStatus.approved:
        return Icons.check_circle_outline;
      case AppointmentStatus.rejected:
        return Icons.block;
      case AppointmentStatus.cancelled:
        return Icons.cancel_outlined;
      case AppointmentStatus.completed:
        return Icons.task_alt;
    }
  }

  Color _statusColor(AppointmentStatus status) {
    switch (status) {
      case AppointmentStatus.pending:
        return AppColors.statusPending;
      case AppointmentStatus.approved:
        return AppColors.statusApproved;
      case AppointmentStatus.rejected:
        return AppColors.statusRejected;
      case AppointmentStatus.cancelled:
        return AppColors.statusCancelled;
      case AppointmentStatus.completed:
        return AppColors.statusCompleted;
    }
  }
}
