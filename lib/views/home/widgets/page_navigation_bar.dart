import 'package:flutter/material.dart';

import '../../../constants/color_constants.dart';
import '../../../constants/path_constants.dart';
import '../../../helpers/bottom_sheet_helper.dart';
import '../../../models/surah_model.dart';

class PageNavigationBar extends StatelessWidget {
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onJumpBack;
  final VoidCallback onJumpForward;
  final ValueChanged<Surah> onSurahSelected;

  const PageNavigationBar({
    super.key,
    required this.onPrevious,
    required this.onNext,
    required this.onJumpBack,
    required this.onJumpForward,
    required this.onSurahSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
        color: ColorConstants.teal,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            onPressed: onJumpBack,
            icon: const Icon(Icons.keyboard_double_arrow_left),
            tooltip: '5 sayfa geri',
            color: ColorConstants.white,
          ),
          IconButton(
            onPressed: onPrevious,
            icon: const Icon(Icons.navigate_before),
            tooltip: 'Önceki sayfa',
            color: ColorConstants.white,
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () async {
              final surah =
                  await BottomSheetHelper.showSurahsBottomSheet(context);
              if (surah != null) onSurahSelected(surah);
            },
            child: Image.asset(PathConstants.icQuran, width: 36),
          ),
          const SizedBox(width: 10),
          IconButton(
            onPressed: onNext,
            icon: const Icon(Icons.navigate_next),
            tooltip: 'Sonraki sayfa',
            color: ColorConstants.white,
          ),
          IconButton(
            onPressed: onJumpForward,
            icon: const Icon(Icons.keyboard_double_arrow_right),
            tooltip: '5 sayfa ileri',
            color: ColorConstants.white,
          ),
        ],
      ),
    );
  }
}
