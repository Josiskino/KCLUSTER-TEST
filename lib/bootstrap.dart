import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/providers/config/flavor_provider.dart';
import 'core/providers/preferences/shared_preferences_provider.dart';
import 'flavors.dart';

Future<void> bootstrap(Flavor flavor) async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(await createApp(flavor));
}

Future<Widget> createApp(Flavor flavor) async {
  final config = FlavorConfig(flavor);
  await dotenv.load(fileName: config.envFile);
  final preferences = await SharedPreferences.getInstance();

  return ProviderScope(
    overrides: [
      flavorConfigProvider.overrideWithValue(config),
      sharedPreferencesProvider.overrideWithValue(preferences),
    ],
    child: const KclusterApp(),
  );
}
