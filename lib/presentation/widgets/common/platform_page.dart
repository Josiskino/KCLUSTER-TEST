import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/platform/platform_ui.dart';
import '../../../core/platform/platform_ui_provider.dart';

final class PlatformPage extends ConsumerWidget {
  const PlatformPage({
    required this.title,
    this.body = const SizedBox.shrink(),
    this.navigation,
    this.action,
    super.key,
  });

  final String title;
  final Widget body;
  final PlatformNavigation? navigation;
  final PlatformPageAction? action;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ref
      .watch(platformUiProvider)
      .shell
      .buildPage(
        title: title,
        body: body,
        navigation: navigation,
        action: action,
      );
}
