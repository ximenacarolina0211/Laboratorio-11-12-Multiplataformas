import 'package:flutter/cupertino.dart';
import 'add_product_screen.dart';
import 'cupertino_ui.dart';

class MainWarehouseScreen extends StatefulWidget {
  const MainWarehouseScreen({super.key});

  @override
  State<MainWarehouseScreen> createState() => _MainWarehouseScreenState();
}

class _MainWarehouseScreenState extends State<MainWarehouseScreen> {
  int _selectedIndex = 0;
  bool _drawerOpen = false;

  static const _titles = [
    'Warehouse Pro',
    'Agregar Producto',
    'Ver Inventario',
    'Generar Reporte',
    'Proveedores',
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: warehouseBackground,
      navigationBar: WarehouseNavBar(
        title: _titles[_selectedIndex],
        leading: WarehouseIconButton(
          icon: CupertinoIcons.line_horizontal_3,
          onPressed: () => setState(() => _drawerOpen = true),
        ),
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Expanded(child: _page()),
              CupertinoTabBar(
                currentIndex: _selectedIndex,
                activeColor: warehousePurple,
                inactiveColor: CupertinoColors.systemGrey,
                backgroundColor: CupertinoColors.white,
                border: const Border(
                  top: BorderSide(color: Color(0x33000000), width: 0.5),
                ),
                onTap: (index) => setState(() => _selectedIndex = index),
                items: const [
                  BottomNavigationBarItem(
                      icon: Icon(CupertinoIcons.house_fill), label: 'Home'),
                  BottomNavigationBarItem(
                      icon: Icon(CupertinoIcons.add_circled_solid),
                      label: 'Agregar'),
                  BottomNavigationBarItem(
                      icon: Icon(CupertinoIcons.list_bullet),
                      label: 'Inventario'),
                  BottomNavigationBarItem(
                      icon: Icon(CupertinoIcons.chart_bar_fill),
                      label: 'Reportes'),
                  BottomNavigationBarItem(
                      icon: Icon(CupertinoIcons.building_2_fill),
                      label: 'Proveedores'),
                ],
              ),
            ],
          ),
          if (_drawerOpen) ...[
            Positioned.fill(
              child: GestureDetector(
                onTap: () => setState(() => _drawerOpen = false),
                child: Container(color: CupertinoColors.black.withOpacity(0.3)),
              ),
            ),
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 300,
              child: _drawer(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _page() {
    switch (_selectedIndex) {
      case 1:
        return const AddProductScreen();
      case 2:
        return const _PlaceholderPage(
          icon: CupertinoIcons.list_bullet,
          title: 'Ver Inventario',
          subtitle: 'Lista completa de todos los productos en el almacén',
        );
      case 3:
        return const _PlaceholderPage(
          icon: CupertinoIcons.chart_bar_fill,
          title: 'Generar Reporte',
          subtitle: 'Reportes y análisis del inventario',
        );
      case 4:
        return const _PlaceholderPage(
          icon: CupertinoIcons.building_2_fill,
          title: 'Proveedores',
          subtitle: 'Gestión de proveedores y contactos',
        );
      default:
        return const _HomePage();
    }
  }

  Widget _drawer() {
    return Container(
      color: CupertinoColors.white,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 160,
              padding: const EdgeInsets.all(20),
              color: warehouseBackground,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(CupertinoIcons.cube_box_fill,
                      size: 40, color: warehousePurple),
                  SizedBox(height: 16),
                  Text('Warehouse Pro',
                      style: TextStyle(
                          color: warehouseText,
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Gestión de Almacén',
                      style: TextStyle(
                          color: warehouseSecondaryText, fontSize: 14)),
                ],
              ),
            ),
            _drawerItem(CupertinoIcons.house_fill, 'Home', () {
              setState(() => _drawerOpen = false);
              Navigator.pushNamed(context, '/menu');
            }),
            _drawerItem(CupertinoIcons.person_fill, 'Profile', () {
              setState(() => _drawerOpen = false);
              Navigator.pushNamed(context, '/profile');
            }),
            _drawerItem(CupertinoIcons.settings, 'Settings', () {
              setState(() => _drawerOpen = false);
              _settingsDialog();
            }),
            Container(height: 1, color: CupertinoColors.separator),
            _drawerItem(CupertinoIcons.square_arrow_right, 'Logout', () {
              setState(() => _drawerOpen = false);
              _logout();
            }, color: CupertinoColors.systemRed),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onPressed,
      {Color color = warehousePurple}) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      onPressed: onPressed,
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 18),
          Text(title,
              style: TextStyle(color: color, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  void _settingsDialog() => showCupertinoDialog<void>(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text('Configuración'),
          content: const Padding(
            padding: EdgeInsets.only(top: 12),
            child: Text(
                'Notificaciones: activadas\nIdioma: Español\nModo Oscuro: desactivado'),
          ),
          actions: [
            CupertinoDialogAction(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cerrar')),
          ],
        ),
      );

  void _logout() => showWarehouseAlert(
        context,
        title: 'Cerrar Sesión',
        message: '¿Estás seguro de que deseas cerrar sesión?',
        confirmLabel: 'Cerrar Sesión',
        destructive: true,
        onConfirm: () => Navigator.pushReplacementNamed(context, '/login'),
      );
}

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [warehousePurple, warehouseDarkPurple]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('¡Bienvenido al Sistema de Almacén!',
                    style: TextStyle(
                        color: CupertinoColors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Gestiona tu inventario de forma eficiente y profesional',
                    style: TextStyle(
                        color: CupertinoColors.systemGrey5, fontSize: 16)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Estadísticas del Almacén',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: warehousePurple)),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(
                  child: _StatCard('Total Productos', '1,234',
                      CupertinoIcons.cube_box_fill)),
              SizedBox(width: 12),
              Expanded(
                  child: _StatCard('Stock Bajo', '23',
                      CupertinoIcons.exclamationmark_triangle_fill)),
              SizedBox(width: 12),
              Expanded(
                  child:
                      _StatCard('Pedidos Hoy', '45', CupertinoIcons.cart_fill)),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Actividad Reciente',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: warehousePurple)),
          const SizedBox(height: 16),
          Container(
            decoration: _whiteCard(),
            child: const Column(
              children: [
                _Activity('Nuevo producto agregado', 'Laptop Dell XPS 15',
                    'Hace 5 minutos'),
                _Activity(
                    'Stock actualizado', 'iPhone 14 Pro', 'Hace 15 minutos'),
                _Activity('Pedido recibido', 'Orden #1234', 'Hace 1 hora'),
                _Activity(
                    'Reporte generado', 'Inventario Q1 2024', 'Hace 2 horas'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

BoxDecoration _whiteCard() => BoxDecoration(
      color: CupertinoColors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0x14000000), width: 0.5),
    );

class _StatCard extends StatelessWidget {
  const _StatCard(this.title, this.value, this.icon);
  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: _whiteCard(),
        child: Column(children: [
          Icon(icon, size: 32, color: warehousePurple),
          const SizedBox(height: 8),
          Text(value,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: warehousePurple)),
          const SizedBox(height: 4),
          Text(title,
              style: const TextStyle(
                  fontSize: 12, color: CupertinoColors.systemGrey)),
        ]),
      );
}

class _Activity extends StatelessWidget {
  const _Activity(this.action, this.detail, this.time);
  final String action;
  final String detail;
  final String time;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(14),
        child: Row(children: [
          const Icon(CupertinoIcons.circle_fill,
              size: 8, color: warehousePurple),
          const SizedBox(width: 14),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(action,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, color: warehousePurple)),
                Text(detail,
                    style: const TextStyle(color: warehouseText, fontSize: 13)),
              ])),
          Text(time,
              style: const TextStyle(
                  fontSize: 12, color: CupertinoColors.systemGrey)),
        ]),
      );
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage(
      {required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 80, color: warehousePurple),
          const SizedBox(height: 20),
          Text(title,
              style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: warehousePurple)),
          const SizedBox(height: 10),
          Text(subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 16, color: CupertinoColors.systemGrey)),
        ]),
      );
}
