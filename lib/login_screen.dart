import 'package:flutter/cupertino.dart';
import 'cupertino_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: warehouseBackground,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 60),
              const Icon(
                CupertinoIcons.cube_box_fill,
                size: 72,
                color: warehousePurple,
              ),
              const SizedBox(height: 18),
              const Text(
                'Warehouse Access',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: warehouseText,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Inicia sesión para gestionar el almacén',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: warehouseSecondaryText,
                ),
              ),
              const SizedBox(height: 42),
              WarehouseField(
                controller: _emailController,
                placeholder: 'Email',
                icon: CupertinoIcons.mail,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              WarehouseField(
                controller: _passwordController,
                placeholder: 'Password',
                icon: CupertinoIcons.lock,
                obscureText: true,
              ),
              const SizedBox(height: 40),
              WarehouseButton(
                label: 'ENTER WAREHOUSE',
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, '/home'),
              ),
              const SizedBox(height: 20),
              CupertinoButton(
                onPressed: () => Navigator.pushNamed(context, '/register'),
                child: const Text(
                  'Don\'t have a warehouse account? Register',
                  style: TextStyle(color: warehousePurple),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
