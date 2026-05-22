import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/vehicle.dart';
import '../../services/auth_service.dart';
import '../../services/vehicle_service.dart';

class VehicleAddScreen extends StatefulWidget {
  const VehicleAddScreen({super.key});

  @override
  State<VehicleAddScreen> createState() => _VehicleAddScreenState();
}

class _VehicleAddScreenState extends State<VehicleAddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _brandController = TextEditingController();
  final _modelController = TextEditingController();
  final _yearController = TextEditingController();
  final _plateController = TextEditingController();
  final _mileageController = TextEditingController();

  final VehicleService _vehicleService = VehicleService();

  final List<String> _fuelTypes = ['Benzin', 'Dizel', 'LPG', 'Hibrit', 'Elektrik'];
  final List<String> _transmissions = ['Manuel', 'Otomatik', 'Yarı Otomatik'];

  String _selectedFuelType = 'Benzin';
  String _selectedTransmission = 'Manuel';
  bool _isLoading = false;

  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _plateController.dispose();
    _mileageController.dispose();
    super.dispose();
  }

  String? _required(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label boş olamaz';
    }
    return null;
  }

  String? _validateYear(String? value) {
    if (value == null || value.trim().isEmpty) return 'Yıl boş olamaz';
    final year = int.tryParse(value.trim());
    if (year == null) return 'Yıl sayısal olmalı';
    final now = DateTime.now().year;
    if (year < 1950 || year > now + 1) return 'Geçerli bir yıl giriniz';
    return null;
  }

  String? _validateMileage(String? value) {
    if (value == null || value.trim().isEmpty) return 'Km boş olamaz';
    final km = int.tryParse(value.trim());
    if (km == null) return 'Km sayısal olmalı';
    if (km < 0) return 'Km negatif olamaz';
    return null;
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final userId = AuthService.instance.getCurrentUser()?.id ?? '';
    final vehicle = Vehicle(
      id: 'vehicle-${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      brand: _brandController.text.trim(),
      model: _modelController.text.trim(),
      year: int.parse(_yearController.text.trim()),
      plate: _plateController.text.trim().toUpperCase(),
      fuelType: _selectedFuelType,
      transmission: _selectedTransmission,
      mileage: int.parse(_mileageController.text.trim()),
      createdAt: DateTime.now(),
    );

    await _vehicleService.addVehicle(vehicle);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Araç başarıyla eklendi'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Araç Ekle'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _brandController,
                  enabled: !_isLoading,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Marka',
                    hintText: 'Örnek: Volkswagen',
                    prefixIcon: Icon(Icons.directions_car_outlined),
                  ),
                  validator: (v) => _required(v, 'Marka'),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _modelController,
                  enabled: !_isLoading,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Model',
                    hintText: 'Örnek: Passat',
                    prefixIcon: Icon(Icons.label_outline),
                  ),
                  validator: (v) => _required(v, 'Model'),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _yearController,
                  enabled: !_isLoading,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Yıl',
                    hintText: 'Örnek: 2020',
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  validator: _validateYear,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _plateController,
                  enabled: !_isLoading,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'Plaka',
                    hintText: '42 ABC 123',
                    prefixIcon: Icon(Icons.confirmation_number_outlined),
                  ),
                  validator: (v) => _required(v, 'Plaka'),
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  value: _selectedFuelType,
                  decoration: const InputDecoration(
                    labelText: 'Yakıt Tipi',
                    prefixIcon: Icon(Icons.local_gas_station_outlined),
                  ),
                  items: _fuelTypes
                      .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                      .toList(),
                  onChanged: _isLoading
                      ? null
                      : (v) {
                          if (v != null) {
                            setState(() => _selectedFuelType = v);
                          }
                        },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  value: _selectedTransmission,
                  decoration: const InputDecoration(
                    labelText: 'Vites Tipi',
                    prefixIcon: Icon(Icons.settings_outlined),
                  ),
                  items: _transmissions
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: _isLoading
                      ? null
                      : (v) {
                          if (v != null) {
                            setState(() => _selectedTransmission = v);
                          }
                        },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _mileageController,
                  enabled: !_isLoading,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Kilometre',
                    hintText: 'Örnek: 85000',
                    prefixIcon: Icon(Icons.speed_outlined),
                  ),
                  validator: _validateMileage,
                ),
                const SizedBox(height: 28),
                ElevatedButton(
                  onPressed: _isLoading ? null : _handleSave,
                  child: _isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : const Text('Aracı Kaydet'),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
