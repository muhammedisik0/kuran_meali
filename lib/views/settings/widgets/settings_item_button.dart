import 'package:flutter/material.dart';

class SettingsItemButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Icon icon;
  final String text;

  const SettingsItemButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      height: 60,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 20),
          Text(
            text,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
