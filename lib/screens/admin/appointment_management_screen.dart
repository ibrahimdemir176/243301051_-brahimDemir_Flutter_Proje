import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../constants/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/appointment.dart';
import '../../services/appointment_service.dart';

class AppointmentManagementScreen extends StatefulWidget {
  const AppointmentManagementScreen({super.key});

  @override
  State<AppointmentManagementScreen> createState() =>
      _AppointmentManagementScreenState();
}

class _AppointmentManagementScreenState
    extends State<AppointmentManagementScreen> {
  final AppointmentService _appointmentService = AppointmentService();
  late Future<List<Appointment>> _appointmentsFuture;

  AppointmentStatus? _filter;

  @override
  void initState() {
    super.initState();
    _loadAppointments();
  }

  void _loadAppointments() {
    _appointmentsFuture = _appointmentService.getAppointments();
  }

  Future<void> _refresh() async {
    setState(_loadAppointments);
    await _appointmentsFuture;
  }

  Future<void> _updateStatus(
    Appointment appointment,
    AppointmentStatus newStatus,
  ) async {
    if (appointment.status == newStatus) return;

    final updated = await _appointmentService.updateAppointmentStatus(
      appointment.id,
      newStatus,
    );

    if (!mounted) return;

    if (updated == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Randevu durumu güncellenemedi'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Durum güncellendi: ${newStatus.label}'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );

    _refresh();
  }

  List<Appointment> _applyFilter(List<Appointment> list) {
    if (_filter == null) return list;
    return list.where((a) => a.status == _filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tüm Randevular'),
      ),
      body: Column(
        children: [
          _buildFilterBar(),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: FutureBuilder<List<Appointment>>(
                future: _appointmentsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final all = snapshot.data ?? [];
                  final filtered = _applyFilter(all);
                  if (filtered.isEmpty) {
                    return _buildEmptyState();
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _buildAppointmentCard(filtered[i]),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBar() {
    final options = <_FilterOption>[
      _FilterOption('Tümü', null),
      _FilterOption('Onay Bekleyen', AppointmentStatus.pending),
      _FilterOption('Onaylanan', AppointmentStatus.approved),
      _FilterOption('Tamamlanan', AppointmentStatus.completed),
      _FilterOption('Reddedilen', AppointmentStatus.rejected),
      _FilterOption('İptal Edilen', AppointmentStatus.cancelled),
    ];

    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: AppColors.background,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: options.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final opt = options[i];
          final selected = _filter == opt.status;
          return ChoiceChip(
            label: Text(opt.label),
            selected: selected,
            onSelected: (_) {
              setState(() => _filter = opt.status);
            },
            selectedColor: AppColors.primary.withOpacity(0.15),
            labelStyle: TextStyle(
              color: selected ? AppColors.primary : AppColors.textSecondary,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              fontSize: 13,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: selected ? AppColors.primary : AppColors.border,
              ),
            ),
            backgroundColor: AppColors.surface,
            showCheckmark: false,
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return ListView(
      children: [
        const SizedBox(height: 100),
        Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 32),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.event_busy_outlined,
                    color: AppColors.primary,
                    size: 40,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Bu filtreye uyan randevu yok',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Farklı bir filtre deneyebilirsiniz',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAppointmentCard(Appointment a) {
    final customer = MockData.users.firstWhere(
      (u) => u.id == a.customerId,
      orElse: () => MockData.users.first,
    );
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

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.person_outline,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customer.fullName,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      customer.phone,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              _buildStatusChip(a.status),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: AppColors.border),
          const SizedBox(height: 12),
          _buildInfoRow(
            Icons.directions_car_outlined,
            '${vehicle.brand} ${vehicle.model} - ${vehicle.plate}',
          ),
          const SizedBox(height: 6),
          _buildInfoRow(Icons.inventory_2_outlined, pkg.name),
          const SizedBox(height: 6),
          _buildInfoRow(Icons.location_on_outlined, branch.name),
          const SizedBox(height: 6),
          _buildInfoRow(
            Icons.event_outlined,
            '${DateFormat('dd.MM.yyyy').format(a.appointmentDate)} - ${a.appointmentTime}',
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(
                Icons.swap_horiz,
                size: 16,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 6),
              const Text(
                'Durum:',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              _buildStatusMenu(a),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusMenu(Appointment a) {
    return PopupMenuButton<AppointmentStatus>(
      tooltip: 'Durum Değiştir',
      onSelected: (status) => _updateStatus(a, status),
      itemBuilder: (_) => AppointmentStatus.values.map((s) {
        final color = _statusColor(s);
        return PopupMenuItem<AppointmentStatus>(
          value: s,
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
              const SizedBox(width: 10),
              Text(s.label),
              if (s == a.status) ...[
                const SizedBox(width: 8),
                const Icon(Icons.check, size: 16, color: AppColors.primary),
              ],
            ],
          ),
        );
      }).toList(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Değiştir',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 4),
            Icon(Icons.arrow_drop_down, size: 18, color: AppColors.primary),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusChip(AppointmentStatus status) {
    final color = _statusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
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

class _FilterOption {
  final String label;
  final AppointmentStatus? status;
  _FilterOption(this.label, this.status);
}
