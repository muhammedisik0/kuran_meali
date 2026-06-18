import 'package:flutter/material.dart';

import '../../../constants/color_constants.dart';
import '../../../models/surah_model.dart';
import '../../../widgets/custom_icon_button.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Surah surah;
  final VoidCallback onNotesPressed;
  final VoidCallback onSettingsPressed;

  const HomeAppBar({
    super.key,
    required this.surah,
    required this.onNotesPressed,
    required this.onSettingsPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: ColorConstants.teal,
      foregroundColor: ColorConstants.white,
      centerTitle: true,
      title: Text('${surah.name} Sûresi'),
      leading: CustomIconButton(
        onPressed: onNotesPressed,
        tooltip: 'Notlar',
        icon: const Icon(Icons.assignment),
      ),
      actions: [
        CustomIconButton(
          onPressed: onSettingsPressed,
          tooltip: 'Ayarlar',
          icon: Icon(Icons.settings),
        ),
      ],
    );
  }
}
