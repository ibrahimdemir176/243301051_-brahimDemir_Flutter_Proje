import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../constants/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/appointment.dart';
import '../../models/branch.dart';
import '../../models/service_package.dart';
import '../../models/vehicle.dart';
import '../../services/appointment_service.dart';
import '../../services/auth_service.dart';
import '../../services/vehicle_service.dart';

class AppointmentCreateScreen extends StatefulWidget {
  const AppointmentCreateScreen({super.key});

  @override
  State<AppointmentCreateScreen> createState() =>
      _AppointmentCreateScreenState();
}

class _AppointmentCreateScreenState extends State<AppointmentCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();

  final VehicleService _vehicleService = VehicleService();
  final AppointmentService _appointmentService = AppointmentService();

  List<Vehicle> _vehicles = [];
  bool _loadingVehicles = true;

  Vehicle? _selectedVehicle;
  Branch? _selectedBranch;
  ServicePackage? _selectedPackage;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadVehicles();
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _loadVehicles() async {
    final userId = AuthService.instance.getCurrentUser()?.id ?? '';
    final vehicles = await _vehicleService.getVehiclesByUser(userId);
    if (!mounted) return;
    setState(() {
      _vehicles = vehicles;
      _loadingVehicles = false;
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? const TimeOfDay(hour: 10, minute: 0),
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  String _formatTime(TimeOfDay t) {
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedVehicle == null) {
      _showError('Lütfen araç seçiniz');
      return;
    }
    if (_selectedBranch == null) {
      _showError('Lütfen şube seçiniz');
      return;
    }
    if (_selectedPackage == null) {
      _showError('Lütfen hizmet paketi seçiniz');
      return;
    }
    if (_selectedDate == null) {
      _showError('Lütfen tarih seçiniz');
      return;
    }
    if (_selectedTime == null) {
      _showError('Lütfen saat seçiniz');
      return;
    }

    setState(() => _isSaving = true);

    final userId = AuthService.instance.getCurrentUser()?.id ?? '';
    final now = DateTime.now();
    final note = _noteController.text.trim();

    final appointment = Appointment(
      id: 'appointment-${now.millisecondsSinceEpoch}',
      customerId: userId,
      vehicleId: _selectedVehicle!.id,
      packageId: _selectedPackage!.id,
      branchId: _selectedBranch!.id,
      appointmentDate: _selectedDate!,
      appointmentTime: _formatTime(_selectedTime!),
      status: AppointmentStatus.pending,
      customerNote: note.isEmpty ? null : note,
      createdAt: now,
      updatedAt: now,
    );

    await _appointmentService.createAppointment(appointment);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Randevu başarıyla oluşturuldu'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.of(context).pop(true);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yeni Randevu'),
      ),
      body: _loadingVehicles
          ? const Center(child: CircularProgressIndicator())
          : _vehicles.isEmpty
              ? _buildNoVehiclesState()
              : _buildForm(),
    );
  }

  Widget _buildNoVehiclesState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.directions_car_outlined,
                color: AppColors.primary,
                size: 40,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Önce bir araç eklemelisiniz',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Randevu oluşturmak için önce aracınızı ekleyin',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Geri Dön'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm() {
    final dateText = _selectedDate == null
        ? 'Tarih seçiniz'
        : DateFormat('dd.MM.yyyy').format(_selectedDate!);
    final timeText =
        _selectedTime == null ? 'Saat seçiniz' : _formatTime(_selectedTime!);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<Vehicle>(
                value: _selectedVehicle,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Araç',
                  prefixIcon: Icon(Icons.directions_car_outlined),
                ),
                items: _vehicles
                    .map(
                      (v) => DropdownMenuItem(
                        value: v,
                        child: Text(
                          '${v.brand} ${v.model} - ${v.plate}',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: _isSaving
                    ? null
                    : (v) => setState(() => _selectedVehicle = v),
                validator: (v) => v == null ? 'Araç seçiniz' : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<Branch>(
                value: _selectedBranch,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Şube',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                items: MockData.branches
                    .where((b) => b.isActive)
                    .map(
                      (b) => DropdownMenuItem(
                        value: b,
                        child: Text(b.name, overflow: TextOverflow.ellipsis),
                      ),
                    )
                    .toList(),
                onChanged: _isSaving
                    ? null
                    : (v) => setState(() => _selectedBranch = v),
                validator: (v) => v == null ? 'Şube seçiniz' : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<ServicePackage>(
                value: _selectedPackage,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Hizmet Paketi',
                  prefixIcon: Icon(Icons.inventory_2_outlined),
                ),
                items: MockData.packages
                    .where((p) => p.isActive)
                    .map(
                      (p) => DropdownMenuItem(
                        value: p,
                        child: Text(
                          '${p.name} - ${p.price.toStringAsFixed(0)} TL',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: _isSaving
                    ? null
                    : (v) => setState(() => _selectedPackage = v),
                validator: (v) => v == null ? 'Paket seçiniz' : null,
              ),
              if (_selectedPackage != null) ...[
                const SizedBox(height: 8),
                _buildPackageInfo(_selectedPackage!),
              ],
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _buildPickerTile(
                      icon: Icons.calendar_today_outlined,
                      label: 'Tarih',
                      value: dateText,
                      onTap: _isSaving ? null : _pickDate,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildPickerTile(
                      icon: Icons.access_time,
                      label: 'Saat',
                      value: timeText,
                      onTap: _isSaving ? null : _pickTime,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _noteController,
                enabled: !_isSaving,
                maxLines: 3,
                maxLength: 200,
                decoration: const InputDecoration(
                  labelText: 'Açıklama (opsiyonel)',
                  hintText: 'Aracınızla ilgili eklemek istediğiniz notlar',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _isSaving ? null : _handleSave,
                child: _isSaving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Text('Randevuyu Oluştur'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPackageInfo(ServicePackage pkg) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.06),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            pkg.description,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.schedule, size: 14, color: AppColors.primary),
              const SizedBox(width: 4),
              Text(
                'Tahmini süre: ${pkg.estimatedDuration} dk',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPickerTile({
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.textSecondary, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 11,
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
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
