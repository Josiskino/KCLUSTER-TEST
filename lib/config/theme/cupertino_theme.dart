import 'package:flutter/cupertino.dart';

import 'app_colors.dart';

abstract final class KclusterCupertinoTheme {
  static const lightTheme = CupertinoThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
  );

  static const darkTheme = CupertinoThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryDark,
  );
}
