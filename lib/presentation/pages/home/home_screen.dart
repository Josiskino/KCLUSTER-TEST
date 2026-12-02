import 'package:flutter/widgets.dart';

import '../../widgets/common/platform_page.dart';

final class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) => PlatformPage(title: title);
}
