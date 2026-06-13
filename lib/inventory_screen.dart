import 'package:flutter/cupertino.dart';
import 'cupertino_ui.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final Set<String> _expanded = {};
  final List<Map<String, String>> _products = [
    {
      'id': '1',
      'name': 'Laptop Dell XPS 15',
      'code': 'LP001',
      'category': 'Electrónica',
      'price': '1200.00',
      'stock': '15',
      'description': 'Laptop de alto rendimiento para trabajo'
    },
    {
      'id': '2',
      'name': 'iPhone 14 Pro',
      'code': 'PH002',
      'category': 'Electrónica',
      'price': '999.00',
      'stock': '8',
      'description': 'Smartphone última generación'
    },
    {
      'id': '3',
      'name': 'Monitor Samsung 27"',
      'code': 'MN003',
      'category': 'Electrónica',
      'price': '350.00',
      'stock': '25',
      'description': 'Monitor 4K para oficina'
    },
    {
      'id': '4',
      'name': 'Teclado Mecánico RGB',
      'code': 'KB004',
      'category': 'Accesorios',
      'price': '89.00',
      'stock': '50',
      'description': 'Teclado gaming mecánico'
    },
    {
      'id': '5',
      'name': 'Mouse Inalámbrico',
      'code': 'MS005',
      'category': 'Accesorios',
      'price': '45.00',
      'stock': '75',
      'description': 'Mouse ergonómico inalámbrico'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: warehouseBackground,
      navigationBar: WarehouseNavBar(
        title: 'Inventario de Productos',
        leading: WarehouseIconButton(
          icon: CupertinoIcons.back,
          onPressed: () => Navigator.pop(context),
        ),
        trailing: WarehouseIconButton(
          icon: CupertinoIcons.add,
          onPressed: () => Navigator.pushNamed(context, '/add_product'),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.all(16),
              decoration: _cardDecoration(),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _summary('Total Productos', '${_products.length}'),
                  _summary('Valor Total', '\$${_totalValue()}'),
                  _summary('Stock Bajo', '${_lowStockCount()}'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _products.length,
                itemBuilder: (_, index) => _productCard(_products[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration({Color? borderColor}) => BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(12),
        border: borderColor == null
            ? Border.all(color: const Color(0x14000000), width: 0.5)
            : Border.all(color: borderColor.withOpacity(0.3), width: 2),
      );

  Widget _summary(String title, String value) => Column(
        children: [
          Text(value,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: warehousePurple)),
          Text(title,
              style: const TextStyle(
                  fontSize: 12, color: CupertinoColors.systemGrey)),
        ],
      );

  Widget _productCard(Map<String, String> product) {
    final low = int.parse(product['stock']!) < 20;
    final expanded = _expanded.contains(product['id']);
    final accent = low ? CupertinoColors.systemRed : warehousePurple;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: _cardDecoration(borderColor: low ? accent : null),
      child: Column(
        children: [
          CupertinoButton(
            padding: const EdgeInsets.all(12),
            onPressed: () => setState(() {
              expanded
                  ? _expanded.remove(product['id'])
                  : _expanded.add(product['id']!);
            }),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration:
                      BoxDecoration(color: accent, shape: BoxShape.circle),
                  child: const Icon(CupertinoIcons.cube_box_fill,
                      color: CupertinoColors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product['name']!,
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: accent)),
                      Text('Código: ${product['code']}',
                          style: const TextStyle(
                              color: warehouseText, fontSize: 13)),
                      Text('Categoría: ${product['category']}',
                          style: const TextStyle(
                              color: warehouseText, fontSize: 13)),
                      Text('Stock: ${product['stock']} unidades',
                          style: TextStyle(
                              color: low
                                  ? CupertinoColors.systemRed
                                  : CupertinoColors.systemGrey,
                              fontSize: 13,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                Text('\$${product['price']}',
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: warehousePurple)),
                const SizedBox(width: 5),
                Icon(
                    expanded
                        ? CupertinoIcons.chevron_up
                        : CupertinoIcons.chevron_down,
                    size: 14,
                    color: CupertinoColors.systemGrey),
              ],
            ),
          ),
          if (expanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Descripción:',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: warehousePurple)),
                  const SizedBox(height: 8),
                  Text(product['description']!),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _action(
                          'Editar',
                          CupertinoIcons.pencil,
                          () => showWarehouseMessage(context,
                              'Editando producto: ${product['name']}')),
                      _action('Eliminar', CupertinoIcons.delete,
                          () => _deleteProduct(product)),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _action(String label, IconData icon, VoidCallback onPressed) =>
      CupertinoButton(
        color: warehousePurple,
        borderRadius: BorderRadius.circular(8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        onPressed: onPressed,
        child: Row(children: [
          Icon(icon, size: 16, color: CupertinoColors.white),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: CupertinoColors.white)),
        ]),
      );

  String _totalValue() => _products
      .fold<double>(
          0,
          (sum, item) =>
              sum + double.parse(item['price']!) * int.parse(item['stock']!))
      .toStringAsFixed(2);

  int _lowStockCount() =>
      _products.where((item) => int.parse(item['stock']!) < 20).length;

  void _deleteProduct(Map<String, String> product) => showWarehouseAlert(
        context,
        title: 'Eliminar Producto',
        message: '¿Estás seguro de que deseas eliminar "${product['name']}"?',
        confirmLabel: 'Eliminar',
        destructive: true,
        onConfirm: () {
          setState(() => _products.remove(product));
          showWarehouseMessage(context, 'Producto eliminado exitosamente');
        },
      );
}
