import 'package:flutter/cupertino.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import 'main_warehouse_screen.dart';
import 'add_product_screen.dart';
import 'inventory_screen.dart';
import 'profile_screen.dart';
import 'menu_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Warehouse Pro',
      debugShowCheckedModeBanner: false,
      theme: const CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: Color(0xFF9B59B6),
        primaryContrastingColor: CupertinoColors.white,
        scaffoldBackgroundColor: Color(0xFFF8F5FF),
        barBackgroundColor: Color(0xFAF8F5FF),
        textTheme: CupertinoTextThemeData(
          textStyle: TextStyle(color: Color(0xFF25202A)),
          navTitleTextStyle: TextStyle(
            color: Color(0xFF25202A),
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: const LoginScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const MainWarehouseScreen(),
        '/register': (context) => const RegisterScreen(),
        '/add_product': (context) => const AddProductScreen(),
        '/inventory': (context) => const InventoryScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/menu': (context) => const MenuScreen(),
      },
    );
  }
}
