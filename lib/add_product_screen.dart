import 'package:flutter/cupertino.dart';
import 'cupertino_ui.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _name = TextEditingController();
  final _code = TextEditingController();
  final _category = TextEditingController();
  final _price = TextEditingController();
  final _stock = TextEditingController();
  bool _showErrors = false;

  String? _error(TextEditingController controller, String message) =>
      _showErrors && controller.text.trim().isEmpty ? message : null;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: warehouseBackground,
      navigationBar: WarehouseNavBar(
        title: 'Agregar Producto',
        leading: WarehouseIconButton(
          icon: CupertinoIcons.back,
          onPressed: () => Navigator.maybePop(context),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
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
                      'AGREGAR PRODUCTO',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: warehousePurple,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _field(_name, 'Nombre del Producto',
                        CupertinoIcons.cube_box, 'Ingrese el nombre'),
                    _field(_code, 'Código del Producto', CupertinoIcons.qrcode,
                        'Ingrese el código'),
                    _field(_category, 'Categoría', CupertinoIcons.tag,
                        'Ingrese la categoría'),
                    _field(_price, 'Precio', CupertinoIcons.money_dollar,
                        'Ingrese el precio',
                        keyboardType: TextInputType.number),
                    WarehouseField(
                      controller: _stock,
                      placeholder: 'Stock Inicial',
                      icon: CupertinoIcons.cube_box,
                      keyboardType: TextInputType.number,
                      errorText: _error(_stock, 'Ingrese el stock inicial'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: WarehouseButton(
                  label: 'Guardar Producto',
                  onPressed: _save,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label,
    IconData icon,
    String message, {
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: WarehouseField(
        controller: controller,
        placeholder: label,
        icon: icon,
        keyboardType: keyboardType,
        errorText: _error(controller, message),
      ),
    );
  }

  void _save() {
    setState(() => _showErrors = true);
    if ([_name, _code, _category, _price, _stock]
        .any((controller) => controller.text.trim().isEmpty)) {
      return;
    }
    showWarehouseMessage(context, 'Producto guardado exitosamente').then((_) {
      if (mounted) Navigator.pushReplacementNamed(context, '/inventory');
    });
  }

  @override
  void dispose() {
    for (final controller in [_name, _code, _category, _price, _stock]) {
      controller.dispose();
    }
    super.dispose();
  }
}
