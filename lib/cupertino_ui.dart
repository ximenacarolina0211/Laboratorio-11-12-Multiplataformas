import 'package:flutter/cupertino.dart';

const warehousePurple = Color(0xFF9B59B6);
const warehouseDarkPurple = Color(0xFF8E44AD);
const warehouseBackground = Color(0xFFF8F5FF);
const warehouseSurface = Color(0xFFFFFFFF);
const warehouseField = Color(0xFFF1EAF7);
const warehouseText = Color(0xFF25202A);
const warehouseSecondaryText = Color(0xFF77707D);

class WarehouseNavBar extends StatelessWidget
    implements ObstructingPreferredSizeWidget {
  const WarehouseNavBar({
    super.key,
    required this.title,
    this.leading,
    this.trailing,
  });

  final String title;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return CupertinoNavigationBar(
      backgroundColor: const Color(0xFAF8F5FF),
      border: const Border(
        bottom: BorderSide(color: Color(0x33000000), width: 0.5),
      ),
      leading: leading,
      middle: Text(
        title,
        style: const TextStyle(
          color: warehouseText,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: trailing,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(44);

  @override
  bool shouldFullyObstruct(BuildContext context) => true;
}

class WarehouseIconButton extends StatelessWidget {
  const WarehouseIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.color = warehousePurple,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minSize: 32,
      onPressed: onPressed,
      child: Icon(icon, color: color),
    );
  }
}

class WarehouseButton extends StatelessWidget {
  const WarehouseButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = warehousePurple,
    this.padding = const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
  });

  final String label;
  final VoidCallback onPressed;
  final Color color;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      color: color,
      borderRadius: BorderRadius.circular(10),
      padding: padding,
      onPressed: onPressed,
      child: Text(
        label,
        style: const TextStyle(
          color: CupertinoColors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class WarehouseField extends StatelessWidget {
  const WarehouseField({
    super.key,
    required this.controller,
    required this.placeholder,
    required this.icon,
    this.keyboardType,
    this.obscureText = false,
    this.readOnly = false,
    this.suffix,
    this.onTap,
    this.errorText,
  });

  final TextEditingController controller;
  final String placeholder;
  final IconData icon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool readOnly;
  final Widget? suffix;
  final VoidCallback? onTap;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CupertinoTextField(
          controller: controller,
          placeholder: placeholder,
          prefix: Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Icon(icon, color: warehousePurple, size: 20),
          ),
          suffix: suffix,
          keyboardType: keyboardType,
          obscureText: obscureText,
          readOnly: readOnly,
          onTap: onTap,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: warehouseField,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: errorText == null
                  ? CupertinoColors.transparent
                  : CupertinoColors.systemRed,
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 5),
            child: Text(
              errorText!,
              style: const TextStyle(
                color: CupertinoColors.systemRed,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }
}

Future<void> showWarehouseAlert(
  BuildContext context, {
  required String title,
  required String message,
  String cancelLabel = 'Cancelar',
  String confirmLabel = 'Aceptar',
  bool destructive = false,
  VoidCallback? onConfirm,
}) {
  return showCupertinoDialog<void>(
    context: context,
    builder: (context) => CupertinoAlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        CupertinoDialogAction(
          onPressed: () => Navigator.pop(context),
          child: Text(cancelLabel),
        ),
        CupertinoDialogAction(
          isDestructiveAction: destructive,
          onPressed: () {
            Navigator.pop(context);
            onConfirm?.call();
          },
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
}

Future<void> showWarehouseMessage(
  BuildContext context,
  String message,
) {
  return showCupertinoDialog<void>(
    context: context,
    builder: (context) => CupertinoAlertDialog(
      content: Text(message),
      actions: [
        CupertinoDialogAction(
          onPressed: () => Navigator.pop(context),
          child: const Text('Aceptar'),
        ),
      ],
    ),
  );
}
