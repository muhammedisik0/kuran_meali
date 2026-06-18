import 'package:flutter/material.dart';

import '../constants/surah_constants.dart';
import '../constants/text_constants.dart';
import '../models/surah_model.dart';
import '../widgets/surah_button.dart';

class BottomSheetHelper {
  static Future<Surah?> showSurahsBottomSheet(BuildContext context) {
    final surahs = SurahConstants.surahs;

    return showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: const Text(TextConstants.surahs,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            Expanded(
              child: ListView.separated(
                itemCount: surahs.length,
                padding: EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemBuilder: (context, index) {
                  final surah = surahs[index];

                  return SurahButton(
                    surah: surah,
                    onPressed: () => Navigator.of(context).pop(surah),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(height: 5),
              ),
            ),
          ],
        );
      },
    );
  }
}
