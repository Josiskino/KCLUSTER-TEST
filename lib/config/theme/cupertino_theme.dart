import 'package:flutter/cupertino.dart';

import 'app_colors.dart';

abstract final class KclusterCupertinoTheme {
  static const lightTheme = CupertinoThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    barBackgroundColor: AppColors.lightCard,
    scaffoldBackgroundColor: AppColors.lightBackground,
  );

  static const darkTheme = CupertinoThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryDark,
  );
}
