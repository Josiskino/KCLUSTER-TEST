import 'package:flutter/foundation.dart';

enum AppPlatform {
  android,
  ios;

  static AppPlatform get current {
    const override = String.fromEnvironment('FORCE_PLATFORM');
    return switch (override) {
      'android' => AppPlatform.android,
      'ios' => AppPlatform.ios,
      _ =>
        defaultTargetPlatform == TargetPlatform.iOS
            ? AppPlatform.ios
            : AppPlatform.android,
    };
  }
}
