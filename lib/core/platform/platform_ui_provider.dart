import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'app_platform.dart';
import 'impl/cupertino_platform_ui.dart';
import 'impl/material_platform_ui.dart';
import 'platform_ui.dart';

part 'platform_ui_provider.g.dart';

@Riverpod(keepAlive: true)
AppPlatform appPlatform(Ref ref) => AppPlatform.current;

@Riverpod(keepAlive: true)
PlatformUi platformUi(Ref ref) => switch (ref.watch(appPlatformProvider)) {
  AppPlatform.android => const MaterialPlatformUi(),
  AppPlatform.ios => const CupertinoPlatformUi(),
};
