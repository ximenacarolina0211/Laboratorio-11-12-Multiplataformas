import 'package:flutter/cupertino.dart';
import 'cupertino_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: warehouseBackground,
      navigationBar: WarehouseNavBar(
        title: 'Warehouse Dashboard',
        trailing: WarehouseIconButton(
          icon: CupertinoIcons.square_arrow_right,
          onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
        ),
      ),
      child: const Center(
        child: Text(
          'Welcome to Warehouse Pro!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: warehousePurple,
          ),
        ),
      ),
    );
  }
}
