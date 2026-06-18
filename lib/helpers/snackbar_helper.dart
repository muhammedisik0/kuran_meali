import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

import '../constants/color_constants.dart';
import '../constants/path_constants.dart';
import '../constants/snackbar_text_constants.dart';

class SnackBarHelper {
  static void showCustomSnackBar(BuildContext context, String text) {
    showTopSnackBar(
      Overlay.of(context),
      CustomSnackBar.info(
        messagePadding: const EdgeInsets.symmetric(horizontal: 20),
        message: SnackBarMessageConstants.pinnedPage,
        backgroundColor: ColorConstants.lightTeal,
        icon: Image.asset(PathConstants.icQuran, width: 48),
        iconPositionLeft: 20,
        iconRotationAngle: 0,
        textStyle: const TextStyle(color: ColorConstants.black, fontSize: 16),
      ),
      displayDuration: const Duration(milliseconds: 1500),
    );
  }

  static void showErrorSnackBar(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          content: Row(
            children: [
              Icon(Icons.error_outline_outlined, color: ColorConstants.white),
              const SizedBox(width: 10),
              Text(text),
            ],
          ),
        ),
      );
  }
}
