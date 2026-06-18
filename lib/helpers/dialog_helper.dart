import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../constants/color_constants.dart';
import '../constants/text_constants.dart';
import '../models/note_model.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/action_button.dart';

class DialogHelper {
  static Future<Note?> showAddNoteDialog(BuildContext context,
      {bool isEdit = false, Note? noteToEdit}) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    if (isEdit) {
      titleController.text = noteToEdit!.title;
      contentController.text = noteToEdit.content;
    }

    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title:
              Text(isEdit ? TextConstants.editNote : TextConstants.createNote),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                controller: titleController,
                autoFocus: true,
                labelText: TextConstants.title,
                inputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: contentController,
                labelText: TextConstants.content,
                maxLines: 8,
              ),
            ],
          ),
          actions: [
            ActionButton(
              onPressed: () => Navigator.of(context).pop(),
              backgroundColor: ColorConstants.transparent,
              foregroundColor: ColorConstants.black,
              text: TextConstants.cancel,
            ),
            ActionButton(
              onPressed: () {
                final title = titleController.text.trim();
                final content = contentController.text.trim();

                if (title.isNotEmpty && content.isNotEmpty) {
                  final note = Note(
                    id: isEdit ? noteToEdit!.id : const Uuid().v4(),
                    title: title,
                    content: content,
                  );
                  Navigator.of(context).pop(note);
                }
              },
              foregroundColor: ColorConstants.white,
              backgroundColor: ColorConstants.teal,
              text: TextConstants.save,
            ),
          ],
        );
      },
    );
  }

  static Future showConfirmationDialog(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text(TextConstants.deleteNote),
          content: const Text(TextConstants.areYouSureYouWantToDeleteTheNote),
          actions: [
            ActionButton(
              onPressed: () => Navigator.of(context).pop(false),
              foregroundColor: ColorConstants.black,
              backgroundColor: ColorConstants.transparent,
              text: TextConstants.cancel,
            ),
            ActionButton(
              onPressed: () => Navigator.of(context).pop(true),
              foregroundColor: ColorConstants.white,
              backgroundColor: Colors.red,
              text: TextConstants.delete,
            ),
          ],
        );
      },
    );
  }
}
