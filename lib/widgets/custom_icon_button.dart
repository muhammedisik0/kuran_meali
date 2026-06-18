import 'package:flutter/material.dart';

import '../constants/color_constants.dart';

class CustomIconButton extends StatelessWidget {
  final VoidCallback onTap;
  final String tooltip;
  final IconData icon;

  const CustomIconButton({
    super.key,
    required this.onTap,
    required this.tooltip,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Icon(icon, color: ColorConstants.white),
          ),
        ),
      ),
    );
  }
}
