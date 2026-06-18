import 'package:flutter/material.dart';

import '../models/note_model.dart';
import '../services/storage_service.dart';

class NotesViewModel extends ChangeNotifier {
  List<Note> _notes = [];

  List<Note> get notes => _notes;

  NotesViewModel() {
    _notes = StorageService.notes;
  }

  void addNote(Note note) {
    _notes.add(note);
    StorageService.notes = notes;
    notifyListeners();
  }

  void editNote(Note note) async {
    final index = _notes.indexWhere((e) => e.id == note.id);
    _notes[index] = note;
    StorageService.notes = _notes;
    notifyListeners();
  }

  void deleteNote(String id) {
    _notes.removeWhere((e) => e.id == id);
    StorageService.notes = _notes;
    notifyListeners();
  }
}
