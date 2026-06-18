import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../constants/color_constants.dart';
import '../../constants/text_constants.dart';
import '../../helpers/dialog_helper.dart';
import '../../view_models/notes_view_model.dart';
import '../../widgets/custom_icon_button.dart';
import 'widgets/note_card.dart';

class NotesView extends StatelessWidget {
  const NotesView({super.key});

  @override
  Widget build(BuildContext context) {
    final notesViewModel = context.watch<NotesViewModel>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorConstants.teal,
        foregroundColor: Colors.white,
        title: const Text(TextConstants.notes),
      ),
      body: ListView.builder(
        itemCount: notesViewModel.notes.length,
        itemBuilder: (context, index) {
          final note = notesViewModel.notes[index];

          return NoteCard(
            note: note,
            onEdit: () async {
              final editedNote = await DialogHelper.showAddNoteDialog(context,
                  isEdit: true, noteToEdit: note);
              if (editedNote != null) notesViewModel.editNote(editedNote);
            },
            onDelete: () async {
              final isConfirmed =
                  await DialogHelper.showConfirmationDialog(context);
              if (isConfirmed) notesViewModel.deleteNote(note.id);
            },
          );
        },
      ),
      floatingActionButton: Container(
        height: 60,
        decoration: const BoxDecoration(
          color: ColorConstants.teal,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        padding: const EdgeInsets.all(5),
        child: CustomIconButton(
          onTap: () async {
            final note = await DialogHelper.showAddNoteDialog(context);
            if (note != null) notesViewModel.addNote(note);
          },
          tooltip: 'Not ekle',
          icon: Icons.add_outlined,
        ),
      ),
    );
  }
}
