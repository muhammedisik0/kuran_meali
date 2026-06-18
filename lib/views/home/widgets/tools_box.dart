import 'package:flutter/material.dart';

import '../../../constants/color_constants.dart';
import '../../../helpers/dialog_helper.dart';
import '../../../models/note_model.dart';
import '../../../widgets/custom_icon_button.dart';
import '../../../widgets/custom_vertical_divider.dart';

class ToolsBox extends StatelessWidget {
  final VoidCallback onPinPage;
  final ValueChanged<Note> onAddNote;

  const ToolsBox({super.key, required this.onPinPage, required this.onAddNote});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: ColorConstants.teal,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 5),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconButton(
            onTap: onPinPage,
            tooltip: 'Kaldığım yeri işaretle',
            icon: Icons.push_pin_outlined,
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 5),
            child: CustomVerticalDivider(),
          ),
          CustomIconButton(
            onTap: () async {
              final note = await DialogHelper.showAddNoteDialog(context);
              if (note != null) onAddNote(note);
            },
            tooltip: 'Not ekle',
            icon: Icons.add_outlined,
          ),
        ],
      ),
    );
  }
}
