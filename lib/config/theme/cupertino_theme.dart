import 'package:flutter/cupertino.dart';

import 'app_colors.dart';

abstract final class KclusterCupertinoTheme {
  static final lightTheme = CupertinoThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    barBackgroundColor: AppColors.lightCard,
    scaffoldBackgroundColor: AppColors.lightBackground,
    textTheme: _navigationTextTheme(
      primaryColor: AppColors.primary,
      foregroundColor: CupertinoColors.black,
    ),
  );

  static final darkTheme = CupertinoThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryDark,
    textTheme: _navigationTextTheme(
      primaryColor: AppColors.primaryDark,
      foregroundColor: CupertinoColors.white,
    ),
  );

  static CupertinoTextThemeData _navigationTextTheme({
    required Color primaryColor,
    required Color foregroundColor,
  }) {
    final base = CupertinoTextThemeData(primaryColor: primaryColor);
    return base.copyWith(
      navActionTextStyle: base.navActionTextStyle.copyWith(
        fontSize: 16,
        color: foregroundColor,
      ),
    );
  }
}
