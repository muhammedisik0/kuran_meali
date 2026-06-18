import 'dart:convert';

import 'package:get_storage/get_storage.dart';

import '../constants/storage_key_constants.dart';
import '../models/note_model.dart';

class StorageService {
  static final _storage = GetStorage(StorageKeyConstants.quran);

  static List<Note> get notes {
    final data = _storage.read<String?>(StorageKeyConstants.notes);

    return data != null
        ? (json.decode(data) as List<dynamic>)
            .map((note) => Note.fromJson(note))
            .toList()
        : [];
  }

  static set notes(List<Note> notes) {
    final value = json.encode(notes.map((note) => note.toJson()).toList());
    _storage.write(StorageKeyConstants.notes, value);
  }

  static int get pinnedPage =>
      _storage.read<int?>(StorageKeyConstants.initialPage) ?? 1;

  static set pinnedPage(int value) =>
      _storage.write(StorageKeyConstants.initialPage, value);

  static int get surahNumber =>
      _storage.read<int?>(StorageKeyConstants.surahNumber) ?? 1;

  static set surahNumber(int value) =>
      _storage.write(StorageKeyConstants.surahNumber, value);
}
