import 'package:flutter/material.dart';

import 'color_constants.dart';

final theme = ThemeData.light(useMaterial3: true).copyWith(
  colorScheme: ColorScheme.fromSeed(
    seedColor: ColorConstants.teal,
    primary: ColorConstants.teal,
    secondary: ColorConstants.lightTeal,
    onPrimary: Colors.white,
    brightness: Brightness.light,
  ),
);
