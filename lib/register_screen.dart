import 'package:flutter/cupertino.dart';
import 'cupertino_ui.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: warehouseBackground,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 60),
              const Icon(
                CupertinoIcons.person_crop_circle_badge_plus,
                size: 72,
                color: warehousePurple,
              ),
              const SizedBox(height: 18),
              const Text(
                'Crear cuenta',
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
                'Regístrate para acceder a Warehouse Pro',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: warehouseSecondaryText,
                ),
              ),
              const SizedBox(height: 40),
              WarehouseField(
                controller: _nameController,
                placeholder: 'Name',
                icon: CupertinoIcons.person,
              ),
              const SizedBox(height: 16),
              WarehouseField(
                controller: _emailController,
                placeholder: 'Email',
                icon: CupertinoIcons.mail,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              WarehouseField(
                controller: _passwordController,
                placeholder: 'Password',
                icon: CupertinoIcons.lock,
                obscureText: true,
              ),
              const SizedBox(height: 16),
              WarehouseField(
                controller: _confirmPasswordController,
                placeholder: 'Confirm Password',
                icon: CupertinoIcons.lock,
                obscureText: true,
              ),
              const SizedBox(height: 40),
              WarehouseButton(
                label: 'CREATE ACCOUNT',
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, '/home'),
              ),
              const SizedBox(height: 20),
              CupertinoButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Already have a warehouse account? Login',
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
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
