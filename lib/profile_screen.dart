import 'package:flutter/cupertino.dart';
import 'cupertino_ui.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _name = TextEditingController();
  final _surname = TextEditingController();
  final _birthDate = TextEditingController();
  final _phone = TextEditingController();
  bool _showErrors = false;

  String? _error(TextEditingController controller, String message) =>
      _showErrors && controller.text.trim().isEmpty ? message : null;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: warehouseBackground,
      navigationBar: WarehouseNavBar(
        title: 'Perfil de Usuario',
        leading: WarehouseIconButton(
          icon: CupertinoIcons.back,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: warehousePurple, width: 3),
                ),
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: const BoxDecoration(
                    color: warehousePurple,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(CupertinoIcons.person_fill,
                      size: 60, color: CupertinoColors.white),
                ),
              ),
              const SizedBox(height: 30),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border:
                      Border.all(color: const Color(0x14000000), width: 0.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Información Personal',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: warehousePurple,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _field(_name, 'Nombres', CupertinoIcons.person,
                        'Por favor ingrese sus nombres'),
                    _field(_surname, 'Apellidos', CupertinoIcons.person,
                        'Por favor ingrese sus apellidos'),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: WarehouseField(
                        controller: _birthDate,
                        placeholder: 'Fecha Nacimiento',
                        icon: CupertinoIcons.calendar,
                        readOnly: true,
                        onTap: _selectDate,
                        suffix: const Padding(
                          padding: EdgeInsets.only(right: 12),
                          child: Icon(CupertinoIcons.chevron_down,
                              color: warehousePurple),
                        ),
                        errorText: _error(
                            _birthDate, 'Seleccione su fecha de nacimiento'),
                      ),
                    ),
                    WarehouseField(
                      controller: _phone,
                      placeholder: 'Ingresar Teléfono',
                      icon: CupertinoIcons.phone,
                      keyboardType: TextInputType.phone,
                      errorText:
                          _error(_phone, 'Ingrese su número de teléfono'),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: WarehouseButton(
                            label: 'Guardar Cambios',
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            onPressed: _save,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: WarehouseButton(
                            label: 'Logout',
                            color: CupertinoColors.systemRed,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            onPressed: _logout,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(TextEditingController controller, String label, IconData icon,
      String message) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: WarehouseField(
        controller: controller,
        placeholder: label,
        icon: icon,
        errorText: _error(controller, message),
      ),
    );
  }

  void _selectDate() {
    DateTime selected = DateTime.now();
    showCupertinoModalPopup<void>(
      context: context,
      builder: (context) => Container(
        height: 300,
        color: warehouseSurface,
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: CupertinoButton(
                child: const Text('Listo'),
                onPressed: () {
                  setState(() {
                    _birthDate.text =
                        '${selected.day.toString().padLeft(2, '0')}/${selected.month.toString().padLeft(2, '0')}/${selected.year}';
                  });
                  Navigator.pop(context);
                },
              ),
            ),
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: DateTime.now(),
                minimumYear: 1900,
                maximumDate: DateTime.now(),
                onDateTimeChanged: (value) => selected = value,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _save() {
    setState(() => _showErrors = true);
    if ([_name, _surname, _birthDate, _phone]
        .any((controller) => controller.text.trim().isEmpty)) {
      return;
    }
    showWarehouseMessage(context, 'Perfil actualizado exitosamente').then((_) {
      if (mounted) Navigator.pop(context);
    });
  }

  void _logout() => showWarehouseAlert(
        context,
        title: 'Cerrar Sesión',
        message: '¿Estás seguro de que deseas cerrar sesión?',
        confirmLabel: 'Cerrar Sesión',
        destructive: true,
        onConfirm: () => Navigator.pushReplacementNamed(context, '/login'),
      );

  @override
  void dispose() {
    for (final controller in [_name, _surname, _birthDate, _phone]) {
      controller.dispose();
    }
    super.dispose();
  }
}
